package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.AnnouncementDAO;

@WebServlet("/DeleteAnnouncementServlet")
public class DeleteAnnouncementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Extract row ID target string safely converted to Integer
        String idParam = request.getParameter("id");
        
        if (idParam != null) {
            try {
                int id = Integer.parseInt(idParam);
                AnnouncementDAO dao = new AnnouncementDAO();
                dao.deleteAnnouncement(id);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        
        // Return view natively refreshed to interface
        response.sendRedirect(request.getContextPath() + "/admin/announcement.jsp");
    }
}