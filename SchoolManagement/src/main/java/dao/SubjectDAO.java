package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import model.Subject;

public class SubjectDAO extends userdao {

	public boolean addSubject(Subject s) {
		boolean status = false;
		String sql = "INSERT INTO subjects(class_id,subject_name,faculty_name) VALUES(?,?,?)";

		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, s.getClassId());
			ps.setString(2, s.getSubjectName());
			ps.setString(3, s.getFacultyName());

			int rows = ps.executeUpdate();
			if (rows > 0) {
				status = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}
}