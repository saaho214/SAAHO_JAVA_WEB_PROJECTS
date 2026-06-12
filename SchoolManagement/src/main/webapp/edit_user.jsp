<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.userdao, model.User"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit User | School System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f3f4f6;
            margin: 0;
            padding: 40px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            box-sizing: border-box;
        }

        .edit-card {
            background: white;
            width: 100%;
            max-width: 600px;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05);
        }

        h2 {
            margin-top: 0;
            color: #111827;
            border-bottom: 2px dashed #f3f4f6;
            padding-bottom: 15px;
            margin-bottom: 25px;
            font-size: 1.5rem;
        }

        /* Balanced Two-Column Split Layout Grid */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px 20px;
        }

        .full-width {
            grid-column: span 2;
        }

        @media (max-width: 550px) {
            .form-grid { grid-template-columns: 1fr; }
            .full-width { grid-column: span 1; }
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        label {
            font-size: 0.85rem;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
        }

        input, select, textarea {
            width: 100%;
            padding: 11px 14px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            box-sizing: border-box;
            background-color: #fff;
            font-size: 0.95rem;
            font-family: inherit;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #4f46e5;
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
        }

        input[readonly] {
            background-color: #f9fafb;
            color: #6b7280;
            cursor: not-allowed;
        }

        .btn-container {
            display: flex;
            gap: 12px;
            margin-top: 30px;
        }

        .btn-submit {
            flex: 2;
            padding: 13px;
            background: #4f46e5;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            font-size: 0.95rem;
            transition: background 0.2s;
        }

        .btn-cancel {
            flex: 1;
            padding: 13px;
            background: #fff;
            color: #374151;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            text-align: center;
            text-decoration: none;
            font-size: 0.95rem;
        }

        .btn-submit:hover { background: #4338ca; }
        .btn-cancel:hover { background: #f9fafb; }
    </style>
</head>
<body>

<%
    if (session.getAttribute("role") == null || !session.getAttribute("role").equals("admin")) {
        response.sendRedirect("login.jsp");
        return;
    }

    String email = request.getParameter("email");
    userdao dao = new userdao();
    User existingUser = dao.getUserByEmail(email);
    if(existingUser == null) { 
        response.sendRedirect("admin_dashboard.jsp"); 
        return; 
    }
%>

<div class="edit-card">
    <h2>Edit User Details</h2>
    <form action="UpdateUserServlet" method="post">
        <div class="form-grid">
            
            <div class="form-group full-width">
                <label>Email Address (Primary Key Lookup)</label>
                <input type="text" name="email" value="<%=existingUser.getEmail()%>" readonly>
            </div>

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" value="<%=existingUser.getName()%>" required>
            </div>

            <div class="form-group">
                <label>Update Password</label>
                <input type="password" name="pass" value="<%=existingUser.getPassword()%>" required>
            </div>

            <div class="form-group">
                <label>Access Role</label>
                <select name="role">
                    <option value="user" <%=existingUser.getRole().equals("user") ? "selected" : ""%>>User (Staff)</option>
                    <option value="admin" <%=existingUser.getRole().equals("admin") ? "selected" : ""%>>Administrator</option>
                </select>
            </div>

            <div class="form-group">
                <label>Phone Number</label>
                <input type="tel" name="phone" value="<%=existingUser.getPhone() != 0 ? existingUser.getPhone() : ""%>" required>
            </div>

            <div class="form-group">
                <label>Date of Birth</label>
                <input type="date" name="dob" value="<%=existingUser.getDob() != null ? existingUser.getDob() : ""%>" required>
            </div>

            <div class="form-group full-width">
                <label>Residential Address</label>
                <textarea name="address" rows="2" required><%=existingUser.getAddress() != null ? existingUser.getAddress() : ""%></textarea>
            </div>
            
        </div>

        <div class="btn-container">
            <button type="submit" class="btn-submit">Save Changes</button>
            <a href="admin/admin_dashboard.jsp" class="btn-cancel">Cancel</a>
        </div>
    </form>
</div>

</body>
</html>