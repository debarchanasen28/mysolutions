import java.util.Arrays;

/**
 * Demo driver comparing linear and binary search.
 */
public class Main {
    public static void main(String[] args) {
        Product[] products = {
            new Product("P005", "USB Cable",    "Accessories"),
            new Product("P002", "Wireless Mouse","Peripherals"),
            new Product("P008", "Laptop Stand",  "Accessories"),
            new Product("P001", "Mechanical Keyboard", "Peripherals"),
            new Product("P004", "HDMI Adapter",  "Accessories")
        };

        // ---- Linear search on the unsorted array ----
        String target = "P008";
        int li = ProductSearch.linearSearch(products, target);
        System.out.println("Linear search for " + target + ": index " + li
                + " -> " + (li >= 0 ? products[li] : "NOT FOUND"));

        int missing = ProductSearch.linearSearch(products, "P999");
        System.out.println("Linear search for P999: index " + missing);

        // ---- Binary search needs a sorted array ----
        Product[] sorted = products.clone();
        Arrays.sort(sorted, ProductSearch.byId());
        System.out.println("\nSorted by id:");
        for (Product p : sorted) System.out.println("  " + p);

        int bi = ProductSearch.binarySearch(sorted, target);
        System.out.println("\nBinary search for " + target + ": index " + bi
                + " -> " + (bi >= 0 ? sorted[bi] : "NOT FOUND"));

        int bMissing = ProductSearch.binarySearch(sorted, "P999");
        System.out.println("Binary search for P999: index " + bMissing);
    }
}
