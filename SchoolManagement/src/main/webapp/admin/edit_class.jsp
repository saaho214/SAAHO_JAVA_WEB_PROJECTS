<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    
<%@ page import="dao.ClassDAO" %>
<%@ page import="model.Class" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Class | Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root{
            --primary:#4f46e5;
            --bg:#f8fafc;
            --border:#e2e8f0;
            --text:#0f172a;
        }
        body{
            font-family:'Inter',sans-serif;
            background:var(--bg);
            margin:0;
            padding:30px;
            color:var(--text);
        }
        .container{ max-width:600px; margin:auto; }
        .card{
            background:white; border-radius:16px; padding:25px;
            border:1px solid var(--border); box-shadow:0 4px 10px rgba(0,0,0,0.05);
        }
        .section-title{ margin-top:0; margin-bottom:20px; font-size:22px; }
        label{ display:block; margin-bottom:6px; font-size:14px; font-weight:600; color:#475569; margin-top:12px; }
        input{ width:100%; padding:12px; border:1px solid var(--border); border-radius:8px; box-sizing:border-box; }
        .btn-group { margin-top: 20px; display: flex; gap: 10px; }
        button{ background:var(--primary); color:white; border:none; padding:12px 18px; border-radius:8px; cursor:pointer; font-weight:600; }
        button:hover{ background:#4338ca; }
        .cancel-btn { background:#64748b; text-decoration:none; color:white; padding:12px 18px; border-radius:8px; font-size:14px; font-weight:600; text-align:center; }
        .cancel-btn:hover { background:#475569; }
    </style>
</head>
<body>

<div class="container">
    <%
        int id = Integer.parseInt(request.getParameter("id"));
        ClassDAO dao = new ClassDAO();
        
        // Find the specific class to modify
        model.Class selectedClass = null;
        List<model.Class> classes = dao.getAllClasses();
        for(model.Class c : classes) {
            if(c.getId() == id) {
                selectedClass = c;
                break;
            }
        }

        if(selectedClass != null) {
    %>
    <div class="card">
        <h2 class="section-title">Modify Class Details</h2>
        <form action="../UpdateClassServlet" method="post">
            <!-- Hidden input field to pass the primary key id -->
            <input type="hidden" name="id" value="<%= selectedClass.getId() %>">

            <label>Class Name</label>
            <input type="text" name="class_name" value="<%= selectedClass.getClassName() %>" required>

            <label>Section Name</label>
            <input type="text" name="section_name" value="<%= selectedClass.getSectionName() %>" required>

            <label>Academic Year</label>
            <input type="text" name="academic_year" value="<%= selectedClass.getAcademicYear() %>" required>

            <label>Class Teacher</label>
            <input type="text" name="class_teacher" value="<%= selectedClass.getClassTeacher() %>" required>

            <div class="btn-group">
                <button type="submit">Save Updates</button>
                <a href="manage_classes.jsp" class="cancel-btn">Cancel</a>
            </div>
        </form>
    </div>
    <% } else { %>
        <div class="card">
            <p style="color:#ef4444; font-weight:600;">Error: Target class entry record was not found.</p>
            <a href="manage_classes.jsp" class="cancel-btn">Return Back</a>
        </div>
    <% } %>
</div>

</body>
</html>