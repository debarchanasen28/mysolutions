/**
 * Sorting algorithms for orders, ascending by totalPrice.
 * (Reverse the comparisons, or the array afterwards, to prioritise high-value orders.)
 */
public class OrderSorter {

    /**
     * Bubble Sort: repeatedly step through the array, swapping adjacent
     * out-of-order pairs, until no swaps are needed. Time: O(n^2).
     */
    public static void bubbleSort(Order[] orders) {
        int n = orders.length;
        for (int i = 0; i < n - 1; i++) {
            boolean swapped = false;
            for (int j = 0; j < n - 1 - i; j++) {
                if (orders[j].getTotalPrice() > orders[j + 1].getTotalPrice()) {
                    Order tmp = orders[j];
                    orders[j] = orders[j + 1];
                    orders[j + 1] = tmp;
                    swapped = true;
                }
            }
            if (!swapped) break; // already sorted -> early exit (best case O(n))
        }
    }

    /**
     * Quick Sort: pick a pivot, partition the array around it, recurse on each
     * side. Average time: O(n log n); worst case O(n^2).
     */
    public static void quickSort(Order[] orders) {
        quickSort(orders, 0, orders.length - 1);
    }

    private static void quickSort(Order[] orders, int low, int high) {
        if (low < high) {
            int p = partition(orders, low, high);
            quickSort(orders, low, p - 1);
            quickSort(orders, p + 1, high);
        }
    }

    private static int partition(Order[] orders, int low, int high) {
        double pivot = orders[high].getTotalPrice(); // last element as pivot
        int i = low - 1;
        for (int j = low; j < high; j++) {
            if (orders[j].getTotalPrice() <= pivot) {
                i++;
                swap(orders, i, j);
            }
        }
        swap(orders, i + 1, high);
        return i + 1;
    }

    private static void swap(Order[] a, int i, int j) {
        Order tmp = a[i];
        a[i] = a[j];
        a[j] = tmp;
    }
}
