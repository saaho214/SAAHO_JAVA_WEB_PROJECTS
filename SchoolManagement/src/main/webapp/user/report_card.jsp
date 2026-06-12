<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.GradeDAO, dao.userdao, model.Grade, model.User, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Academic Transcript | Student View</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root { --primary: #4f46e5; --bg: #f1f5f9; --text: #1e293b; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); color: var(--text); margin: 0; padding: 40px 20px; }
        
        .transcript-card { 
            max-width: 900px; 
            margin: 0 auto; 
            background: white; 
            border-radius: 16px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.08); 
            overflow: hidden; 
        }

        /* Header Section */
        .header-profile { 
            display: flex; 
            align-items: center; 
            padding: 40px; 
            background: #ffffff; 
            border-bottom: 2px dashed #e2e8f0; 
            gap: 30px; 
        }

        /* Stylized Avatar Badge replacing the old raw image layout */
        .avatar-badge {
            width: 100px;
            height: 100px;
            border-radius: 14px;
            background: linear-gradient(135deg, #6366f1, #4f46e5);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.2rem;
            font-weight: 600;
            box-shadow: 0 10px 20px rgba(79, 70, 229, 0.15);
            flex-shrink: 0;
        }

        .details {
            flex-grow: 1;
        }
        
        .details h1 { margin: 0 0 10px 0; font-size: 2rem; color: var(--primary); }
        
        .grid-info { 
            display: grid; 
            grid-template-columns: 1fr 1fr; 
            gap: 12px 25px; 
            font-size: 0.95rem; 
        }

        .grid-info div { color: #64748b; }
        .grid-info strong { color: #334155; margin-right: 5px; }

        /* Grades Table */
        .table-container { padding: 40px; }
        .table-container h3 { margin-bottom: 20px; font-size: 1.25rem; border-left: 4px solid var(--primary); padding-left: 15px; }
        
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 15px; background: #f8fafc; color: #64748b; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 0.05em; }
        td { padding: 18px 15px; border-bottom: 1px solid #f1f5f9; font-size: 0.95rem; }

        .status { padding: 6px 12px; border-radius: 6px; font-size: 0.75rem; font-weight: 600; text-transform: uppercase; }
        .pass { background: #dcfce7; color: #166534; }
        .fail { background: #fee2e2; color: #991b1b; }

        .footer-actions { padding: 0 40px 40px; display: flex; justify-content: space-between; align-items: center; }
        .btn-print { background: #fff; border: 1px solid #e2e8f0; padding: 10px 20px; border-radius: 8px; cursor: pointer; font-weight: 600; }
        .btn-print:hover { background: #f8fafc; }
        
        @media print { .footer-actions, .btn-print { display: none; } body { padding: 0; } .transcript-card { box-shadow: none; border: 1px solid #eee; } }
    </style>
</head>
<body>

<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("../login.jsp");
        return;
    }

    userdao uDao = new userdao();
    User student = uDao.getUserByEmail(email);

    GradeDAO gDao = new GradeDAO();
    List<Grade> grades = gDao.getGradesByStudent(email);

    if (student == null) {
        out.println("<div class='transcript-card' style='padding:40px;'>Error: Student profile not found.</div>");
        return;
    }

    // Get the first initial of the student's name safely for the icon badge
    String initial = (student.getName() != null && !student.getName().isEmpty()) ? student.getName().substring(0, 1).toUpperCase() : "S";
%>

<div class="transcript-card">
    <div class="header-profile">
        <div class="avatar-badge">
            <%= initial %>
        </div>
        
        <div class="details">
            <h1><%= student.getName() %></h1>
            <div class="grid-info">
                <div><strong>Email:</strong> <%= student.getEmail() %></div>
                <div><strong>Phone:</strong> <%= (student.getPhone() != null && student.getPhone() != 0) ? student.getPhone() : "Not Provided" %></div>
                <div><strong>DOB:</strong> <%= (student.getDob() != null && !student.getDob().isEmpty()) ? student.getDob() : "Not Provided" %></div>
                <div><strong>Address:</strong> <%= (student.getAddress() != null && !student.getAddress().isEmpty()) ? student.getAddress() : "Not Provided" %></div>
            </div>
        </div>
    </div>

    <div class="table-container">
        <h3>Academic Performance Summary</h3>
        <table>
            <thead>
                <tr>
                    <th>Subject Name</th>
                    <th>Semester</th>
                    <th>Marks Obtained</th>
                    <th>Result Status</th>
                </tr>
            </thead>
            <tbody>
                <% if (grades != null && !grades.isEmpty()) { 
                    for(Grade g : grades) { %>
                    <tr>
                        <td style="font-weight: 600; color: #1e293b;"><%= g.getSubjectName() %></td>
                        <td><%= g.getSemester() %></td>
                        <td><%= g.getMarks() %> / 100</td>
                        <td>
                            <span class="status <%= g.getMarks() >= 40 ? "pass" : "fail" %>">
                                <%= g.getMarks() >= 40 ? "PASSED" : "FAILED" %>
                            </span>
                        </td>
                    </tr>
                <% } } else { %>
                    <tr>
                        <td colspan="4" style="text-align: center; color: #94a3b8; padding: 40px;">No grades have been recorded yet.</td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <div class="footer-actions">
        <a href="user_dashboard.jsp" style="text-decoration: none; color: var(--primary); font-weight: 600;">&larr; Back to Dashboard</a>
        <button class="btn-print" onclick="window.print()">Print Transcript</button>
    </div>
</div>

</body>
</html>