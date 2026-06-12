<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Calendar, java.util.GregorianCalendar, java.text.SimpleDateFormat" %>
<%@ page import="dao.AnnouncementDAO, model.Announcement, java.util.List" %>
<%
    // 1. Session Authentication Check
    String email = (String) session.getAttribute("email");
    String userRole = (String) session.getAttribute("role");
    if (email == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    if (userRole == null) {
        userRole = "Student"; 
    }

    // 2. Fetch Live Announcements from your Database
    AnnouncementDAO annDao = new AnnouncementDAO();
    List<Announcement> annList = annDao.getAllAnnouncements();

    // 3. Core Calendar Layout Engine Calculations
    Calendar cal = new GregorianCalendar();
    int currentMonth = cal.get(Calendar.MONTH);
    int currentYear = cal.get(Calendar.YEAR);
    int todayDate = cal.get(Calendar.DAY_OF_MONTH);

    SimpleDateFormat monthFormat = new SimpleDateFormat("MMMM yyyy");
    String monthTitle = monthFormat.format(cal.getTime());

    cal.set(Calendar.DAY_OF_MONTH, 1);
    int startDayOfWeek = cal.get(Calendar.DAY_OF_WEEK);
    int daysInMonth = cal.getActualMaximum(Calendar.DAY_OF_MONTH);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Academic Calendar | Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary: #4f46e5;
            --primary-light: #eeebff;
            --primary-hover: #4338ca;
            --bg-color: #f1f5f9;
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border: #e2e8f0;
            --accent: #f59e0b;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-main);
            margin: 0;
            padding-top: 90px; 
        }

        /* --- Global Header Navigation Bar --- */
        header {
            background: #ffffff;
            height: 70px;
            display: flex;
            align-items: center;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            z-index: 1000;
        }

        .nav-container {
            width: 90%;
            max-width: 1300px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .brand-logo {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--primary);
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .nav-menu {
            display: flex;
            list-style: none;
            gap: 25px;
            margin: 0;
            padding: 0;
        }

        .nav-menu a {
            text-decoration: none;
            color: var(--text-muted);
            font-size: 0.95rem;
            font-weight: 500;
            transition: color 0.2s;
            padding: 8px 4px;
        }

        .nav-menu a:hover, .nav-menu a.active {
            color: var(--primary);
            font-weight: 600;
        }

        .user-profile-zone {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .role-badge {
            background: var(--primary-light);
            color: var(--primary);
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: capitalize;
        }

        .logout-btn {
            text-decoration: none;
            background: #fee2e2;
            color: #b91c1c;
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 0.85rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: background 0.2s;
        }
        .logout-btn:hover { background: #fecaca; }

        /* --- Workspace Dashboard Interface Layout --- */
        .calendar-container {
            max-width: 1300px;
            margin: 20px auto;
            padding: 0 5%;
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 30px;
        }

        @media (max-width: 968px) {
            .calendar-container { grid-template-columns: 1fr; }
        }

        .card {
            background: var(--card-bg);
            border-radius: 14px;
            border: 1px solid var(--border);
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
            padding: 25px;
            margin-bottom: 25px;
        }

        .calendar-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .calendar-header h2 { margin: 0; font-size: 1.4rem; color: var(--text-main); }

        /* --- Calendar Matrix Layout --- */
        .calendar-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 10px;
        }

        .day-label {
            text-align: center;
            font-weight: 600;
            font-size: 0.75rem;
            color: var(--text-muted);
            text-transform: uppercase;
            padding-bottom: 10px;
            border-bottom: 1px solid var(--border);
        }

        .calendar-day {
            min-height: 85px;
            background: #f8fafc;
            border-radius: 8px;
            padding: 8px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            border: 1px solid transparent;
            transition: all 0.2s;
        }
        .calendar-day:hover {
            background: #fff;
            border-color: var(--border);
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
        }

        .day-number { font-weight: 600; font-size: 0.95rem; color: #334155; }

        .today {
            background: var(--primary-light) !important;
            border-color: var(--primary) !important;
        }
        .today .day-number { color: var(--primary); }
        .empty-day { background: transparent; pointer-events: none; }

        /* --- Calendar Micro-Badges --- */
        .event-dot {
            font-size: 0.7rem;
            padding: 3px 6px;
            border-radius: 4px;
            font-weight: 500;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-top: 4px;
        }
        .evt-general { background: #e0e7ff; color: #3730a3; }

        /* --- Dynamic Sidebar Logs Feed --- */
        .sidebar-title {
            font-size: 1.1rem;
            margin-top: 0;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .event-list { display: flex; flex-direction: column; gap: 15px; }
        .event-item {
            display: flex;
            gap: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--border);
        }
        .event-item:last-child { border-bottom: none; }

        .ann-icon-box {
            width: 45px;
            height: 45px;
            background: var(--primary-light);
            color: var(--primary);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.1rem;
            flex-shrink: 0;
        }

        .event-details h4 { margin: 0 0 4px 0; font-size: 0.95rem; color: var(--text-main); }
        .event-details p { margin: 0 0 6px 0; font-size: 0.85rem; color: var(--text-muted); line-height: 1.4; }
        .class-tag {
            display: inline-block;
            background: #fef3c7;
            color: #92400e;
            font-size: 0.7rem;
            font-weight: 600;
            padding: 2px 8px;
            border-radius: 12px;
        }
        .date-stamp { font-size: 0.7rem; color: #94a3b8; margin-left: auto; display: inline-block;}
    </style>
</head>
<body>

<header>
    <div class="nav-container">
        <a href="#" class="brand-logo">
            <i class="fa-solid fa-graduation-cap"></i> AcademyConnect
        </a>
        
        <ul class="nav-menu">
            <li><a href="user_dashboard.jsp" class="nav-link">Dashboard</a></li>
            <li><a href="manage_attendance.jsp" class="nav-link">Class Management</a></li>
            <li><a href="academic_calendar.jsp" class="nav-link active">Academic Calendar</a></li>
            <li><a href="report_card.jsp" class="nav-link">Examinations</a></li>
        </ul>

        <div class="user-profile-zone">
            <span class="role-badge"><%= userRole %> Workspace</span>
            <a href="../logout.jsp" class="logout-btn" onclick="return confirm('Logout?')">
                <i class="fa-solid fa-right-from-bracket"></i> Logout
            </a>
        </div>
    </div>
</header>

<div class="calendar-container">
    <div class="card">
        <div class="calendar-header">
            <h2><%= monthTitle %></h2>
            <div style="color: var(--text-muted); font-size: 0.9rem; font-weight: 500;">
                <i class="fa-regular fa-calendar-days"></i> Core Academic Terms
            </div>
        </div>

        <div class="calendar-grid">
            <div class="day-label">Sun</div>
            <div class="day-label">Mon</div>
            <div class="day-label">Tue</div>
            <div class="day-label">Wed</div>
            <div class="day-label">Thu</div>
            <div class="day-label">Fri</div>
            <div class="day-label">Sat</div>

            <% for (int i = 1; i < startDayOfWeek; i++) { %>
                <div class="empty-day"></div>
            <% } %>

            <% 
                for (int day = 1; day <= daysInMonth; day++) { 
                    boolean isToday = (day == todayDate);
            %>
                <div class="calendar-day <%= isToday ? "today" : "" %>">
                    <span class="day-number"><%= day %></span>
                    <div class="events-wrapper">
                        <%-- Optional: Loop checks can bind database announcements matching day criteria --%>
                        <% if(day == 15) { %>
                            <div class="event-dot evt-general">Term Milestone</div>
                        <% } %>
                    </div>
                </div>
            <% } %>
        </div>
    </div>

    <div class="card">
        <h3 class="sidebar-title">
            <i class="fa-solid fa-bullhorn" style="color: var(--primary);"></i> Active Announcements
        </h3>
        <div class="event-list">
            <% 
                if (annList == null || annList.isEmpty()) { 
            %>
                <div style="text-align: center; color: var(--text-muted); padding: 20px 0; font-size: 0.9rem;">
                    <i class="fa-solid fa-envelope-open" style="display:block; font-size:1.5rem; margin-bottom:10px; color:#cbd5e1;"></i>
                    No recent updates published.
                </div>
            <% 
                } else { 
                    // Showing the latest 4 announcements to keep sidebar balanced
                    int count = 0;
                    for (Announcement a : annList) { 
                        if(count++ >= 4) break;
            %>
                <div class="event-item">
                    <div class="ann-icon-box">
                        <i class="fa-regular fa-message"></i>
                    </div>
                    <div class="event-details" style="width: 100%;">
                        <div style="display:flex; align-items:center; margin-bottom: 2px;">
                            <h4><%= a.getTitle() %></h4>
                        </div>
                        <p><%= a.getMessage() %></p>
                        <div style="display: flex; align-items: center; margin-top: 6px;">
                            <span class="class-tag"><%= a.getClass_name() %></span>
                            <span class="date-stamp"><%= new SimpleDateFormat("MMM dd").format(a.getCreated_at()) %></span>
                        </div>
                    </div>
                </div>
            <% 
                    } 
                } 
            %>
        </div>
    </div>
</div>

</body>
</html>