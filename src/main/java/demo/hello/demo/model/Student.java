package demo.hello.demo.model;

public class Student {
    private final Long id;
    private final String fullName;
    private final String studentCode;
    private final String faculty;
    private final int enrollmentYear;
    private final double gpa;
    private final StudentStatus status;

    public Student(Long id,
                   String fullName,
                   String studentCode,
                   String faculty,
                   int enrollmentYear,
                   double gpa,
                   StudentStatus status) {
        this.id = id;
        this.fullName = fullName;
        this.studentCode = studentCode;
        this.faculty = faculty;
        this.enrollmentYear = enrollmentYear;
        this.gpa = gpa;
        this.status = status;
    }

    public Long getId() {
        return id;
    }

    public String getFullName() {
        return fullName;
    }

    public String getStudentCode() {
        return studentCode;
    }

    public String getFaculty() {
        return faculty;
    }

    public int getEnrollmentYear() {
        return enrollmentYear;
    }

    public double getGpa() {
        return gpa;
    }

    public StudentStatus getStatus() {
        return status;
    }
}

