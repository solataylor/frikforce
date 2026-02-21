# TDD Approach for ShoppingCart in Apex

## Test-Driven Development (TDD) Steps

1. **Write Failing Tests First**
   - Defined six test cases in `ShoppingCartTest.cls`:
     1. Check if the cart is empty
     2. Add an item to the cart
     3. Manage item quantities and calculate totals for multiple items
     4. Retrieve the price of a single item
     5. Calculate the total price for multiple items
     6. Handle edge/validation scenarios (e.g., negative quantity)
   - All tests initially failed because the `ShoppingCart` class was empty.

2. **Implement Minimal Code to Pass Tests**
   - Implemented the `ShoppingCart` class with:
     - Internal `CartItem` class
     - `isEmpty()` method
     - `addItem(String, Integer, Decimal)` method (with validation)
     - `getQuantity(String)` and `getPrice(String)` methods
     - `getTotal()` method
   - Logic ensures all test cases are satisfied, including edge cases.

3. **Run Tests and Refactor**
   - Deployed the implementation and ran the test suite.
   - All tests passed (100% pass rate).
   - Code is now ready for further extension or refactoring as needed.

## Why TDD?
- Ensures requirements are met before implementation
- Provides confidence in code correctness
- Makes refactoring safer
- Encourages modular, testable code

## Next Steps
- Add more features or edge cases as needed
- Refactor for performance or clarity, rerunning tests after each change

---

This file documents the TDD process and rationale for the ShoppingCart implementation in Salesforce Apex.
