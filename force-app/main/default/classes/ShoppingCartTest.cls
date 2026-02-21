@isTest
private class ShoppingCartTest {
    @isTest static void testCartIsEmpty() {
        ShoppingCart cart = new ShoppingCart();
        System.assertEquals(true, cart.isEmpty(), 'Cart should be empty');
    }
    @isTest static void testAddItemToCart() {
        ShoppingCart cart = new ShoppingCart();
        cart.addItem('Widget', 1, 10.0);
        System.assertEquals(false, cart.isEmpty(), 'Cart should not be empty after adding item');
    }
    @isTest static void testManageQuantitiesAndCalculations() {
        ShoppingCart cart = new ShoppingCart();
        cart.addItem('Widget', 2, 10.0);
        cart.addItem('Gadget', 3, 5.0);
        System.assertEquals(2, cart.getQuantity('Widget'), 'Widget quantity should be 2');
        System.assertEquals(3, cart.getQuantity('Gadget'), 'Gadget quantity should be 3');
        System.assertEquals(35.0, cart.getTotal(), 'Total should be 35.0');
    }
    @isTest static void testRetrieveSingleItemPrice() {
        ShoppingCart cart = new ShoppingCart();
        cart.addItem('Widget', 1, 10.0);
        System.assertEquals(10.0, cart.getPrice('Widget'), 'Widget price should be 10.0');
    }
    @isTest static void testCalculateTotalForMultipleItems() {
        ShoppingCart cart = new ShoppingCart();
        cart.addItem('Widget', 2, 10.0);
        cart.addItem('Gadget', 1, 5.0);
        System.assertEquals(25.0, cart.getTotal(), 'Total should be 25.0');
    }
    @isTest static void testEdgeOrValidationScenario() {
        ShoppingCart cart = new ShoppingCart();
        try {
            cart.addItem('Widget', -1, 10.0);
            System.assert(false, 'Should not allow negative quantity');
        } catch (Exception e) {
            System.assert(true, 'Exception thrown as expected');
        }
    }
}
