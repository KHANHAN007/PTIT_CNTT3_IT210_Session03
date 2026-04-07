package demo.hello.demo.model;

public enum StudentStatus {
    STUDYING("Đang học", "success"),
    ON_HOLD("Bảo lưu", "warning"),
    GRADUATED("Tốt  nghiệp", "primary");

    private final String label;
    private final String badgeClass;

    StudentStatus(String label, String badgeClass) {
        this.label = label;
        this.badgeClass = badgeClass;
    }

    public String getLabel() {
        return label;
    }

    public String getBadgeClass() {
        return badgeClass;
    }
}

