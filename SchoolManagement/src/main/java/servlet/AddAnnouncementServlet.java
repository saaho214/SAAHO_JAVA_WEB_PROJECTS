package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.AnnouncementDAO;
import model.Announcement;

@WebServlet("/AddAnnouncementServlet")
public class AddAnnouncementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Fetch form parameters
        String title = request.getParameter("title");
        String className = request.getParameter("class_name");
        String message = request.getParameter("message");
        
        // Map to model object
        Announcement ann = new Announcement();
        ann.setTitle(title);
        ann.setClass_name(className);
        ann.setMessage(message);
        
        // Save to Database via DAO
        AnnouncementDAO dao = new AnnouncementDAO();
        boolean success = dao.addAnnouncement(ann);
        
        // Redirect back to announcements dashboard
        if(success) {
            response.sendRedirect(request.getContextPath() + "/admin/announcement.jsp?status=success");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/announcement.jsp?status=error");
        }
    }
}