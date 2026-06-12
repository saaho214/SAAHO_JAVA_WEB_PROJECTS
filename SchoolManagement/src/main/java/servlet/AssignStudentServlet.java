package servlet;

import dao.ClassStudentDAO;
import model.ClassStudent;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AssignStudentServlet")
public class AssignStudentServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
		try {
			int classId = Integer.parseInt(request.getParameter("class_id"));
			String email = request.getParameter("student_email");

			ClassStudent cs = new ClassStudent();
			cs.setClassId(classId);
			cs.setStudentEmail(email);

			ClassStudentDAO dao = new ClassStudentDAO();
			boolean status = dao.assignStudent(cs);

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