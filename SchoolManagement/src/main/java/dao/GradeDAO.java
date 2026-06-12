package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Grade;

public class GradeDAO extends userdao {

	public boolean addGrade(Grade g) {
		String sql = "INSERT INTO grades (email, subject_name, marks, semester) VALUES (?, ?, ?, ?)";
		try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
			pst.setString(1, g.getEmail());
			pst.setString(2, g.getSubjectName());
			pst.setInt(3, g.getMarks());
			pst.setString(4, g.getSemester());
			return pst.executeUpdate() > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public List<Grade> getGradesByStudent(String email) {
		List<Grade> list = new ArrayList<>();
		String sql = "SELECT * FROM grades WHERE email = ?";
		try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
			pst.setString(1, email);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				Grade g = new Grade();
				g.setSubjectName(rs.getString("subject_name"));
				g.setMarks(rs.getInt("marks"));
				g.setSemester(rs.getString("semester"));
				list.add(g);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
}