package model;

import java.sql.Timestamp;

public class Announcement {
    private int id;
    private String title;
    private String message;
    private String className; // maps to class_name column
    private Timestamp createdAt; // maps to created_at column

    // Default Constructor
    public Announcement() {}

    // Parameterized Constructor
    public Announcement(int id, String title, String message, String className, Timestamp createdAt) {
        this.id = id;
        this.title = title;
        this.message = message;
        this.className = className;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public String getClass_name() { return className; } // Named exactly to match .getClass_name() in JSP
    public void setClass_name(String className) { this.className = className; }

    public Timestamp getCreated_at() { return createdAt; } // Named exactly to match .getCreated_at() in JSP
    public void setCreated_at(Timestamp createdAt) { this.createdAt = createdAt; }
}