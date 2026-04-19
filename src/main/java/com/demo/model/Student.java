package com.demo.model;

public class Student {
    private String fullName;
    private int score;

    // Constructor mặc định
    public Student() {
    }

    // Constructor có tham số để khởi tạo nhanh trong Controller
    public Student(String fullName, int score) {
        this.fullName = fullName;
        this.score = score;
    }

    // Getter và Setter cho FullName
    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    // Getter và Setter cho Score
    public int getScore() {
        return score;
    }

    public void setScore(int score) {
        this.score = score;
    }
}