import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

/**
 * Inventory backed by a HashMap keyed on productId.
 * HashMap gives average O(1) add / update / delete / lookup by id.
 */
public class Inventory {
    private final Map<String, Product> products = new HashMap<>();

    /** Add a new product. Returns false if the id already exists. O(1) average. */
    public boolean addProduct(Product product) {
        if (products.containsKey(product.getProductId())) {
            return false; // duplicate id, use update instead
        }
        products.put(product.getProductId(), product);
        return true;
    }

    /** Update quantity and price of an existing product. Returns false if not found. O(1) average. */
    public boolean updateProduct(String productId, int newQuantity, double newPrice) {
        Product p = products.get(productId);
        if (p == null) return false;
        p.setQuantity(newQuantity);
        p.setPrice(newPrice);
        return true;
    }

    /** Delete a product by id. Returns false if not found. O(1) average. */
    public boolean deleteProduct(String productId) {
        return products.remove(productId) != null;
    }

    /** Look up a product by id. O(1) average. */
    public Product getProduct(String productId) {
        return products.get(productId);
    }

    /** Returns all products. O(n). */
    public Collection<Product> getAllProducts() {
        return products.values();
    }

    public int size() {
        return products.size();
    }
}
