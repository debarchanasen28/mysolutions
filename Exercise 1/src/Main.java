/**
 * Demo driver for the inventory management system.
 */
public class Main {
    public static void main(String[] args) {
        Inventory inventory = new Inventory();

        // ADD
        inventory.addProduct(new Product("P001", "Steel Bolt M6", 5000, 0.12));
        inventory.addProduct(new Product("P002", "Hex Nut M6", 4800, 0.08));
        inventory.addProduct(new Product("P003", "Washer M6", 10000, 0.03));
        System.out.println("After adding " + inventory.size() + " products:");
        inventory.getAllProducts().forEach(System.out::println);

        // Duplicate add is rejected
        boolean dup = inventory.addProduct(new Product("P001", "Steel Bolt M6", 100, 0.12));
        System.out.println("\nDuplicate add of P001 accepted? " + dup);

        // UPDATE
        inventory.updateProduct("P002", 4500, 0.09);
        System.out.println("\nAfter updating P002: " + inventory.getProduct("P002"));

        // DELETE
        inventory.deleteProduct("P003");
        System.out.println("\nAfter deleting P003, size = " + inventory.size());

        // Lookup of missing item
        System.out.println("Lookup P003: " + inventory.getProduct("P003"));
    }
}
