import { catalog } from "../engine/catalog";
import { formatUsd } from "../engine/money";
import { priceQuote } from "../engine/price";
import type { QuoteSuccess } from "../engine/types";

const priceBookSelect = document.querySelector<HTMLSelectElement>("#price-book")!;
const catalogEl = document.querySelector<HTMLDivElement>("#catalog")!;
const discountInput = document.querySelector<HTMLInputElement>("#discount")!;
const presetsEl = document.querySelector<HTMLDivElement>("#presets")!;
const waterfallEl = document.querySelector<HTMLOListElement>("#waterfall")!;
const linesEl = document.querySelector<HTMLTableElement>("#lines")!;
const approvalEl = document.querySelector<HTMLDivElement>("#approval")!;
const statusEl = document.querySelector<HTMLDivElement>("#status")!;
const bundlesEl = document.querySelector<HTMLDivElement>("#bundles")!;

const quantities = new Map<string, number>(catalog.products.map((product) => [product.sku, 0]));

const presets: Array<{ label: string; priceBook: string; discount: number; qty: Record<string, number> }> = [
  {
    label: "Starter office",
    priceBook: "STANDARD",
    discount: 0,
    qty: { "CL-DESK-01": 1, "CL-CHAIR-02": 1, "CL-LAMP-03": 1 },
  },
  {
    label: "Partner dual display",
    priceBook: "PARTNER",
    discount: 8,
    qty: { "CL-MON-04": 2, "CL-DOCK-05": 1 },
  },
  {
    label: "Floor clamp cables",
    priceBook: "STANDARD",
    discount: 35,
    qty: { "CL-CABLE-06": 1 },
  },
];

function selectedLines() {
  return catalog.products
    .map((product) => ({ sku: product.sku, quantity: quantities.get(product.sku) ?? 0 }))
    .filter((line) => line.quantity > 0);
}

function renderCatalog() {
  catalogEl.innerHTML = catalog.products
    .map((product) => {
      const qty = quantities.get(product.sku) ?? 0;
      return `
        <article class="product">
          <div>
            <strong>${product.name}</strong>
            <span>${product.sku} · ${product.family.toLowerCase()} · ${formatUsd(product.listCents)}</span>
          </div>
          <div class="qty">
            <button type="button" data-sku="${product.sku}" data-delta="-1" aria-label="Decrease ${product.name}">−</button>
            <input data-sku="${product.sku}" type="number" min="0" max="9999" value="${qty}" />
            <button type="button" data-sku="${product.sku}" data-delta="1" aria-label="Increase ${product.name}">+</button>
          </div>
        </article>
      `;
    })
    .join("");
}

function renderWaterfall(result: QuoteSuccess) {
  const stages: Array<[string, number]> = [
    ["List", result.waterfall.listCents],
    ["Price book", result.waterfall.bookCents],
    ["Tier", result.waterfall.tierCents],
    ["Bundle", result.waterfall.bundleCents],
    ["Discount", result.waterfall.discountCents],
    ["Floor", result.waterfall.finalCents],
  ];
  const max = Math.max(...stages.map(([, value]) => value), 1);
  waterfallEl.innerHTML = stages
    .map(
      ([label, value]) => `
        <li>
          <span>${label}</span>
          <div class="bar"><span style="width:${(value / max) * 100}%"></span></div>
          <strong>${formatUsd(value)}</strong>
        </li>
      `,
    )
    .join("");
}

function renderLines(result: QuoteSuccess) {
  linesEl.innerHTML = `
    <thead>
      <tr><th>Line</th><th>Qty</th><th>Tier</th><th>Final</th></tr>
    </thead>
    <tbody>
      ${result.lines
        .map(
          (line) => `
            <tr>
              <td>${line.name}${line.floorApplied ? " · floor" : ""}</td>
              <td>${line.quantity}</td>
              <td>${line.tierPercent}%</td>
              <td>${formatUsd(line.finalCents)}</td>
            </tr>
          `,
        )
        .join("")}
    </tbody>
  `;
}

