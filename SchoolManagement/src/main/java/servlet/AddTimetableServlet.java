package servlet;

import dao.TimetableDAO;
import model.Timetable;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddTimetableServlet")
public class AddTimetableServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {
			int classId = Integer.parseInt(request.getParameter("class_id"));
			String dayName = request.getParameter("day_name");
			String lectureTime = request.getParameter("lecture_time");
			String subjectName = request.getParameter("subject_name");
			String facultyName = request.getParameter("faculty_name");

			Timetable t = new Timetable();
			t.setClassId(classId);
			t.setDayName(dayName);
			t.setLectureTime(lectureTime);
			t.setSubjectName(subjectName);
			t.setFacultyName(facultyName);

			TimetableDAO dao = new TimetableDAO();
			boolean status = dao.addLecture(t);

			if (status) {
				// Redirecting back to the unified class management dashboard page
				response.sendRedirect("admin/manage_classes.jsp?msg=success");
			} else {
				response.sendRedirect("admin/manage_classes.jsp?msg=failed");
			}
		} catch (NumberFormatException e) {
			e.printStackTrace();
			response.sendRedirect("admin/manage_classes.jsp?msg=invalid_input");
		}
	}
}