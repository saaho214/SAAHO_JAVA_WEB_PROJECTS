package servlet;

import dao.SubjectDAO;
import model.Subject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddSubjectServlet")
public class AddSubjectServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {
			int classId = Integer.parseInt(request.getParameter("class_id"));
			String subjectName = request.getParameter("subject_name");
			String facultyName = request.getParameter("faculty_name");

			Subject s = new Subject();
			s.setClassId(classId);
			s.setSubjectName(subjectName);
			s.setFacultyName(facultyName);

			SubjectDAO dao = new SubjectDAO();
			boolean status = dao.addSubject(s);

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