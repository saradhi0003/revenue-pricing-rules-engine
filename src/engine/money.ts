/** Convert a percent with at most two decimal places into hundredths of a percent. */
export function toHundredths(percent: number): number {
  return Math.round(percent * 100);
}

/**
 * Half-up rounding of cents * percent / 100.
 * percent is expressed with two decimal places (10.25 means 10.25%).
 */
export function percentOfCents(cents: number, percent: number): number {
  if (cents === 0 || percent === 0) {
    return 0;
  }
  const hundredths = toHundredths(percent);
  const numerator = cents * hundredths;
  return Math.floor((numerator + 5000) / 10000);
}

export function applyPercentOff(cents: number, percent: number): number {
  return cents - percentOfCents(cents, percent);
}

export function hasAtMostTwoDecimals(value: number): boolean {
  return Math.abs(value * 100 - Math.round(value * 100)) < 1e-8;
}

export function formatUsd(cents: number): string {
  const sign = cents < 0 ? "-" : "";
  const abs = Math.abs(cents);
  const dollars = Math.floor(abs / 100);
  const remainder = abs % 100;
  return `${sign}$${dollars.toLocaleString("en-US")}.${remainder.toString().padStart(2, "0")}`;
}
