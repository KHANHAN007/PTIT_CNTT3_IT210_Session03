package demo.hello.demo.controller;

import demo.hello.demo.service.StudentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {
    private final StudentService studentService;

    public DashboardController(StudentService studentService) {
        this.studentService = studentService;
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("report", studentService.getDashboardReport());
        return "dashboard/index";
    }

    @GetMapping("/")
    public String home() {
        return "redirect:/students";
    }
}

