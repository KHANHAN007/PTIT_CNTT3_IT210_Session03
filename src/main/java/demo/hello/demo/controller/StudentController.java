package demo.hello.demo.controller;

import demo.hello.demo.model.Student;
import demo.hello.demo.service.StudentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

import static org.springframework.http.HttpStatus.NOT_FOUND;

@Controller
@RequestMapping("/students")
public class StudentController {
    private final StudentService studentService;

    public StudentController(StudentService studentService) {
        this.studentService = studentService;
    }

    @GetMapping
    public String listStudents(@RequestParam(required = false) String search,
                               @RequestParam(required = false) String faculty,
                               @RequestParam(required = false) String sortBy,
                               Model model) {
        List<Student> students = studentService.getStudents(search, faculty, sortBy);
        model.addAttribute("students", students);
        model.addAttribute("search", search);
        model.addAttribute("faculty", faculty);
        model.addAttribute("sortBy", sortBy);
        model.addAttribute("resultCount", students.size());
        return "students/list";
    }

    @GetMapping("/detail")
    public String studentDetail(@RequestParam Long id, Model model) {
        Student student = studentService.getStudentDetail(id)
                .orElseThrow(() -> new ResponseStatusException(NOT_FOUND, "Khong tim thay sinh vien"));
        model.addAttribute("student", student);
        return "students/detail";
    }
}

