package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClassDAO extends userdao {

	// ADD CLASS
	public boolean addClass(model.Class c) {
		boolean status = false;
		String sql = "INSERT INTO classes(class_name,section_name,academic_year,class_teacher) VALUES(?,?,?,?)";

		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, c.getClassName());
			ps.setString(2, c.getSectionName());
			ps.setString(3, c.getAcademicYear());
			ps.setString(4, c.getClassTeacher());

			int rows = ps.executeUpdate();
			if (rows > 0) {
				status = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	// GET ALL CLASSES
	public List<model.Class> getAllClasses() {
		List<model.Class> list = new ArrayList<>();
		String sql = "SELECT * FROM classes ORDER BY id DESC";

		try (Connection con = getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				model.Class c = new model.Class();
				c.setId(rs.getInt("id"));
				c.setClassName(rs.getString("class_name"));
				c.setSectionName(rs.getString("section_name"));
				c.setAcademicYear(rs.getString("academic_year"));
				c.setClassTeacher(rs.getString("class_teacher"));
				list.add(c);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	// DELETE CLASS
	public boolean deleteClass(int id) {
		boolean status = false;
		String sql = "DELETE FROM classes WHERE id=?";

		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, id);
			int rows = ps.executeUpdate();
			if (rows > 0) {
				status = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	// UPDATE CLASS
	public boolean updateClass(model.Class c) {
		boolean status = false;
		String sql = "UPDATE classes SET class_name=?, section_name=?, academic_year=?, class_teacher=? WHERE id=?";

		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, c.getClassName());
			ps.setString(2, c.getSectionName());
			ps.setString(3, c.getAcademicYear());
			ps.setString(4, c.getClassTeacher());
			ps.setInt(5, c.getId());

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