package demo.hello.demo.repository;

import demo.hello.demo.model.Student;
import demo.hello.demo.model.StudentStatus;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Repository
public class StudentRepository {
    private final List<Student> students = new ArrayList<>();

    public StudentRepository() {
        students.add(new Student(1L, "Đặng Khánh An", "SV001", "CNTT", 2022, 3.75, StudentStatus.STUDYING));
        students.add(new Student(2L, "Trương Hà Cẩm Linh", "SV002", "CNTT", 2021, 3.90, StudentStatus.STUDYING));
        students.add(new Student(3L, "Vi Trung Quý", "SV003", "KTPM", 2020, 3.45, StudentStatus.GRADUATED));
        students.add(new Student(4L, "Trần Khánh An", "SV004", "HTTT", 2023, 3.20, StudentStatus.ON_HOLD));
        students.add(new Student(5L, "Lê Hoàng Xuân Vinh", "SV005", "CNTT", 2022, 3.60, StudentStatus.STUDYING));
        students.add(new Student(6L, "Chu Văn Ninh", "SV006", "KTPM", 2021, 3.82, StudentStatus.STUDYING));
    }

    public List<Student> findAll() {
        return new ArrayList<>(students);
    }

    public Optional<Student> findById(Long id) {
        return students.stream().filter(student -> student.getId().equals(id)).findFirst();
    }
}