function render() {
  const lines = selectedLines();
  const discount = Number(discountInput.value);
  if (lines.length === 0) {
    statusEl.className = "status warn";
    statusEl.textContent = "Add at least one product to price the quote.";
    waterfallEl.innerHTML = "";
    linesEl.innerHTML = "";
    bundlesEl.textContent = "";
    approvalEl.className = "approval";
    approvalEl.textContent = "";
    return;
  }

  const result = priceQuote(catalog, {
    priceBook: priceBookSelect.value,
    requestedDiscountPercent: discount,
    lines,
  });

  if (!result.ok) {
    statusEl.className = "status error";
    statusEl.textContent = result.message;
    waterfallEl.innerHTML = "";
    linesEl.innerHTML = "";
    bundlesEl.textContent = "";
    approvalEl.className = "approval blocked";
    approvalEl.textContent = result.errorCode;
    return;
  }

  if (result.approval.status === "BLOCKED") {
    statusEl.className = "status error";
    statusEl.textContent = `Quote blocked · calculated amount ${formatUsd(result.waterfall.finalCents)} cannot be sold above the 35% ceiling`;
  } else {
    statusEl.className = "status ok";
    statusEl.textContent = `Final quote ${formatUsd(result.waterfall.finalCents)} · ${result.priceBook} book`;
  }
  renderWaterfall(result);
  renderLines(result);
  bundlesEl.textContent = result.appliedBundles.length
    ? `Bundles: ${result.appliedBundles.map((bundle) => `${bundle.name} ×${bundle.instances}`).join(", ")}`
    : "No bundle matched this cart.";

  const approvalClass =
    result.approval.status === "APPROVED"
      ? "approved"
      : result.approval.status === "BLOCKED"
        ? "blocked"
        : "pending";
  approvalEl.className = `approval ${approvalClass}`;
  const who =
    result.approval.role === "NONE"
      ? "No approver needed"
      : result.approval.required
        ? `Approval needed from ${labelRole(result.approval.role)}`
        : `Within ${labelRole(result.approval.role)} authority`;
  approvalEl.innerHTML = `<strong>${who}</strong><div>${result.approval.status} · ${result.approval.reason}</div>`;
}

function labelRole(role: string): string {
  return role
    .toLowerCase()
    .split("_")
    .map((part) => part.charAt(0).toUpperCase() + part.slice(1))
    .join(" ");
}

function setQuantity(sku: string, quantity: number) {
  quantities.set(sku, Math.max(0, Math.min(9999, Math.floor(quantity) || 0)));
  renderCatalog();
  render();
}

priceBookSelect.innerHTML = catalog.priceBooks
  .map((book) => `<option value="${book.id}">${book.name} · ${book.adjustmentPercent}% off list</option>`)
  .join("");

presetsEl.innerHTML = presets.map((preset, index) => `<button type="button" data-preset="${index}">${preset.label}</button>`).join("");

presetsEl.addEventListener("click", (event) => {
  const button = (event.target as HTMLElement).closest("button");
  if (!button) return;
  const preset = presets[Number(button.dataset.preset)];
  if (!preset) return;
  for (const product of catalog.products) {
    quantities.set(product.sku, preset.qty[product.sku] ?? 0);
  }
  priceBookSelect.value = preset.priceBook;
  discountInput.value = String(preset.discount);
  renderCatalog();
  render();
});

catalogEl.addEventListener("click", (event) => {
  const button = (event.target as HTMLElement).closest("button");
  if (!button) return;
  const sku = button.dataset.sku;
  const delta = Number(button.dataset.delta);
  if (!sku || Number.isNaN(delta)) return;
  setQuantity(sku, (quantities.get(sku) ?? 0) + delta);
});

catalogEl.addEventListener("change", (event) => {
  const input = event.target as HTMLInputElement;
  if (!input.dataset.sku) return;
  setQuantity(input.dataset.sku, Number(input.value));
});

priceBookSelect.addEventListener("change", render);
discountInput.addEventListener("input", render);

quantities.set("CL-DESK-01", 1);
renderCatalog();
render();
