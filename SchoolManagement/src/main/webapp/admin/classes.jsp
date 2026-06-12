<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="dao.ClassDAO"%>
<%@ page import="dao.userdao"%>
<%@ page import="model.Class"%>
<%@ page import="model.User"%>
<%@ page import="java.util.List"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Class Management | Admin</title>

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

.container{
    max-width:1200px;
    margin:auto;
}

.page-title{
    margin-bottom:25px;
}

.page-title h1{
    margin:0;
    font-size:30px;
}

.page-title p{
    color:#64748b;
}

.card{
    background:white;
    border-radius:16px;
    padding:25px;
    margin-bottom:25px;
    border:1px solid var(--border);
    box-shadow:0 4px 10px rgba(0,0,0,0.05);
}

.section-title{
    margin-top:0;
    margin-bottom:20px;
    font-size:22px;
}

.grid{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:18px;
}

label{
    display:block;
    margin-bottom:6px;
    font-size:14px;
    font-weight:600;
    color:#475569;
}

input,select{
    width:100%;
    padding:12px;
    border:1px solid var(--border);
    border-radius:8px;
    box-sizing:border-box;
}

button{
    background:var(--primary);
    color:white;
    border:none;
    padding:12px 18px;
    border-radius:8px;
    cursor:pointer;
    margin-top:20px;
    font-weight:600;
}

button:hover{
    background:#4338ca;
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#f1f5f9;
    text-align:left;
    padding:14px;
    font-size:13px;
}

td{
    padding:14px;
    border-bottom:1px solid #f1f5f9;
}

.action-btn{
    padding:7px 12px;
    border-radius:6px;
    color:white;
    text-decoration:none;
    font-size:13px;
}

.delete-btn{
    background:#ef4444;
}

.edit-btn{
    background:#0ea5e9;
}

.module-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
    gap:20px;
}

.module-card{
    background:#f8fafc;
    border:1px solid var(--border);
    border-radius:14px;
    padding:20px;
}

.module-card h3{
    margin-top:0;
    color:var(--primary);
}

.success{
    background:#dcfce7;
    color:#166534;
    padding:12px;
    border-radius:8px;
    margin-bottom:20px;
}

.back-btn{
    text-decoration:none;
    color:#64748b;
    font-size:14px;
}

.badge{
    background:#e0e7ff;
    color:#3730a3;
    padding:4px 10px;
    border-radius:20px;
    font-size:12px;
    font-weight:600;
}

</style>

</head>
<body>

<%

ClassDAO dao = new ClassDAO();

List<Class> classList = dao.getAllClasses();

userdao udao = new userdao();

List<User> users = udao.getAllUser();

%>

