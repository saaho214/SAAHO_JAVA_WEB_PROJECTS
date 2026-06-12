<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.AnnouncementDAO, model.Announcement, java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Announcements | School Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --bg-color: #f1f5f9;
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --danger: #ef4444;
            --success: #10b981;
            --border: #e2e8f0;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-main);
            margin: 0;
            padding-top: 80px;
        }

        /* --- Navbar Styles --- */
        .navbar {
            background: #ffffff;
            height: 70px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 5%;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            z-index: 1000;
        }

        .logo {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--primary);
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .nav-links {
            display: flex;
            gap: 25px;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: var(--text-main);
            font-size: 0.95rem;
            font-weight: 500;
            transition: color 0.2s;
        }

        .nav-links a:hover { color: var(--primary); }

        .nav-logout {
            background: #fee2e2;
            color: #b91c1c !important;
            padding: 8px 16px;
            border-radius: 6px;
        }

        .container { max-width: 1200px; margin: 0 auto; padding: 20px; display: grid; grid-template-columns: 1fr 2fr; gap: 30px;}
        
        @media (max-width: 900px) {
            .container { grid-template-columns: 1fr; }
        }

        /* --- Dashboard Forms & Cards --- */
        .card { background: var(--card-bg); border-radius: 12px; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1); overflow: hidden; border: 1px solid var(--border); height: fit-content;}
        .card-header { padding: 20px 25px; border-bottom: 1px solid var(--border); background: #fff; display: flex; justify-content: space-between; align-items: center;}
        .card-header h2 { margin: 0; font-size: 1.1rem; }

        .form-group { padding: 15px 25px; display: flex; flex-direction: column; gap: 5px; }
        .form-group label { font-size: 0.85rem; font-weight: 600; color: var(--text-muted); }
        .form-control { padding: 10px; border: 1px solid var(--border); border-radius: 6px; font-family: inherit; font-size: 0.9rem;}
        .form-control:focus { outline: 2px solid var(--primary); }
        
        .table-responsive { width: 100%; overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; min-width: 600px; }
        th { background: #f8fafc; padding: 15px 25px; font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase; text-align: left; }
        td { padding: 15px 25px; border-bottom: 1px solid var(--border); font-size: 0.9rem; vertical-align: top;}

        .badge-class { background: #fef3c7; color: #92400e; padding: 4px 10px; border-radius: 20px; font-size: 0.75rem; font-weight: 600;}
        
        .btn { text-decoration: none; padding: 10px 20px; border-radius: 6px; font-size: 0.9rem; transition: 0.2s; display: inline-block; border: none; cursor: pointer; }
        .btn-submit { background: var(--primary); color: white; margin: 10px 25px 25px; font-weight: 600;}
        .btn-submit:hover { background: var(--primary-hover); }
        .btn-delete { border: 1px solid var(--danger); color: var(--danger); background: transparent; padding: 5px 10px; font-size: 0.8rem; border-radius: 4px;}

        #menu-toggle { display: none; }
        .menu-icon { display: none; font-size: 1.5rem; cursor: pointer; }

        @media (max-width: 768px) {
            .menu-icon { display: block; }
            .nav-links {
                display: none;
                flex-direction: column;
                position: absolute;
                top: 70px;
                left: 0;
                width: 100%;
                background: white;
                padding: 20px;
                box-shadow: 0 10px 10px rgba(0,0,0,0.05);
            }
            #menu-toggle:checked ~ .nav-links { display: flex; }
        }
    </style>
</head>
<body>

<%
    if (session.getAttribute("email") == null || !session.getAttribute("role").equals("admin")){
        response.sendRedirect("login.jsp");
        return; 
    }

    AnnouncementDAO annDao = new AnnouncementDAO();
    List<Announcement> annList = annDao.getAllAnnouncements();
%>

<nav class="navbar">
    <a href="#" class="logo">🏫 SchoolAdmin</a>
    <input type="checkbox" id="menu-toggle">
    <label for="menu-toggle" class="menu-icon">☰</label>
    <div class="nav-links">
        <a href="admin_dashboard.jsp">Dashboard</a>
        <a href="announcement.jsp">Announcements</a>
        <a href="classes.jsp">Classes</a>
        <a href="add_grades.jsp">Reports</a>
        <a href="../logout.jsp" class="nav-logout" onclick="return confirm('Logout?')">Sign Out</a>
    </div>
</nav>

<div class="container">
    <div class="card">
        <div class="card-header">
            <h2>Create New Announcement</h2>
        </div>
        <form action="${pageContext.request.contextPath}/AddAnnouncementServlet" method="POST">
            <div class="form-group">
                <label for="title">Title</label>
                <input type="text" id="title" name="title" class="form-control" required placeholder="Exam Schedule, Holiday Notice...">
            </div>
            <div class="form-group">
                <label for="class_name">Target Class</label>
                <input type="text" id="class_name" name="class_name" class="form-control" required placeholder="e.g., Class 10-A, All Classes">
            </div>
            <div class="form-group">
                <label for="message">Message Body</label>
                <textarea id="message" name="message" rows="5" class="form-control" required placeholder="Type the announcement specifications here..."></textarea>
            </div>
            <button type="submit" class="btn btn-submit">Publish Announcement</button>
        </form>
    </div>

    <div class="card">
        <div class="card-header">
            <h2>Active Bulletins</h2>
            <span style="font-size: 0.8rem; color: var(--text-muted);">Showing logs matching requested specifications</span>
        </div>
        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th style="width: 8%">ID</th>
                        <th style="width: 25%">Announcement</th>
                        <th style="width: 45%">Message Details</th>
                        <th style="width: 12%">Target</th>
                        <th style="width: 10%; text-align: center;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if(annList == null || annList.isEmpty()) { %>
                    <tr>
                        <td colspan="5" style="text-align: center; color: var(--text-muted); padding: 30px;">No active announcements posted yet.</td>
                    </tr>
                    <% } else { 
                        for (Announcement a : annList) { %>
                    <tr>
                        <td>#<%= a.getId() %></td>
                        <td>
                            <div style="font-weight: 600;"><%= a.getTitle() %></div>
                            <small style="color: var(--text-muted); font-size: 0.75rem;"><%= a.getCreated_at() %></small>
                        </td>
                        <td style="color: #334155; line-height: 1.4;"><%= a.getMessage() %></td>
                        <td><span class="badge-class"><%= a.getClass_name() %></span></td>
                        <td style="text-align: center;">
                            <a href="${pageContext.request.contextPath}/DeleteAnnouncementServlet?id=<%= a.getId() %>" 
                               class="btn btn-delete" 
                               onclick="return confirm('Remove this announcement permanently?')">Delete</a>
                        </td>
                    </tr>
                    <%   } 
                       } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>