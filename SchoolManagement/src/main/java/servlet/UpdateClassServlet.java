package servlet;

import dao.ClassDAO;
import model.Class;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/UpdateClassServlet")
public class UpdateClassServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));

		String className = request.getParameter("class_name");

		String sectionName = request.getParameter("section_name");

		String academicYear = request.getParameter("academic_year");

		String classTeacher = request.getParameter("class_teacher");

		Class c = new Class();

		c.setId(id);

		c.setClassName(className);

		c.setSectionName(sectionName);

		c.setAcademicYear(academicYear);

		c.setClassTeacher(classTeacher);

		ClassDAO dao = new ClassDAO();

		boolean status = dao.updateClass(c);

		if (status) {

			response.sendRedirect("admin/classes.jsp?msg=updated");

		} else {

			response.sendRedirect("admin/classes.jsp?msg=failed");
		}
	}
}