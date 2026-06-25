/**
 * Employee records stored in a plain fixed-size array (no ArrayList), to show
 * raw array operations: add, search, traverse, delete.
 */
public class EmployeeManager {
    private final Employee[] employees;
    private int count = 0; // number of filled slots

    public EmployeeManager(int capacity) {
        this.employees = new Employee[capacity];
    }

    /** Add at the next free slot. Returns false if the array is full. O(1). */
    public boolean addEmployee(Employee e) {
        if (count == employees.length) {
            return false; // array is full (fixed capacity)
        }
        employees[count] = e;
        count++;
        return true;
    }

    /** Linear search by employeeId. Returns the index or -1. O(n). */
    public int searchById(String employeeId) {
        for (int i = 0; i < count; i++) {
            if (employees[i].getEmployeeId().equals(employeeId)) {
                return i;
            }
        }
        return -1;
    }

    /** Convenience: return the Employee or null. O(n). */
    public Employee getById(String employeeId) {
        int i = searchById(employeeId);
        return i >= 0 ? employees[i] : null;
    }

    /** Print every employee. O(n). */
    public void traverse() {
        for (int i = 0; i < count; i++) {
            System.out.println("  " + employees[i]);
        }
    }

    /**
     * Delete by id. Shifts later elements left to keep the array contiguous.
     * Returns false if not found. O(n).
     */
    public boolean deleteById(String employeeId) {
        int idx = searchById(employeeId);
        if (idx == -1) return false;
        for (int i = idx; i < count - 1; i++) {
            employees[i] = employees[i + 1]; // shift left
        }
        employees[count - 1] = null; // clear the now-duplicate last slot
        count--;
        return true;
    }

    public int size() { return count; }
}
