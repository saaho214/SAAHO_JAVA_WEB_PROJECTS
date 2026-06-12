<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="model.Attendance" %>
<%@ page import="model.Class" %>
<%@ page import="dao.AttendanceDAO" %>
<%@ page import="dao.ClassDAO" %>

<%
    // =========================================================================
    // SECURITY CONFIGURATION: DEFINE YOUR PASSCODE & HANDLE INPUT VALIDATION
    // =========================================================================
    String ACCESS_PASSCODE = "123456"; // Change this to your preferred access key/OTP code
    String authError = "";

    // Check if the user is attempting to verify their passcode
    String authAction = request.getParameter("authAction");
    if ("verifyCode".equals(authAction)) {
        String enteredCode = request.getParameter("securityOtp");
        if (ACCESS_PASSCODE.equals(enteredCode)) {
            session.setAttribute("attendance_authenticated", true);
        } else {
            authError = "Invalid Access Code. Please check and try again.";
        }
    }

    // Intercept rendering if the session token is absent
    if (session.getAttribute("attendance_authenticated") == null) {
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Security Verification Required</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f1f5f9; display: flex; align-items: center; justify-content: center; height: 100vh; margin: 0; }
        .lock-container { background: #ffffff; padding: 30px; border-radius: 12px; box-shadow: 0 10px 25px -5px rgba(0,0,0,0.1); width: 100%; max-width: 400px; text-align: center; border: 1px solid #e2e8f0; }
        .lock-icon { font-size: 40px; margin-bottom: 15px; }
        h3 { margin: 0 0 10px 0; color: #0f172a; font-weight: 600; }
        p { color: #64748b; font-size: 14px; margin: 0 0 20px 0; line-height: 1.5; }
        input[type="password"] { width: 100%; padding: 12px; border: 1px solid #cbd5e1; border-radius: 6px; font-size: 16px; box-sizing: border-box; text-align: center; letter-spacing: 4px; margin-bottom: 15px; }
        input[type="password"]:focus { outline: 2px solid #4f46e5; border-color: transparent; }
        .btn-verify { background-color: #4f46e5; color: white; width: 100%; padding: 12px; border: none; border-radius: 6px; font-size: 15px; font-weight: 600; cursor: pointer; transition: background 0.2s; }
        .btn-verify:hover { background-color: #4338ca; }
        .error-msg { background-color: #fee2e2; color: #b91c1c; padding: 10px; border-radius: 6px; font-size: 13px; font-weight: bold; margin-bottom: 15px; border: 1px solid #fca5a5; }
        .back-link { display: inline-block; margin-top: 15px; color: #64748b; text-decoration: none; font-size: 13px; }
        .back-link:hover { color: #0f172a; text-decoration: underline; }
    </style>
</head>
<body>
    <div class="lock-container">
        <div class="lock-icon">🔒</div>
        <h3>Verification Required</h3>
        <p>This panel contains administrative records. Please input your 6-digit dynamic tracking access code to unlock the interface.</p>
        
        <% if (!authError.isEmpty()) { %>
            <div class="error-msg"><%= authError %></div>
        <% } %>
        
        <form method="POST" action="manage_attendance.jsp">
            <input type="hidden" name="authAction" value="verifyCode">
            <!-- Retain current query filters across the security redirect barrier -->
            <% if(request.getParameter("classId") != null) { %>
                <input type="hidden" name="classId" value="<%= request.getParameter("classId") %>">
            <% } %>
            <% if(request.getParameter("attendanceDate") != null) { %>
                <input type="hidden" name="attendanceDate" value="<%= request.getParameter("attendanceDate") %>">
            <% } %>
            
            <input type="password" name="securityOtp" placeholder="••••••" maxlength="10" autocomplete="off" autofocus required>
            <button type="submit" class="btn-verify">Authorize & Unlock</button>
        </form>
        <a href="user_dashboard.jsp" class="back-link">← Cancel and Return</a>
    </div>
</body>
</html>
<% 
        return; // Halt compiling remainder script layout if unauthorized
    } 
%>

<%
    // =========================================================================
    // ORIGINAL CORE ATTENDANCE BUSINESS LOGIC (EXECUTED ONLY AFTER VALIDATION)
    // =========================================================================
    AttendanceDAO attendanceDao = new AttendanceDAO();
    ClassDAO classDao = new ClassDAO();

    String action = request.getParameter("action");
    String msg = "";
    if ("save".equals(action)) {
        String selectedClass = request.getParameter("classId");
        String selectedDate = request.getParameter("attendanceDate");
        String[] emails = request.getParameterValues("studentEmails");
        
        if (emails != null && selectedDate != null) {
            boolean success = true;
            for (String email : emails) {
                String status = request.getParameter("status_" + email.replace(".", "_").replace("@", "_"));
                if (status == null) status = "Absent"; 
                
                boolean res = attendanceDao.saveAttendanceByDate(email, selectedDate, status);
                if(!res) success = false;
            }
            if(success) {
                msg = "<div class='alert success'>Attendance updated cleanly for date: " + selectedDate + "!</div>";
            } else {
                msg = "<div class='alert error'>Database synchronization failure occurred during updates.</div>";
            }
        }
    }

    String classIdParam = request.getParameter("classId");
    String dateParam = request.getParameter("attendanceDate");
    
    if (dateParam == null || dateParam.trim().isEmpty()) {
        dateParam = LocalDate.now().toString(); 
    }
    
    int classId = (classIdParam != null && !classIdParam.isEmpty()) ? Integer.parseInt(classIdParam) : 0;

    List<model.Class> classList = classDao.getAllClasses(); 
    List<Attendance> studentList = new ArrayList<>();
    
    if (classId > 0) {
        studentList = attendanceDao.getClassAttendanceByDate(classId, dateParam);
    }
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Day-wise & Class-wise Attendance Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; background-color: #f4f7f6; }
        .container { max-width: 900px; margin: auto; background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        h2 { color: #333; border-bottom: 2px solid #35495e; padding-bottom: 10px; }
        .filter-section { display: flex; gap: 15px; margin-bottom: 20px; background: #e9ecef; padding: 15px; border-radius: 5px; align-items: flex-end; }
        .form-group { display: flex; flex-direction: column; }
        .form-group label { margin-bottom: 5px; font-weight: bold; font-size: 14px; }
        select, input[type="date"], button { padding: 8px 12px; border: 1px solid #ccc; border-radius: 4px; font-size: 14px; }
        button { background-color: #2c3e50; color: white; cursor: pointer; border: none; }
        button:hover { background-color: #34495e; }
        .btn-submit { background-color: #27ae60; padding: 10px 20px; font-size: 16px; margin-top: 15px;}
        .btn-submit:hover { background-color: #219653; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { text-align: left; padding: 12px; border-bottom: 1px solid #ddd; }
        th { background-color: #35495e; color: white; }
        tr:hover { background-color: #f1f1f1; }
        .radio-group label { margin-right: 15px; cursor: pointer; }
        .alert { padding: 12px; margin-bottom: 15px; border-radius: 4px; font-weight: bold; }
        .success { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .badge { padding: 4px 8px; border-radius: 4px; font-size: 12px; font-weight: bold; text-transform: uppercase; }
        .pending { background-color: #ffeeba; color: #856404; }
        .present { background-color: #d4edda; color: #155724; }
        .absent { background-color: #f8d7da; color: #721c24; }
        .back-btn { display: inline-block; text-decoration: none; color: #2c3e50; font-weight: bold; margin-bottom: 15px; }
        .back-btn:hover { color: #34495e; }
    </style>
</head>
<body>

    <a href="user_dashboard.jsp" class="back-btn">← Back To Dashboard</a>
    
<div class="container">
    <h2>Student Attendance Panel</h2>
    
    <%= msg %>

    <!-- Filter Form Config (GET) -->
    <form method="GET" action="manage_attendance.jsp">
        <div class="filter-section">
            <div class="form-group">
                <label for="classId">Select Class:</label>
                <select name="classId" id="classId" required>
                    <option value="">-- Choose Class --</option>
                    <% if (classList != null) { 
                        for(model.Class c : classList) { %>
                        <option value="<%= c.getId() %>" <%= (classId == c.getId()) ? "selected" : "" %>>
                            <%= c.getClassName() %> - <%= c.getSectionName() %>
                        </option>
                    <% } 
                     } %>
                </select>
            </div>
            
            <div class="form-group">
                <label for="attendanceDate">Select Date:</label>
                <input type="date" name="attendanceDate" id="attendanceDate" value="<%= dateParam %>" required>
            </div>
            
            <button type="submit">Load Student List</button>
        </div>
    </form>

    <!-- Student Attendance Entry Form (POST) -->
    <% if (classId > 0) { %>
        <h3>
            Showing Assignment Records | Size: <%= studentList.size() %> Students Registered
        </h3>
        
        <% if(studentList.isEmpty()) { %>
            <p style="color: #e74c3c; background: #fdf2f2; padding: 15px; border-radius: 4px;">
               No students have been assigned to this class inside the 'class_students' mapping table yet.
            </p>
        <% } else { %>
            <form method="POST" action="manage_attendance.jsp?action=save">
                <input type="hidden" name="classId" value="<%= classId %>">
                <input type="hidden" name="attendanceDate" value="<%= dateParam %>">

                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Student Name</th>
                            <th>Email Address</th>
                            <th>Database Status</th>
                            <th>Mark Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        int index = 1;
                        for(Attendance student : studentList) { 
                            String safeId = student.getEmail().replace(".", "_").replace("@", "_");
                        %>
                        <tr>
                            <td><%= index++ %></td>
                            <td><strong><%= student.getName() %></strong></td>
                            <td><%= student.getEmail() %></td>
                            <td>
                                <span class="badge <%= student.getStatus().toLowerCase() %>">
                                    <%= student.getStatus() %>
                                </span>
                            </td>
                            <td class="radio-group">
                                <input type="hidden" name="studentEmails" value="<%= student.getEmail() %>">
                                
                                <label>
                                    <input type="radio" name="status_<%= safeId %>" value="Present" 
                                        <%= "Present".equalsIgnoreCase(student.getStatus()) ? "checked" : "" %>> Present
                                </label>
                                <label>
                                    <input type="radio" name="status_<%= safeId %>" value="Absent" 
                                        <%= "Absent".equalsIgnoreCase(student.getStatus()) ? "checked" : "" %>> Absent
                                </label>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                
                <button type="submit" class="btn-submit">Submit Daily Attendance</button>
            </form>
        <% } %>
    <% } else { %>
        <p style="color: #7f8c8d; text-align: center; margin-top: 40px;">Please pick a Class and Target Tracking Date from the options panel.</p>
    <% } %>
</div>

</body>
</html>