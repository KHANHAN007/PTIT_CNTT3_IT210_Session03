package demo.hello.demo.model;

import java.util.List;

public class DashboardReport {
    private final int totalStudents;
    private final double averageGpa;
    private final Student topStudent;
    private final List<StatusStat> statusStats;

    public DashboardReport(int totalStudents, double averageGpa, Student topStudent, List<StatusStat> statusStats) {
        this.totalStudents = totalStudents;
        this.averageGpa = averageGpa;
        this.topStudent = topStudent;
        this.statusStats = statusStats;
    }

    public int getTotalStudents() {
        return totalStudents;
    }

    public double getAverageGpa() {
        return averageGpa;
    }

    public Student getTopStudent() {
        return topStudent;
    }

    public List<StatusStat> getStatusStats() {
        return statusStats;
    }

    public static class StatusStat {
        private final StudentStatus status;
        private final int count;
        private final double percent;

        public StatusStat(StudentStatus status, int count, double percent) {
            this.status = status;
            this.count = count;
            this.percent = percent;
        }

        public StudentStatus getStatus() {
            return status;
        }

        public int getCount() {
            return count;
        }

        public double getPercent() {
            return percent;
        }
    }
}

