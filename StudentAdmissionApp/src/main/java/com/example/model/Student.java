package com.example.model;

public class Student {
    private String name;
    private String email;
    private String phone;
    private String branch;

    public Student(String name, String email, String phone, String branch) {
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.branch = branch;
    }

    public String getName() { return name; }
    public String getEmail() { return email; }
    public String getPhone() { return phone; }
    public String getBranch() { return branch; }
}
