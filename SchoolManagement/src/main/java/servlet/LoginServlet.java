package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import dao.userdao;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public LoginServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String email = request.getParameter("email");
		String pass = request.getParameter("pass");

		try {
			userdao dao = new userdao();
			String role = dao.loginUser(email, pass);
			if (role != null) {
				HttpSession s = request.getSession();
				s.setAttribute("email", email);
				s.setAttribute("role", role);
				s.setMaxInactiveInterval(10000);

				if (role.equals("admin")) {
					response.sendRedirect("admin/admin_dashboard.jsp");
				} else {
					response.sendRedirect("user/user_dashboard.jsp");
				}
			} else {
				response.sendRedirect("login.jsp?error=1");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}
