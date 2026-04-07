package demo.hello.kiemtra.controller;

import demo.hello.kiemtra.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/employees")
public class EmployeeController {
    @GetMapping
    public String getEmployees(Model model) {
        List<Employee> employees = List.of(
                new Employee(1, "Lo van A", "Dao tao", 12000),
                new Employee(2, "Tran Thi B", "Dao tao", 9800),
                new Employee(3, "Le Van C", "Dao tao", 15000)
        );

        model.addAttribute("employees", employees);
        return "employee-list";
    }
}

