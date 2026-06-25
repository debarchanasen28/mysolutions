/**
 * Represents a single product stored in the warehouse inventory.
 */
public class Product {
    private final String productId;   // unique identifier (immutable key)
    private String productName;
    private int quantity;
    private double price;

    public Product(String productId, String productName, int quantity, double price) {
        if (productId == null || productId.isBlank()) {
            throw new IllegalArgumentException("productId cannot be empty");
        }
        if (quantity < 0) {
            throw new IllegalArgumentException("quantity cannot be negative");
        }
        if (price < 0) {
            throw new IllegalArgumentException("price cannot be negative");
        }
        this.productId = productId;
        this.productName = productName;
        this.quantity = quantity;
        this.price = price;
    }

    public String getProductId()   { return productId; }
    public String getProductName() { return productName; }
    public int getQuantity()       { return quantity; }
    public double getPrice()       { return price; }

    public void setProductName(String productName) { this.productName = productName; }
    public void setQuantity(int quantity) {
        if (quantity < 0) throw new IllegalArgumentException("quantity cannot be negative");
        this.quantity = quantity;
    }
    public void setPrice(double price) {
        if (price < 0) throw new IllegalArgumentException("price cannot be negative");
        this.price = price;
    }

    @Override
    public String toString() {
        return String.format("Product[id=%s, name=%s, qty=%d, price=%.2f]",
                productId, productName, quantity, price);
    }
}