<div class="container">

    <div class="page-title">

        <h1>Class Management</h1>

        <p>
            Manage classes, students, subjects,
            timetable and attendance
        </p>

    </div>

    <% if("success".equals(request.getParameter("msg"))){ %>

        <div class="success">

            ✔ Operation completed successfully

        </div>

    <% } %>

    <!-- CREATE CLASS -->

    <div class="card">

        <h2 class="section-title">

            Create New Class

        </h2>

        <form action="../AddClassServlet" method="post">

            <div class="grid">

                <div>

                    <label>Class Name</label>

                    <input type="text"
                           name="class_name"
                           placeholder="FY BCA"
                           required>

                </div>

                <div>

                    <label>Section</label>

                    <input type="text"
                           name="section_name"
                           placeholder="A"
                           required>

                </div>

                <div>

                    <label>Academic Year</label>

                    <input type="text"
                           name="academic_year"
                           placeholder="2026"
                           required>

                </div>

                <div>

                    <label>Class Teacher</label>

                    <input type="text"
                           name="class_teacher"
                           placeholder="Mr. Sharma"
                           required>

                </div>

            </div>

            <button type="submit">

                Add Class

            </button>

        </form>

    </div>

    <!-- ASSIGN STUDENTS -->

    <div class="card">

        <h2 class="section-title">

            Assign Students To Class

        </h2>

        <form action="../AssignStudentServlet"
              method="post">

            <div class="grid">

                <div>

                    <label>Select Class</label>

                    <select name="class_id" required>

                        <% for(Class c : classList){ %>

                            <option value="<%= c.getId() %>">

                                <%= c.getClassName() %>
                                -
                                <%= c.getSectionName() %>

                            </option>

                        <% } %>

                    </select>

                </div>

                <div>

                    <label>Select Student</label>

                    <select name="student_email" required>

                        <% for(User u : users){

                            if(u.getRole().equalsIgnoreCase("user")){

                        %>

                        <option value="<%= u.getEmail() %>">

                            <%= u.getName() %>

                        </option>

                        <% }} %>

                    </select>

                </div>

            </div>

            <button type="submit">

                Assign Student

            </button>

        </form>

    </div>

    <!-- SUBJECTS -->

    <div class="card">

        <h2 class="section-title">

            Add Subjects

        </h2>

        <form action="../AddSubjectServlet"
              method="post">

            <div class="grid">

                <div>

                    <label>Class</label>

                    <select name="class_id" required>

                        <% for(Class c : classList){ %>

                            <option value="<%= c.getId() %>">

                                <%= c.getClassName() %>

                            </option>

                        <% } %>

                    </select>

                </div>

                <div>

                    <label>Subject Name</label>

                    <input type="text"
                           name="subject_name"
                           placeholder="Java"
                           required>

                </div>

                <div>

                    <label>Faculty Name</label>

                    <input type="text"
                           name="faculty_name"
                           placeholder="Mr. Patel"
                           required>

                </div>

            </div>

            <button type="submit">

                Add Subject

            </button>

        </form>

    </div>

    <!-- TIMETABLE -->

    <div class="card">

        <h2 class="section-title">

            Create Timetable

        </h2>

        <form action="../AddTimetableServlet"
              method="post">

            <div class="grid">

                <div>

                    <label>Class</label>

                    <select name="class_id" required>

                        <% for(Class c : classList){ %>

                            <option value="<%= c.getId() %>">

                                <%= c.getClassName() %>

                            </option>

                        <% } %>

                    </select>

                </div>

                <div>

                    <label>Day</label>

                    <select name="day_name">

                        <option>Monday</option>
                        <option>Tuesday</option>
                        <option>Wednesday</option>
                        <option>Thursday</option>
                        <option>Friday</option>
                        <option>Saturday</option>

                    </select>

                </div>

                <div>

                    <label>Lecture Time</label>

                    <input type="text"
                           name="lecture_time"
                           placeholder="10:00 AM - 11:00 AM"
                           required>

                </div>

                <div>

                    <label>Subject</label>

                    <input type="text"
                           name="subject_name"
                           placeholder="DBMS"
                           required>

                </div>

                <div>

                    <label>Faculty</label>

                    <input type="text"
                           name="faculty_name"
                           placeholder="Mrs. Shah"
                           required>

                </div>

            </div>

            <button type="submit">

                Add Timetable

            </button>

        </form>

    </div>

    <!-- ALL CLASSES -->

    <div class="card">

        <h2 class="section-title">

            All Classes

        </h2>

        <table>

            <thead>

                <tr>

                    <th>ID</th>
                    <th>Class</th>
                    <th>Section</th>
                    <th>Academic Year</th>
                    <th>Teacher</th>
                    <th>Status</th>
                    <th>Actions</th>

                </tr>

            </thead>

            <tbody>

            <% for(Class c : classList){ %>

                <tr>

                    <td><%= c.getId() %></td>

                    <td>

                        <strong>

                            <%= c.getClassName() %>

                        </strong>

                    </td>

                    <td>

                        <%= c.getSectionName() %>

                    </td>

                    <td>

                        <%= c.getAcademicYear() %>

                    </td>

                    <td>

                        <%= c.getClassTeacher() %>

                    </td>

                    <td>

                        <span class="badge">

                            Active

                        </span>

                    </td>

                    <td>

                        <a href="edit_class.jsp?id=<%= c.getId() %>"
                           class="action-btn edit-btn">

                           Edit

                        </a>

                        <a href="../DeleteClassServlet?id=<%= c.getId() %>"
                           class="action-btn delete-btn"
                           onclick="return confirm('Delete class?')">

                           Delete

                        </a>

                    </td>

                </tr>

            <% } %>

            </tbody>

        </table>

    </div>

    <a href="admin_dashboard.jsp"
       class="back-btn">

       ← Back To Dashboard

    </a>

</div>

</body>
</html>




/*
. slider1 ---------------- Generate a modern Horizontal Feature Showcase Card Carousel utilizing Swiper.js v11. 

The layout should contain modular card items wrapped inside a generic section template block. Each individual slide must hold a structured inner box element containing a responsive preview image, a bold descriptive H4 header title, and a multi-line paragraph for body content. 

 The CSS should organize the card deck structure using Flexbox variables to match height parameters evenly. Give cards a subtle box-shadow, generous border-radius cuts, and smooth transition mechanics that trigger an upward translation lift effect on hover. 

The JavaScript configurations must allow for clean looping sequences, structural padding spaces between items, and an intuitive custom breakpoints mesh system that automatically dynamically alters column views: 1 slide element display for mobile windows, 2 for tablets, and 3 columns for desktop screens.----------------                                                           . slider 2 - Build a lightweight structural inline product or feature content slider using Swiper.js v11, optimized to run fluidly within dynamic grid columns. 

The card components inside the slides should use an architectural border style rather than dynamic drop-shadow highlights, modifying their outer edge border coloration during active user pointer interactions. Each card holds a standard content image banner at the top, followed by a tight layout of typography tags. 

Write the component CSS using flat responsive flex measurements, ensuring layout adjustments apply correctly to isolated frame views. 

Configure the JavaScript to run a continuous auto-sliding timeline loop with a 4000ms animation sequence interval. It must be structured to break down views cleanly across varying display widths (1 column below 767px, 2 columns on tablets, and 3 columns on full monitor screens).


*/