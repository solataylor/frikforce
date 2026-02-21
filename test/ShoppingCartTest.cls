@isTest
private class ShoppingCartTest {

    @isTest static void testCartIsEmpty() {
        // Test 1: Determine whether the shopping cart is empty
        ShoppingCart cart = new ShoppingCart();
        System.assertEquals(true, cart.isEmpty(), 'Cart should be empty');
    }

    @isTest static void testAddItemToCart() {
        // Test 2: Add an item to the cart
        ShoppingCart cart = new ShoppingCart();
        cart.addItem('Widget', 1, 10.0);
        System.assertEquals(false, cart.isEmpty(), 'Cart should not be empty after adding item');
    }

    @isTest static void testManageQuantitiesAndCalculations() {
        // Test 3: Manage item quantities and perform calculations for multiple items
        ShoppingCart cart = new ShoppingCart();
        cart.addItem('Widget', 2, 10.0);
        cart.addItem('Gadget', 3, 5.0);
        System.assertEquals(2, cart.getQuantity('Widget'), 'Widget quantity should be 2');
        System.assertEquals(3, cart.getQuantity('Gadget'), 'Gadget quantity should be 3');
        System.assertEquals(35.0, cart.getTotal(), 'Total should be 35.0');
    }

    @isTest static void testRetrieveSingleItemPrice() {
        // Test 4: Retrieve the price of a single item
        ShoppingCart cart = new ShoppingCart();
        cart.addItem('Widget', 1, 10.0);
        System.assertEquals(10.0, cart.getPrice('Widget'), 'Widget price should be 10.0');
    }

    @isTest static void testCalculateTotalForMultipleItems() {
        // Test 5: Calculate the total price for multiple items
        ShoppingCart cart = new ShoppingCart();
        cart.addItem('Widget', 2, 10.0);
        cart.addItem('Gadget', 1, 5.0);
        System.assertEquals(25.0, cart.getTotal(), 'Total should be 25.0');
    }

    @isTest static void testEdgeOrValidationScenario() {
        // Test 6: Additional edge or validation scenario (e.g., negative quantity)
        ShoppingCart cart = new ShoppingCart();
        try {
            cart.addItem('Widget', -1, 10.0);
            System.assert(false, 'Should not allow negative quantity');
        } catch (Exception e) {
            System.assert(true, 'Exception thrown as expected');
        }
    }
}
