/**
 * Product with the attributes used by the search functions.
 */
public class Product {
    private final String productId;
    private String productName;
    private String category;

    public Product(String productId, String productName, String category) {
        this.productId = productId;
        this.productName = productName;
        this.category = category;
    }

    public String getProductId()   { return productId; }
    public String getProductName() { return productName; }
    public String getCategory()    { return category; }

    public void setProductName(String productName) { this.productName = productName; }
    public void setCategory(String category)       { this.category = category; }

    @Override
    public String toString() {
        return String.format("Product[id=%s, name=%s, category=%s]",
                productId, productName, category);
    }
}
