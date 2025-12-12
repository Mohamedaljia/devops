package tn.esprit.studentmanagement.controllers;



import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api")
public class HealthController {

    @GetMapping("/health")
    public String health() {
        return "Student Management API is UP and RUNNING";
    }

    @GetMapping("/department/getAllDepartment")
    public String getAllDepartment() {
        return "[]"; // Retourne un tableau JSON vide pour l'atelier
    }

    @PostMapping("/department/createDepartment")
    public String createDepartment(@RequestBody Object department) {
        return "{\"id\": 1, \"name\": \"Test\", \"location\": \"Test\"}";
    }
}
