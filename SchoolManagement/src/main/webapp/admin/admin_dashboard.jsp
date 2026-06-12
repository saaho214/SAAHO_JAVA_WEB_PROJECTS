<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.userdao, dao.AnnouncementDAO, dao.DashboardReportDAO, model.User, model.Announcement, java.util.List, java.util.Map" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | School Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <!-- External Typography & Icons -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght=300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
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
            --warning: #f59e0b;
            --info: #0ea5e9;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-main);
            margin: 0;
            padding-top: 80px; /* Space for fixed navbar */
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

        /* --- Summary Grid --- */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid var(--border);
            display: flex;
            flex-direction: column;
            box-shadow: 0 1px 3px rgba(0,0,0,0.02);
        }

        .stat-card span { font-size: 0.85rem; color: var(--text-muted); font-weight: 600; }
        .stat-card h3 { margin: 10px 0 0; font-size: 1.8rem; }
        
        .text-indigo { color: var(--primary); }
        .text-success { color: var(--success); }
        .text-warning { color: var(--warning); }
        .text-info { color: var(--info); }

        /* --- Analysis Layout Configuration --- */
        .analysis-row {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }

        @media (max-width: 992px) {
            .analysis-row { grid-template-columns: 1fr; }
        }

        /* --- Progress Bar Indicators --- */
        .metric-container {
            margin-bottom: 15px;
        }
        .metric-header {
            display: flex;
            justify-content: space-between;
            font-size: 0.85rem;
            margin-bottom: 6px;
            font-weight: 500;
        }
        .progress-track {
            background: #e2e8f0;
            height: 8px;
            border-radius: 10px;
            overflow: hidden;
        }
        .progress-fill {
            height: 100%;
            border-radius: 10px;
            transition: width 0.3s linear;
        }

        /* --- Circular Metric Ring --- */
        .status-donut-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px 0;
            text-align: center;
        }
        .large-metric {
            font-size: 3.5rem;
            font-weight: 700;
            margin: 5px 0;
        }

        /* --- Alert Bars --- */
        .alert {
            padding: 12px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 0.9rem;
            font-weight: 500;
        }
        .alert-success { background-color: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; }
        .alert-failed { background-color: #fee2e2; color: #b91c1c; border: 1px solid #fecaca; }

        /* --- Standard Dashboard Elements --- */
        .container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        
        .card { background: var(--card-bg); border-radius: 12px; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05); overflow: hidden; border: 1px solid var(--border); margin-bottom: 30px; }
        .card-header { padding: 20px 25px; border-bottom: 1px solid var(--border); background: #fff; display: flex; justify-content: space-between; align-items: center;}
        .card-header h2 { margin: 0; font-size: 1.1rem; }

        .table-responsive { width: 100%; overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; min-width: 900px; }
        th { background: #f8fafc; padding: 15px 25px; font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase; text-align: left; }
        td { padding: 15px 25px; border-bottom: 1px solid var(--border); font-size: 0.9rem; vertical-align: middle; }

        .badge { padding: 4px 10px; border-radius: 10px; font-size: 0.75rem; font-weight: 600; }
        .badge-red { font-family: monospace; color: #64748b; font-size: 0.85rem; letter-spacing: 0.5px; }
        .badge-admin { background: #dcfce7; color: #166534; }
        .badge-user { background: #e0e7ff; color: #3730a3; }
        
        /* --- Early Warning System Helpers --- */
        .badge-warning-light { background: #fef3c7; color: #92400e; }
        .badge-danger-light { background: #fee2e2; color: #991b1b; }
        .text-muted-sm { font-size: 0.8rem; color: var(--text-muted); }
        
        .btn { text-decoration: none; padding: 6px 12px; border-radius: 6px; font-size: 0.8rem; transition: 0.2s; display: inline-block; border: none; cursor: pointer;}
        .btn-edit { background: var(--primary); color: white; }
        .btn-delete { border: 1px solid var(--danger); color: var(--danger); background: transparent; }

        /* Mobile Menu Toggle (Hidden by default) */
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
        
            .logout-btn {
        display: flex;
        align-items: center;
        gap: 8px;
        background: var(--btn-logout-bg);
        color: #ef4444;
        text-decoration: none;
        padding: 8px 16px;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 600;
        transition: var(--transition);
    }

    .logout-btn:hover {
        background: #ef4444;
        color: #ffffff;
    }
    </style>
</head>
<body>

<%
    // Guard Clause Authorization Block
    if (session.getAttribute("email") == null || !session.getAttribute("role").equals("admin")){
        response.sendRedirect("login.jsp");
        return; 
    }

    // Initialize DAOs
    userdao uDao = new userdao();
    AnnouncementDAO annDao = new AnnouncementDAO();
    DashboardReportDAO reportDao = new DashboardReportDAO();
    
    // Fetch base lists
    List<User> userList = uDao.getAllUser();
    List<Announcement> annList = annDao.getAllAnnouncements();
    
    // Fetch Analytical Aggregations
    Map<String, Integer> metricsCounts = reportDao.getSummaryCounts();
    List<Map<String, Object>> performanceReport = reportDao.getSubjectPerformanceReport();
    Map<String, Object> attendanceData = reportDao.getGlobalAttendanceMetrics();
    
    double globalAttendanceRate = (attendanceData.get("rate") != null) ? (Double) attendanceData.get("rate") : 0.0;

    // Fetch Secondary Risk Metrics and Group Leaderboards
    List<Map<String, Object>> atRiskStudents = reportDao.getAtRiskStudents();
    List<Map<String, Object>> classLeaderboard = reportDao.getClassPerformanceLeaderboard();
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
        <a href="../logout.jsp" class="logout-btn" onclick="return confirm('Logout?')">
                <i class="fa-solid fa-right-from-bracket"></i> Sign out
        </a>
    </div>
</nav>

<div class="container">
    
    <% if("success".equals(request.getParameter("update"))) { %>
        <div class="alert alert-success">✓ User profile data successfully synchronized.</div>
    <% } else if("failed".equals(request.getParameter("update"))) { %>
        <div class="alert alert-failed">⚠ Profile update failed. Check error stack details.</div>
    <% } %>

    <div style="margin-bottom: 25px;">
        <h1 style="margin: 0; font-size: 1.5rem;">Dashboard Overview</h1>
        <p style="color: var(--text-muted); margin: 5px 0;">Welcome back, <%= session.getAttribute("email") %></p>
    </div>

    <div class="stats-grid">
        <div class="stat-card">
            <span>TOTAL ACCOUNTS</span>
            <h3 class="text-indigo"><%= userList.size() %></h3>
        </div>
        <div class="stat-card">
            <span>REGISTERED STUDENTS</span>
            <h3 class="text-success"><%= metricsCounts.get("students") %></h3>
        </div>
        <div class="stat-card">
            <span>TOTAL CLASSES</span>
            <h3 class="text-warning"><%= metricsCounts.get("classes") %></h3>
        </div>
        <div class="stat-card">
            <span>SCHEDULED LECTURES</span>
            <h3 class="text-info"><%= metricsCounts.get("timetable") %></h3>
        </div>
    </div>

    <div class="analysis-row">
        
        <div class="card" style="margin-bottom: 0;">
            <div class="card-header">
                <h2>Academic Subject Performance Report</h2>
                <span style="font-size: 0.8rem; color: var(--text-muted);">Real-time historical score averages</span>
            </div>
            <div style="padding: 25px;">
                <% if (performanceReport.isEmpty()) { %>
                    <p style="color: var(--text-muted); font-size: 0.9rem; text-align: center; padding: 20px 0;">No grade records have been processed inside the database yet.</p>
                <% } else { 
                    for (Map<String, Object> subjectRow : performanceReport) {
                        // Null protection safety checks
                        double average = (subjectRow.get("avg") != null) ? (Double) subjectRow.get("avg") : 0.0;
                        int count = (subjectRow.get("count") != null) ? (Integer) subjectRow.get("count") : 0;
                        
                        String barColor = "var(--success)";
                        if (average < 50.0) barColor = "var(--danger)";
                        else if (average < 75.0) barColor = "var(--warning)";
                %>
                    <div class="metric-container">
                        <div class="metric-header">
                            <span style="font-weight: 600;"><%= subjectRow.get("subject") != null ? subjectRow.get("subject").toString().toUpperCase() : "UNKNOWN" %></span>
                            <span style="color: var(--text-muted); font-size: 0.8rem;"><%= average %>% Average (<%= count %> updates)</span>
                        </div>
                        <div class="progress-track">
                            <div class="progress-fill" style="width: <%= average %>%; background: <%= barColor %>;"></div>
                        </div>
                    </div>
                <% } } %>
            </div>
        </div>

        <div class="card" style="margin-bottom: 0;">
            <div class="card-header">
                <h2>Attendance Status</h2>
            </div>
            <div style="padding: 25px; height: calc(100% - 75px); box-sizing: border-box; display: flex; justify-content: center; align-items: center;">
                <div class="status-donut-container">
                    <span style="font-size: 0.8rem; font-weight: 600; color: var(--text-muted); letter-spacing: 0.5px;">GLOBAL ATTENDANCE RATE</span>
                    <div class="large-metric" style="color: <%= globalAttendanceRate >= 85.0 ? "var(--success)" : (globalAttendanceRate >= 65.0 ? "var(--warning)" : "var(--danger)") %>;">
                        <%= globalAttendanceRate %>%
                    </div>
                    <p style="font-size: 0.85rem; color: var(--text-muted); margin: 0 0 15px 0;">Total logs tracked: <%= attendanceData.get("total") != null ? attendanceData.get("total") : 0 %></p>
                    <div class="progress-track" style="width: 160px;">
                        <div class="progress-fill" style="width: <%= globalAttendanceRate %>%; background: var(--primary);"></div>
                    </div>
                </div>
            </div>
        </div>

    </div>

    <div class="analysis-row">
        
        <div class="card" style="margin-bottom: 0;">
            <div class="card-header" style="border-left: 4px solid var(--danger);">
                <h2>🚨 Early Warning Tracker</h2>
                <span style="font-size: 0.8rem; color: var(--danger); font-weight: 600;">Action Required</span>
            </div>
            <div class="table-responsive">
                <table style="min-width: 100%;">
                    <thead>
                        <tr>
                            <th>Student</th>
                            <th>Grade Avg</th>
                            <th>Attendance</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (atRiskStudents.isEmpty()) { %>
                            <tr>
                                <td colspan="3" style="text-align: center; color: var(--success); padding: 30px; font-size: 0.9rem;">
                                    ✓ All student metrics currently within safe operational parameters.
                                </td>
                            </tr>
                        <% } else { 
                            for (Map<String, Object> student : atRiskStudents) { 
                                // Null protection safety checks
                                double grade = (student.get("avg_grade") != null) ? (Double) student.get("avg_grade") : 0.0;
                                double att = (student.get("att_rate") != null) ? (Double) student.get("att_rate") : 0.0;
                        %>
                            <tr>
                                <td>
                                    <div style="font-weight:600;"><%= student.get("name") != null ? student.get("name") : "Anonymous" %></div>
                                    <div class="text-muted-sm"><%= student.get("email") != null ? student.get("email") : "N/A" %></div>
                                </td>
                                <td>
                                    <span class="badge <%= grade < 50.0 ? "badge-danger-light" : "badge-warning-light" %>">
                                        <%= grade %>%
                                    </span>
                                </td>
                                <td>
                                    <span class="badge <%= att < 75.0 ? "badge-danger-light" : "badge-warning-light" %>">
                                        <%= att %>%
                                    </span>
                                </td>
                            </tr>
                        <% } } %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="card" style="margin-bottom: 0;">
            <div class="card-header">
                <h2>🏆 Class Performance Standings</h2>
            </div>
            <div style="padding: 20px;">
                <% if (classLeaderboard.isEmpty()) { %>
                    <p style="color: var(--text-muted); font-size: 0.9rem; text-align: center; padding: 15px 0;">No active classes found mapped to student grades.</p>
                <% } else { 
                    int rank = 1;
                    for (Map<String, Object> cls : classLeaderboard) { 
                        // FIXED: Added non-null validation check to stop unboxing exceptions safely
                        double avg = (cls.get("class_avg") != null) ? (Double) cls.get("class_avg") : 0.0;
                %>
                    <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 1px dashed var(--border);">
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <span style="font-weight: 700; color: var(--text-muted); width: 20px;"><%= rank++ %>.</span>
                            <div>
                                <div style="font-weight: 600; font-size: 0.9rem;"><%= cls.get("className") != null ? cls.get("className") : "Unknown Class" %></div>
                                <div class="text-muted-sm">Teacher: <%= cls.get("teacher") != null ? cls.get("teacher") : "Assigned Faculty Missing" %></div>
                            </div>
                        </div>
                        <div style="text-align: right;">
                            <span style="font-weight: 700; color: var(--primary); font-size: 0.95rem;"><%= avg %>%</span>
                            <div class="text-muted-sm">Class GPA</div>
                        </div>
                    </div>
                <% } } %>
            </div>
        </div>

    </div>

    <div class="card">
        <div class="card-header">
            <h2>User Management</h2>
            <span style="font-size: 0.8rem; color: var(--text-muted);">Showing all registered accounts with full data logs</span>
        </div>
        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email Contact</th>
                        <th>Password</th>
                        <th>Role</th>
                        <th>Phone</th>
                        <th>DOB</th>
                        <th>Address</th>
                        <th style="text-align: center;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (User u : userList) { %>
                    <tr>
                        <td style="font-weight: 600; white-space: nowrap;"><%= u.getName() %></td>
                        <td><%= u.getEmail() %></td>
                        <td class="badge-red">••••••••</td>
                        <td>
                            <span class="badge <%= u.getRole().equalsIgnoreCase("admin") ? "badge-admin" : "badge-user" %>">
                                <%= u.getRole().toUpperCase() %>
                            </span>
                        </td>
                        <td style="white-space: nowrap;"><%= (u.getPhone() != 0) ? u.getPhone() : "<span style='color:#cbd5e1;'>—</span>" %></td>
                        <td style="white-space: nowrap;"><%= (u.getDob() != null && !u.getDob().isEmpty()) ? u.getDob() : "<span style='color:#cbd5e1;'>—</span>" %></td>
                        <td style="max-width: 200px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;" title="<%= u.getAddress() != null ? u.getAddress() : "" %>">
                            <%= (u.getAddress() != null && !u.getAddress().isEmpty()) ? u.getAddress() : "<span style='color:#cbd5e1;'>—</span>" %>
                        </td>
                        <td style="text-align: center; white-space: nowrap;">
                            <a href="../edit_user.jsp?email=<%=u.getEmail()%>" class="btn btn-edit">Edit</a>
                            <a href="${pageContext.request.contextPath}/DeleteUserServlet?email=<%=u.getEmail()%>" 
                               class="btn btn-delete" 
                               onclick="return confirm('Delete user?')">Delete</a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>