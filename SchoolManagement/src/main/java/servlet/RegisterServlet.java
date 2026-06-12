package servlet;

import java.io.IOException;
import dao.userdao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public RegisterServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Fetch traditional parameters
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String pass = request.getParameter("pass");
        String role = request.getParameter("role");
        
        // Fetch newly added parameters
        String phoneStr = request.getParameter("phone");
        String dob = request.getParameter("dob");
        String address = request.getParameter("address");

        // Parse phone number safely to match your model long type
        long phone = 0;
        if (phoneStr != null && !phoneStr.trim().isEmpty()) {
            try {
                phone = Long.parseLong(phoneStr.trim());
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // Pass all 7 parameters into your model constructor
        User user = new User(name, email, pass, role, phone, dob, address);
        userdao dao = new userdao();

        try {
            if (dao.registerUser(user)) {
                response.sendRedirect("login.jsp?success=1");
            } else {
                response.sendRedirect("register.jsp?error=1"); 
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=1");
        }
    }
}