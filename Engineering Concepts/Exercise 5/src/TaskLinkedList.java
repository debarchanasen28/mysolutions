/**
 * A singly linked list managing Task objects.
 * Each node points only to the next node; the list keeps a head reference.
 */
public class TaskLinkedList {

    /** A node wraps one Task and a link to the next node. */
    private static class Node {
        Task task;
        Node next;
        Node(Task task) { this.task = task; }
    }

    private Node head; // first node; null when the list is empty
    private int size = 0;

    /**
     * Add a task at the end of the list.
     * O(n) because we walk to the tail (O(1) if we add at the head instead).
     */
    public void addTask(Task task) {
        Node node = new Node(task);
        if (head == null) {
            head = node;
        } else {
            Node cur = head;
            while (cur.next != null) {
                cur = cur.next;
            }
            cur.next = node;
        }
        size++;
    }

    /** Search by taskId. Returns the Task or null. O(n). */
    public Task searchById(String taskId) {
        Node cur = head;
        while (cur != null) {
            if (cur.task.getTaskId().equals(taskId)) {
                return cur.task;
            }
            cur = cur.next;
        }
        return null;
    }

    /** Print every task from head to tail. O(n). */
    public void traverse() {
        Node cur = head;
        while (cur != null) {
            System.out.println("  " + cur.task);
            cur = cur.next;
        }
    }

    /**
     * Delete the first task whose id matches. Relinks the previous node past the
     * deleted one. Returns false if not found. O(n).
     */
    public boolean deleteById(String taskId) {
        if (head == null) return false;

        if (head.task.getTaskId().equals(taskId)) { // deleting the head
            head = head.next;
            size--;
            return true;
        }

        Node prev = head;
        Node cur = head.next;
        while (cur != null) {
            if (cur.task.getTaskId().equals(taskId)) {
                prev.next = cur.next; // bypass the deleted node
                size--;
                return true;
            }
            prev = cur;
            cur = cur.next;
        }
        return false; // not found
    }

    public int size() { return size; }
}
