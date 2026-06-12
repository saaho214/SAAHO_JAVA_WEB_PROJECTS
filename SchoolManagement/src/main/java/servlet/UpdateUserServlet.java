package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;

import java.io.IOException;
import dao.userdao;

@WebServlet("/UpdateUserServlet")
public class UpdateUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UpdateUserServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String pass = request.getParameter("pass");
        String role = request.getParameter("role");
        
        String phoneStr = request.getParameter("phone");
        String dob = request.getParameter("dob");
        String address = request.getParameter("address");

        // Parse String phone explicitly into long type safely
        long phone = 0;
        if (phoneStr != null && !phoneStr.trim().isEmpty()) {
            try {
                phone = Long.parseLong(phoneStr.trim());
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // Initialize user model with all 7 criteria items
        User user = new User(name, email, pass, role, phone, dob, address);
        userdao dao = new userdao();

        try {
            if (dao.updateUser(user)) {
                response.sendRedirect("admin/admin_dashboard.jsp?update=success");
            } else {
                response.sendRedirect("admin/admin_dashboard.jsp?update=failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/admin_dashboard.jsp?update=failed");
        }
    }
}