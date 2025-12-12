package tn.esprit.studentmanagement.controllers;



import org.springframework.web.bind.annotation.*;

@RestController
public class TestController {

    @GetMapping("/")
    public String home() {
        return "Student Management System - Kubernetes Workshop";
    }

    @GetMapping("/api/test")
    public String test() {
        return "{\"status\": \"OK\", \"message\": \"API is working\", \"database\": \"MySQL connected\"}";
    }
}
