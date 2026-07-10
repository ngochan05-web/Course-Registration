package dao;

import model.Registration;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RegistrationDAO {

    public List<Registration> getAll() {
        List<Registration> list = new ArrayList<>();
        String sql = "SELECT * FROM registrations";

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Registration r = new Registration(
                        rs.getInt("id"),
                        rs.getString("student_code"),
                        rs.getString("student_name"),
                        rs.getString("email"),
                        rs.getString("major"),
                        rs.getString("course_name"),
                        rs.getString("semester"),
                        rs.getString("school_year")
                );
                list.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public void add(Registration r) {
        String sql = "INSERT INTO registrations(student_code, student_name, email, major, course_name, semester, school_year) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, r.getStudentCode());
            ps.setString(2, r.getStudentName());
            ps.setString(3, r.getEmail());
            ps.setString(4, r.getMajor());
            ps.setString(5, r.getCourseName());
            ps.setString(6, r.getSemester());
            ps.setString(7, r.getSchoolYear());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public Registration getById(int id) {
        String sql = "SELECT * FROM registrations WHERE id = ?";

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new Registration(
                        rs.getInt("id"),
                        rs.getString("student_code"),
                        rs.getString("student_name"),
                        rs.getString("email"),
                        rs.getString("major"),
                        rs.getString("course_name"),
                        rs.getString("semester"),
                        rs.getString("school_year")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    public void update(Registration r) {
        String sql = "UPDATE registrations SET student_code=?, student_name=?, email=?, major=?, course_name=?, semester=?, school_year=? WHERE id=?";

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, r.getStudentCode());
            ps.setString(2, r.getStudentName());
            ps.setString(3, r.getEmail());
            ps.setString(4, r.getMajor());
            ps.setString(5, r.getCourseName());
            ps.setString(6, r.getSemester());
            ps.setString(7, r.getSchoolYear());
            ps.setInt(8, r.getId());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void delete(int id) {
        String sql = "DELETE FROM registrations WHERE id = ?";

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}