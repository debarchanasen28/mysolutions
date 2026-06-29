import java.util.Arrays;

/**
 * Demo driver: find books by title using linear and binary search.
 */
public class Main {
    public static void main(String[] args) {
        Book[] books = {
            new Book("B3", "The Pragmatic Programmer", "Hunt & Thomas"),
            new Book("B1", "Clean Code",               "Robert C. Martin"),
            new Book("B5", "Refactoring",              "Martin Fowler"),
            new Book("B2", "Effective Java",           "Joshua Bloch"),
            new Book("B4", "Design Patterns",          "Gang of Four")
        };

        // ---- Linear search on the unsorted array ----
        String target = "Refactoring";
        int li = BookSearch.linearSearchByTitle(books, target);
        System.out.println("Linear search for \"" + target + "\": index " + li
                + " -> " + (li >= 0 ? books[li] : "NOT FOUND"));

        int miss = BookSearch.linearSearchByTitle(books, "Unknown Title");
        System.out.println("Linear search for \"Unknown Title\": index " + miss);

        // ---- Binary search needs a sorted array ----
        Book[] sorted = books.clone();
        Arrays.sort(sorted, BookSearch.byTitle());
        System.out.println("\nSorted by title:");
        for (Book b : sorted) System.out.println("  " + b);

        int bi = BookSearch.binarySearchByTitle(sorted, target);
        System.out.println("\nBinary search for \"" + target + "\": index " + bi
                + " -> " + (bi >= 0 ? sorted[bi] : "NOT FOUND"));

        int bMiss = BookSearch.binarySearchByTitle(sorted, "Unknown Title");
        System.out.println("Binary search for \"Unknown Title\": index " + bMiss);
    }
}
