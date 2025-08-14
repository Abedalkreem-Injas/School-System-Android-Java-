package com.example.schoolhub;

public class Assignment {
    private int assignmentId;
    private String title;
    private String description;
    private String dueDate;

    public Assignment(int assignmentId, String title, String description, String dueDate) {
        this.assignmentId = assignmentId;
        this.title = title;
        this.description = description;
        this.dueDate = dueDate;
    }

    public int getAssignmentId() {
        return assignmentId;
    }

    public String getTitle() {
        return title;
    }

    public String getDescription() {
        return description;
    }

    public String getDueDate() {
        return dueDate;
    }
}
