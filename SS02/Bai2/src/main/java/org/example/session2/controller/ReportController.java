package org.example.session2.controller;

import java.util.List;
import org.example.session2.model.Student;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class ReportController {

    @GetMapping("/report")
    public String showReport(Model model) {
        List<Student> students = List.of(
                new Student("Nguyen Thi Binh", 92),
                new Student("Tran Minh Khoa", 75),
                new Student("Le Thu Ha", 55),
                new Student("Pham Duy An", 48)
        );

        model.addAttribute("studentList", students);
        model.addAttribute("reportTitle", "Bao cao diem cuoi ky");
        return "report";
    }
}
