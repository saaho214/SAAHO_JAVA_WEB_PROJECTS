package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import dao.GradeDAO;
import dao.userdao;
import model.Grade;
import java.io.IOException;

@WebServlet("/AddGradeServlet")
public class AddGradeServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// 1. Get Profile Info
		String email = request.getParameter("email");
		String phoneStr = request.getParameter("phone");
		String dob = request.getParameter("dob");
		String address = request.getParameter("address");

		// 2. Get Grade Info
		String subject = request.getParameter("subject");
		int marks = Integer.parseInt(request.getParameter("marks"));
		String sem = request.getParameter("semester");

		try {
			userdao udao = new userdao();
			GradeDAO gdao = new GradeDAO();

			// Perform Profile Update (We pass null for image if not updating it here)
			boolean profileUpdated = udao.updateFullProfile(email, phoneStr, dob, address, null);

			// Perform Grade Insertion
			Grade g = new Grade(email, subject, marks, sem);
			boolean gradeSaved = gdao.addGrade(g);

			if (profileUpdated && gradeSaved) {
				response.sendRedirect("admin/add_grades.jsp?msg=success");
			} else {
				response.sendRedirect("admin/add_grades.jsp?msg=error");
			}
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("admin/add_grades.jsp?msg=error");
		}
	}
}