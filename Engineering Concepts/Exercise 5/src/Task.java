/**
 * A task in the task management system.
 */
public class Task {
    private final String taskId;
    private String taskName;
    private String status; // e.g. "Pending", "In Progress", "Done"

    public Task(String taskId, String taskName, String status) {
        this.taskId = taskId;
        this.taskName = taskName;
        this.status = status;
    }

    public String getTaskId()   { return taskId; }
    public String getTaskName() { return taskName; }
    public String getStatus()   { return status; }

    public void setTaskName(String taskName) { this.taskName = taskName; }
    public void setStatus(String status)     { this.status = status; }

    @Override
    public String toString() {
        return String.format("Task[id=%s, name=%s, status=%s]",
                taskId, taskName, status);
    }
}
