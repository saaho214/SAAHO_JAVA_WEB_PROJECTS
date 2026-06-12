package servlet;

import dao.ClassDAO;
import model.Class;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/AddClassServlet")
public class AddClassServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String className = request.getParameter("class_name");
		String section = request.getParameter("section_name");
		String year = request.getParameter("academic_year");
		String teacher = request.getParameter("class_teacher");

		Class c = new Class(className, section, year, teacher);

		ClassDAO dao = new ClassDAO();

		boolean status = dao.addClass(c);

		if (status) {
			response.sendRedirect("admin/classes.jsp?msg=success");
		} else {
			response.sendRedirect("admin/classes.jsp?msg=failed");
		}
	}
}