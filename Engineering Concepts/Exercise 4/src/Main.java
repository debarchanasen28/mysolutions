/**
 * Demo driver for the array-backed employee management system.
 */
public class Main {
    public static void main(String[] args) {
        EmployeeManager mgr = new EmployeeManager(5); // fixed capacity of 5

        // ADD
        mgr.addEmployee(new Employee("E01", "Alice", "Engineer",        95000));
        mgr.addEmployee(new Employee("E02", "Bob",   "Manager",        110000));
        mgr.addEmployee(new Employee("E03", "Carol", "Analyst",         72000));
        mgr.addEmployee(new Employee("E04", "Dave",  "Designer",        68000));
        System.out.println("After adding, size = " + mgr.size());
        mgr.traverse();

        // SEARCH
        System.out.println("\nSearch E03: " + mgr.getById("E03"));
        System.out.println("Search E99: " + mgr.getById("E99"));

        // DELETE (E02 -> remaining elements shift left)
        mgr.deleteById("E02");
        System.out.println("\nAfter deleting E02, size = " + mgr.size());
        mgr.traverse();

        // Fill to capacity and show full-array behaviour
        mgr.addEmployee(new Employee("E05", "Erin", "QA", 71000));
        mgr.addEmployee(new Employee("E06", "Frank", "Intern", 40000));
        boolean overflow = mgr.addEmployee(new Employee("E07", "Grace", "Lead", 120000));
        System.out.println("\nAdd beyond capacity accepted? " + overflow);
    }
}
