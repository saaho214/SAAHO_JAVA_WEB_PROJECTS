package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import dao.AttendanceDAO;
import java.io.IOException;

@WebServlet("/MarkAttendanceServlet")
public class MarkAttendanceServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		AttendanceDAO dao = new AttendanceDAO();
		
		// 1. Capture class contextual parameters to preserve redirect state view
		String classId = request.getParameter("classId");
		String attendanceDate = request.getParameter("attendanceDate");
		
		// 2. Read the full listing of evaluated student emails sent by the table form
		String[] emails = request.getParameterValues("studentEmails");

		try {
			if (emails != null && attendanceDate != null) {
				for (String email : emails) {
					// Replicate the exact parameter scrubbing logic used in the JSP view
					String paramName = "status_" + email.replace(".", "_").replace("@", "_");
					String status = request.getParameter(paramName);
					
					// Default fallback constraint handling
					if (status == null) {
						status = "Absent";
					}
					
					// Persist directly using the custom dynamic day-wise signature query
					dao.saveAttendanceByDate(email, attendanceDate, status);
				}
			}
			
			// Redirect smoothly back to the exact class/date filtered view with a success banner indicator
			response.sendRedirect(request.getContextPath() + "/manage_attendance.jsp?classId=" + classId 
					+ "&attendanceDate=" + attendanceDate + "&msg=success");
					
		} catch (Exception e) {
			e.printStackTrace();
			// Graceful error fallback redirection loop back to the user context matrix
			response.sendRedirect(request.getContextPath() + "/manage_attendance.jsp?classId=" + classId 
					+ "&attendanceDate=" + attendanceDate + "&msg=error");
		}
	}
}