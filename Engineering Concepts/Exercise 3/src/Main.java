/**
 * Demo driver: sort orders by totalPrice with Bubble Sort and Quick Sort.
 */
public class Main {
    public static void main(String[] args) {
        Order[] base = {
            new Order("O1", "Alice",   249.99),
            new Order("O2", "Bob",      89.50),
            new Order("O3", "Carol",  1299.00),
            new Order("O4", "Dave",    459.75),
            new Order("O5", "Erin",     89.50)  // tie with Bob to show stability behaviour
        };

        System.out.println("Original:");
        print(base);

        Order[] byBubble = base.clone();
        OrderSorter.bubbleSort(byBubble);
        System.out.println("\nBubble Sort (ascending by totalPrice):");
        print(byBubble);

        Order[] byQuick = base.clone();
        OrderSorter.quickSort(byQuick);
        System.out.println("\nQuick Sort (ascending by totalPrice):");
        print(byQuick);
    }

    private static void print(Order[] orders) {
        for (Order o : orders) System.out.println("  " + o);
    }
}
