package demo.hello.demo.service;

import demo.hello.demo.model.DashboardReport;
import demo.hello.demo.model.Student;
import demo.hello.demo.model.StudentStatus;
import demo.hello.demo.repository.StudentRepository;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class StudentService {
    private final StudentRepository studentRepository;

    public StudentService(StudentRepository studentRepository) {
        this.studentRepository = studentRepository;
    }

    public List<Student> getStudents(String search, String faculty, String sortBy) {
        List<Student> filtered = studentRepository.findAll().stream()
                .filter(student -> matchesSearch(student, search))
                .filter(student -> matchesFaculty(student, faculty))
                .collect(Collectors.toList());

        if ("name".equalsIgnoreCase(sortBy)) {
            filtered.sort(Comparator.comparing(Student::getFullName, String.CASE_INSENSITIVE_ORDER));
        } else if ("gpa".equalsIgnoreCase(sortBy)) {
            filtered.sort(Comparator.comparingDouble(Student::getGpa).reversed());
        }

        return filtered;
    }

    public Optional<Student> getStudentDetail(Long id) {
        return studentRepository.findById(id);
    }

    public DashboardReport getDashboardReport() {
        List<Student> all = studentRepository.findAll();
        int total = all.size();

        double avgGpa = total == 0 ? 0.0 : all.stream().mapToDouble(Student::getGpa).average().orElse(0.0);

        Student topStudent = all.stream()
                .max(Comparator.comparingDouble(Student::getGpa))
                .orElse(null);

        List<DashboardReport.StatusStat> statusStats = Arrays.stream(StudentStatus.values())
                .map(status -> {
                    long count = all.stream().filter(student -> student.getStatus() == status).count();
                    double percent = total == 0 ? 0.0 : (count * 100.0 / total);
                    return new DashboardReport.StatusStat(status, (int) count, percent);
                })
                .collect(Collectors.toList());

        return new DashboardReport(total, avgGpa, topStudent, statusStats);
    }

    private boolean matchesSearch(Student student, String search) {
        if (search == null || search.isBlank()) {
            return true;
        }
        return student.getFullName().toLowerCase(Locale.ROOT)
                .contains(search.trim().toLowerCase(Locale.ROOT));
    }

    private boolean matchesFaculty(Student student, String faculty) {
        if (faculty == null || faculty.isBlank()) {
            return true;
        }
        return student.getFaculty().equalsIgnoreCase(faculty.trim());
    }
}

