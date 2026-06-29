import java.util.Comparator;

/**
 * Search algorithms over arrays of Product, keyed on productId.
 */
public class ProductSearch {

    /**
     * Linear search: scan every element until a match is found.
     * Works on an unsorted array. Time: O(n).
     */
    public static int linearSearch(Product[] products, String targetId) {
        for (int i = 0; i < products.length; i++) {
            if (products[i].getProductId().equals(targetId)) {
                return i; // found at index i
            }
        }
        return -1; // not found
    }

    /**
     * Binary search: repeatedly halve a SORTED array.
     * Requires the array to be sorted by productId. Time: O(log n).
     */
    public static int binarySearch(Product[] sortedProducts, String targetId) {
        int low = 0;
        int high = sortedProducts.length - 1;
        while (low <= high) {
            int mid = low + (high - low) / 2; // avoids overflow
            int cmp = sortedProducts[mid].getProductId().compareTo(targetId);
            if (cmp == 0) {
                return mid;            // found
            } else if (cmp < 0) {
                low = mid + 1;         // search right half
            } else {
                high = mid - 1;        // search left half
            }
        }
        return -1; // not found
    }

    /** Helper: comparator to sort products by id (used to prepare binary search input). */
    public static Comparator<Product> byId() {
        return Comparator.comparing(Product::getProductId);
    }
}
