package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DashboardReportDAO extends userdao {

    // 1. Fetch total counts across specific system boundaries
    public Map<String, Integer> getSummaryCounts() {
        Map<String, Integer> counts = new HashMap<>();
        counts.put("classes", 0);
        counts.put("students", 0);
        counts.put("timetable", 0);

        String classSql = "SELECT COUNT(*) FROM classes";
        String studentSql = "SELECT COUNT(*) FROM students WHERE role = 'user'";
        String ttSql = "SELECT COUNT(*) FROM timetable";

        try (Connection con = getConnection()) {
            try (PreparedStatement ps = con.prepareStatement(classSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) counts.put("classes", rs.getInt(1));
            }
            try (PreparedStatement ps = con.prepareStatement(studentSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) counts.put("students", rs.getInt(1));
            }
            try (PreparedStatement ps = con.prepareStatement(ttSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) counts.put("timetable", rs.getInt(1));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return counts;
    }

    // 2. Fetch Performance Reports by Subject (Aggregating grades)
    public List<Map<String, Object>> getSubjectPerformanceReport() {
        List<Map<String, Object>> report = new ArrayList<>();
        String sql = "SELECT subject_name, AVG(marks) as avg_marks, COUNT(email) as submission_count " +
                     "FROM grades GROUP BY subject_name ORDER BY avg_marks DESC";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> line = new HashMap<>();
                line.put("subject", rs.getString("subject_name"));
                line.put("avg", Math.round(rs.getDouble("avg_marks") * 10.0) / 10.0);
                line.put("count", rs.getInt("submission_count"));
                report.add(line);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return report;
    }

    // 3. Compute Overall Attendance Metrics
    public Map<String, Object> getGlobalAttendanceMetrics() {
        Map<String, Object> data = new HashMap<>();
        String sql = "SELECT COUNT(*) as total, SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) as present FROM attendance";
        
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                int total = rs.getInt("total");
                int present = rs.getInt("present");
                double rate = (total > 0) ? ((double) present / total) * 100 : 0.0;
                
                data.put("total", total);
                data.put("rate", Math.round(rate * 10.0) / 10.0);
            } else {
                data.put("total", 0);
                data.put("rate", 0.0);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return data;
    }
    
 // 4. FETCH AT-RISK STUDENTS (Averages < 50% or Attendance < 75%)
    public List<Map<String, Object>> getAtRiskStudents() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT u.name, u.email, " +
                     "IFNULL(ROUND(AVG(g.marks), 1), 0) as avg_grade, " +
                     "IFNULL(ROUND(SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.id), 1), 0) as att_rate " +
                     "FROM users u " +
                     "LEFT JOIN grades g ON u.email = g.email " +
                     "LEFT JOIN attendance a ON u.email = a.email " +
                     "WHERE u.role = 'user' " +
                     "GROUP BY u.email, u.name " +
                     "HAVING avg_grade < 50 OR att_rate < 75.0 " +
                     "ORDER BY avg_grade ASC LIMIT 5";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("name", rs.getString("name"));
                map.put("email", rs.getString("email"));
                map.put("avg_grade", rs.getDouble("avg_grade"));
                map.put("att_rate", rs.getDouble("att_rate"));
                list.add(map);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // 5. FETCH CLASS COMPARATIVE PERFORMANCE RANKINGS
    public List<Map<String, Object>> getClassPerformanceLeaderboard() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT c.class_name, c.section_name, c.class_teacher, " +
                     "IFNULL(ROUND(AVG(g.marks), 1), 0) as class_avg " +
                     "FROM classes c " +
                     "JOIN class_students cs ON c.id = cs.class_id " +
                     "LEFT JOIN grades g ON cs.student_email = g.email " +
                     "GROUP BY c.id, c.class_name, c.section_name, c.class_teacher " +
                     "ORDER BY class_avg DESC";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("className", rs.getString("class_name") + " (" + rs.getString("section_name") + ")");
                map.put("teacher", rs.getString("class_teacher"));
                map.put("classAvg", rs.getDouble("class_avg"));
                list.add(map);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    
}