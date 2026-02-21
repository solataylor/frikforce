# frikforce

A workspace for developing and testing Salesforce Apex code in a new development org.

## Getting Started
- Place your Apex classes and test files in the `apex/` directory.
- Use Salesforce CLI (sfdx) for deployment and testing.


# frikforce

A workspace for developing and testing Salesforce Apex code in a new development org.

## Getting Started
- Place your Apex classes and test files in the `apex/` and `test/` directories.
- Use Salesforce CLI (sfdx) for deployment and testing.

## Structure
- `apex/` — Apex classes and triggers
- `test/` — Apex test classes

## Requirements
- Salesforce CLI (sfdx)
- Salesforce Extension Pack for VS Code (recommended)

## Usage
1. Authorize your org: `sfdx force:auth:web:login -a my-dev-org`
2. Deploy code: `sfdx force:source:deploy -p apex/`
3. Run tests: `sfdx force:apex:test:run -r human`

---

Sample files are included:
- `apex/HelloWorld.cls`: Example Apex class
- `test/HelloWorldTest.cls`: Example test class

Salesforce CLI integration is configured via `sfdx-project.json` and `.gitignore`.

Replace or expand as needed.
