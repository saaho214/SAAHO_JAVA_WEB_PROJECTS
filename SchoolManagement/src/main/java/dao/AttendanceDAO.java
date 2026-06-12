package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Attendance;

public class AttendanceDAO extends userdao {

	// 1. SAVE OR UPDATE DYNAMIC DAY-WISE ATTENDANCE
	public boolean saveAttendanceByDate(String email, String date, String status) {
		String sql = "INSERT INTO attendance (email, date, status) VALUES (?, ?, ?) " +
		             "ON DUPLICATE KEY UPDATE status = ?";
		try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
			pst.setString(1, email);
			pst.setString(2, date);
			pst.setString(3, status);
			pst.setString(4, status);
			return pst.executeUpdate() > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	// 2. FETCH STUDENTS MAP-LINKED VIA class_students FROM THE 'students' TABLE
	public List<Attendance> getClassAttendanceByDate(int classId, String date) {
		List<Attendance> list = new ArrayList<>();
		
		// Adjusted 'JOIN users u' to 'JOIN students s' to match your userdao configuration
		String sql = "SELECT s.name, cs.student_email, a.status " +
		             "FROM class_students cs " +
		             "JOIN students s ON cs.student_email = s.email " +
		             "LEFT JOIN attendance a ON s.email = a.email AND a.date = ? " +
		             "WHERE cs.class_id = ?";
		
		try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
			pst.setString(1, date);
			pst.setInt(2, classId);
			
			try (ResultSet rs = pst.executeQuery()) {
				while (rs.next()) {
					String status = rs.getString("status");
					if (status == null) {
						status = "Pending"; 
					}
					list.add(new Attendance(
						rs.getString("student_email"), 
						rs.getString("name"), 
						date, 
						status
					));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	// 3. FETCH GLOBAL ATTENDANCE SUMMARY COUNTS FOR THE DASHBOARD LOG
	public int[] getGlobalAttendanceCountsByDate(String date) {
	    int[] counts = new int[2]; // [0] = Present, [1] = Absent
	    String sql = "SELECT " +
	                 "SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) as present_count, " +
	                 "SUM(CASE WHEN status = 'Absent' THEN 1 ELSE 0 END) as absent_count " +
	                 "FROM attendance WHERE date = ?";
	                 
	    try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
	        pst.setString(1, date);
	        try (ResultSet rs = pst.executeQuery()) {
	            if (rs.next()) {
	                counts[0] = rs.getInt("present_count");
	                counts[1] = rs.getInt("absent_count");
	            }
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return counts;
	}

	public List<Attendance> getTodayAttendance() {
		List<Attendance> list = new ArrayList<>();
		// Select all students and their attendance status for today
		String sql = "SELECT s.name, s.email, a.status FROM students s "
				+ "LEFT JOIN attendance a ON s.email = a.email AND a.date = CURDATE() " + "WHERE s.role = 'user'";
		try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				String status = rs.getString("status");
				if (status == null)
					status = "Pending";
				list.add(new Attendance(rs.getString("email"), rs.getString("name"), "", status));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
}