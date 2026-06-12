<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.userdao, model.User, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Comprehensive Student Record | Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root { --primary: #4f46e5; --bg: #f8fafc; --border: #e2e8f0; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); padding: 40px 20px; }
        .form-card { 
            background: white; padding: 40px; border-radius: 16px; 
            max-width: 600px; margin: 0 auto; border: 1px solid var(--border);
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1);
        }
        h2 { margin: 0 0 10px 0; font-size: 1.5rem; color: #1e293b; }
        .section-title { 
            font-size: 0.9rem; font-weight: 600; text-transform: uppercase; 
            color: var(--primary); margin: 25px 0 15px 0; border-bottom: 1px solid var(--border); padding-bottom: 5px;
        }
        label { display: block; font-size: 0.85rem; margin-bottom: 6px; font-weight: 500; color: #475569; }
        input, select, textarea { 
            width: 100%; padding: 12px; margin-bottom: 15px; 
            border: 1px solid var(--border); border-radius: 8px; box-sizing: border-box;
        }
        .grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        button { 
            background: var(--primary); color: white; padding: 14px; border: none; 
            width: 100%; border-radius: 8px; font-weight: 600; cursor: pointer; margin-top: 20px;
        }
        .alert { padding: 12px; border-radius: 8px; margin-bottom: 20px; text-align: center; font-size: 0.9rem; }
        .success { background: #dcfce7; color: #166534; }
    </style>
</head>
<body>

<div class="form-card">
    <h2>Student Record Entry</h2>
    <p style="color: #64748b; font-size: 0.9rem;">Update profile details and assign grades in one step.</p>

    <% if("success".equals(request.getParameter("msg"))) { %>
        <div class="alert success">✔ Student record and grades updated successfully!</div>
    <% } %>

    <form action="../AddGradeServlet" method="post">
        <div class="section-title">Step 1: Identity</div>
        <label>Select Student</label>
        <select name="email" required>
            <option value="" disabled selected>Select from registered users...</option>
            <% 
               userdao udao = new userdao();
               List<User> users = udao.getAllUser();
               for(User u : users) { 
                   if(u.getRole().equalsIgnoreCase("user")) { %>
                   <option value="<%= u.getEmail() %>"><%= u.getName() %> (<%= u.getEmail() %>)</option>
            <% } } %>
        </select>

        <div class="section-title">Step 2: Professional Details</div>
        <div class="grid">
            <div>
                <label>Phone Number</label>
                <input type="number" name="phone" placeholder="9876543210" required>
            </div>
            <div>
                <label>Date of Birth</label>
                <input type="date" name="dob" required>
            </div>
        </div>
        <label>Residential Address</label>
        <textarea name="address" rows="2" placeholder="Street, City, Zip Code" required></textarea>

        <div class="section-title">Step 3: Academic Performance</div>
        <label>Subject</label>
        <input type="text" name="subject" placeholder="e.g. Data Structures" required>
        
        <div class="grid">
            <div>
                <label>Marks (0-100)</label>
                <input type="number" name="marks" min="0" max="100" required>
            </div>
            <div>
                <label>Semester</label>
                <input type="text" name="semester" placeholder="e.g. 2026-Spring" required>
            </div>
        </div>

        <button type="submit">Save Full Record</button>
    </form>
    <a href="admin_dashboard.jsp" style="display:block; text-align:center; margin-top:15px; color:#64748b; text-decoration:none; font-size:0.85rem;">← Back to Dashboard</a>
</div>

</body>
</html>