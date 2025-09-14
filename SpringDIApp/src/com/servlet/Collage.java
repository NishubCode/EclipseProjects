package com.servlet;

public class Collage {
    private Student student;

    public Collage(Student student) {
        this.student = student;
    }

    public void show() {
        System.out.println("Inside College class...");
        student.display();
    }
}
