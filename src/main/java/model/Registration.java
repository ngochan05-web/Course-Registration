package model;

public class Registration {

    private int id;
    private String studentCode;
    private String studentName;
    private String email;
    private String major;
    private String courseName;
    private String semester;
    private String schoolYear;

    public Registration() {
    }

    public Registration(int id, String studentCode, String studentName,
                        String email, String major, String courseName,
                        String semester, String schoolYear) {
        this.id = id;
        this.studentCode = studentCode;
        this.studentName = studentName;
        this.email = email;
        this.major = major;
        this.courseName = courseName;
        this.semester = semester;
        this.schoolYear = schoolYear;
    }

    public int getId() {
        return id;
    }

    public String getStudentCode() {
        return studentCode;
    }

    public String getStudentName() {
        return studentName;
    }

    public String getEmail() {
        return email;
    }

    public String getMajor() {
        return major;
    }

    public String getCourseName() {
        return courseName;
    }

    public String getSemester() {
        return semester;
    }

    public String getSchoolYear() {
        return schoolYear;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setStudentCode(String studentCode) {
        this.studentCode = studentCode;
    }

    public void setStudentName(String studentName) {
        this.studentName = studentName;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }

    public void setSemester(String semester) {
        this.semester = semester;
    }

    public void setSchoolYear(String schoolYear) {
        this.schoolYear = schoolYear;
    }
}