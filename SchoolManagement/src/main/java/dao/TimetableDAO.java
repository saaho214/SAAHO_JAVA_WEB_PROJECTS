package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import model.Timetable;

public class TimetableDAO extends userdao {

	public boolean addLecture(Timetable t) {
		boolean status = false;
		String sql = "INSERT INTO timetable(class_id,day_name,lecture_time,subject_name,faculty_name) VALUES(?,?,?,?,?)";

		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, t.getClassId());
			ps.setString(2, t.getDayName());
			ps.setString(3, t.getLectureTime());
			ps.setString(4, t.getSubjectName());
			ps.setString(5, t.getFacultyName());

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