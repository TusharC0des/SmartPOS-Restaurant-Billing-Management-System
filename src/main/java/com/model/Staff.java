package com.model;

public class Staff {
    private int id;
    private String name;
    private String position;
    private String phone;
    private String email;
    private String shift;
    private String joinDate;
    private double performanceRating;
    private String status;

    // Constructor
    public Staff() {}

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getPosition() { return position; }
    public void setPosition(String position) { this.position = position; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getShift() { return shift; }
    public void setShift(String shift) { this.shift = shift; }

    public String getJoinDate() { return joinDate; }
    public void setJoinDate(String joinDate) { this.joinDate = joinDate; }

    public double getPerformanceRating() { return performanceRating; }
    public void setPerformanceRating(double performanceRating) { this.performanceRating = performanceRating; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
