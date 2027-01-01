# Security

## Scope

This repository is a personal project with a fictional Cedarline Commerce catalog. The Price Desk demo runs in the browser, stores no quotes, and calls no pricing API.

Do not add Salesforce org IDs, access tokens, customer records, employer data, or personal contact details.

## Supported versions

Security fixes land on the default branch.

## Reporting a vulnerability

Open a GitHub issue on [saradhi0003/revenue-pricing-rules-engine](https://github.com/saradhi0003/revenue-pricing-rules-engine/issues) if the report does not include secrets. If the report includes credentials or other sensitive data, use GitHub private vulnerability reporting when it is enabled for this repository, or contact the maintainer through GitHub without pasting secrets into a public issue.

Please include:

- A short description of the issue
- Steps to reproduce
- The affected file or demo path
- Whether sample data or a live credential is involved

## What this project does not claim

The Apex and TypeScript engines are standalone. They do not connect to a Salesforce org from the browser demo, and they do not process live customer quotes.
