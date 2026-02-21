-# frikforce

A workspace for developing and testing Salesforce Apex code in a new development org.

---

## Test-Driven Development (TDD) Approach

This project was built using a Test-Driven Development (TDD) workflow. Here’s how TDD was applied:

### 1. Write Failing Tests First
- Six test cases were defined in `ShoppingCartTest.cls` before any implementation:
	1. Check if the cart is empty
	2. Add an item to the cart
	3. Manage item quantities and calculate totals for multiple items
	4. Retrieve the price of a single item
	5. Calculate the total price for multiple items
	6. Handle edge/validation scenarios (e.g., negative quantity)
- All tests initially failed because the `ShoppingCart` class was empty.

### 2. Implement Minimal Code to Pass Tests
- The `ShoppingCart` class was implemented with:
	- Internal `CartItem` class
	- `isEmpty()` method
	- `addItem(String, Integer, Decimal)` method (with validation)
	- `getQuantity(String)` and `getPrice(String)` methods
	- `getTotal()` method
- Logic ensures all test cases are satisfied, including edge cases.

### 3. Run Tests and Refactor
- The implementation was deployed and the test suite was run.
- All tests passed (100% pass rate).
- Code is now ready for further extension or refactoring as needed.

#### Why TDD?
- Ensures requirements are met before implementation
- Provides confidence in code correctness
- Makes refactoring safer
- Encourages modular, testable code

For more details, see `force-app/main/default/classes/README_TDD.md`.

---
- Place your Apex classes and test files in the `apex/` directory.
- Use Salesforce CLI (sfdx) for deployment and testing.


# frikforce

A workspace for developing and testing Salesforce Apex code in a new development org.

- Place your Apex classes and test files in the `force-app/main/default/classes/` directory.
- Use Salesforce CLI (sf) for deployment and testing.

## Getting Started
- Place your Apex classes and test files in the `force-app/main/default/classes/` directory.
- Use Salesforce CLI (sf) for deployment and testing.

## Structure
- `force-app/main/default/classes/` — Apex classes and test classes (e.g., ShoppingCart.cls, ShoppingCartTest.cls)

## Requirements
- Salesforce CLI (sf)
- Salesforce Extension Pack for VS Code (recommended)

## Usage
1. Authorize your org: `sf org login web --alias my-dev-org`
2. Deploy code: `sf project deploy start --source-dir force-app/main/default/classes --target-org my-dev-org`
3. Run tests: `sf apex run test --class-names ShoppingCartTest --target-org my-dev-org --result-format human --synchronous`

---

Sample files are included:
- `force-app/main/default/classes/ShoppingCart.cls`: Example Apex class
- `force-app/main/default/classes/ShoppingCartTest.cls`: Example test class

Salesforce CLI integration is configured via `sfdx-project.json` and `.gitignore`.

Replace or expand as needed.
