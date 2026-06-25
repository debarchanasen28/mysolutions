/**
 * Demo driver for the singly linked list task manager.
 */
public class Main {
    public static void main(String[] args) {
        TaskLinkedList tasks = new TaskLinkedList();

        // ADD
        tasks.addTask(new Task("T1", "Design schema",   "Done"));
        tasks.addTask(new Task("T2", "Build API",        "In Progress"));
        tasks.addTask(new Task("T3", "Write tests",      "Pending"));
        tasks.addTask(new Task("T4", "Deploy to staging","Pending"));
        System.out.println("All tasks (size " + tasks.size() + "):");
        tasks.traverse();

        // SEARCH
        System.out.println("\nSearch T3: " + tasks.searchById("T3"));
        System.out.println("Search T9: " + tasks.searchById("T9"));

        // DELETE head and a middle node
        tasks.deleteById("T1"); // head
        tasks.deleteById("T3"); // middle
        System.out.println("\nAfter deleting T1 and T3 (size " + tasks.size() + "):");
        tasks.traverse();

        // DELETE missing
        System.out.println("\nDelete T9 (missing) succeeded? " + tasks.deleteById("T9"));
    }
}
