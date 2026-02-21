public class ShoppingCart {
    // Internal class to represent an item in the cart
    public class CartItem {
        public String name;
        public Integer quantity;
        public Decimal price;
        public CartItem(String name, Integer quantity, Decimal price) {
            this.name = name;
            this.quantity = quantity;
            this.price = price;
        }
    }

    private Map<String, CartItem> items = new Map<String, CartItem>();

    public Boolean isEmpty() {
        return items.isEmpty();
    }

    public void addItem(String name, Integer quantity, Decimal price) {
        if (quantity == null || quantity <= 0) {
            throw new IllegalArgumentException('Quantity must be positive');
        }
        if (price == null || price < 0) {
            throw new IllegalArgumentException('Price must be non-negative');
        }
        if (items.containsKey(name)) {
            CartItem item = items.get(name);
            item.quantity += quantity;
            item.price = price; // Update price if changed
        } else {
            items.put(name, new CartItem(name, quantity, price));
        }
    }

    public Integer getQuantity(String name) {
        if (!items.containsKey(name)) return 0;
        return items.get(name).quantity;
    }

    public Decimal getPrice(String name) {
        if (!items.containsKey(name)) return 0;
        return items.get(name).price;
    }

    public Decimal getTotal() {
        Decimal total = 0;
        for (CartItem item : items.values()) {
            total += item.price * item.quantity;
        }
        return total;
    }
}
