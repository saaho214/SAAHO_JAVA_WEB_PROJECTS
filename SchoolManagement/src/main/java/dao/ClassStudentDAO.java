package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import model.ClassStudent;

public class ClassStudentDAO extends userdao {

	public boolean assignStudent(ClassStudent cs) {
		boolean status = false;
		String sql = "INSERT INTO class_students(class_id,student_email) VALUES(?,?)";

		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, cs.getClassId());
			ps.setString(2, cs.getStudentEmail());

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