import java.util.Comparator;

/**
 * Search algorithms over a Book array, keyed on title.
 * Title comparison is case-insensitive.
 */
public class BookSearch {

    /**
     * Linear search by title: scan every book until a match.
     * Works on an unsorted array. Time: O(n).
     */
    public static int linearSearchByTitle(Book[] books, String title) {
        for (int i = 0; i < books.length; i++) {
            if (books[i].getTitle().equalsIgnoreCase(title)) {
                return i;
            }
        }
        return -1;
    }

    /**
     * Binary search by title: repeatedly halve a SORTED array.
     * Requires the array sorted by title (case-insensitive). Time: O(log n).
     */
    public static int binarySearchByTitle(Book[] sortedBooks, String title) {
        int low = 0;
        int high = sortedBooks.length - 1;
        while (low <= high) {
            int mid = low + (high - low) / 2;
            int cmp = sortedBooks[mid].getTitle().compareToIgnoreCase(title);
            if (cmp == 0) {
                return mid;
            } else if (cmp < 0) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }
        return -1;
    }

    /** Comparator to sort books by title (used to prepare binary search input). */
    public static Comparator<Book> byTitle() {
        return Comparator.comparing(Book::getTitle, String.CASE_INSENSITIVE_ORDER);
    }
}
