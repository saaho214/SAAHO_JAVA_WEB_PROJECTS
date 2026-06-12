<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard | Academy Connect</title>

<!-- External Typography & Icons -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght=300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    

<style>
    :root {
        --primary: #4f46e5;
        --primary-dark: #4338ca;
        --secondary: #0ea5e9;
        --bg-surface: #ffffff;
        --bg-body: #f8fafc;
        --text-main: #0f172a;
        --text-muted: #64748b;
        --border-color: #e2e8f0;
        --shadow-sm: 0 2px 8px rgba(0,0,0,0.04);
        --shadow-md: 0 10px 25px -5px rgba(79, 70, 229, 0.1), 0 8px 10px -6px rgba(79, 70, 229, 0.05);
        --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        --badge-bg: #e0e7ff;
        --btn-logout-bg: #fee2e2;
        --metric-blue: #e0f2fe;
        --metric-purple: #e0e7ff;
        --metric-green: #dcfce7;
        --metric-orange: #ffedd5;
        --date-badge-bg: #f1f5f9;
        --icon-container-bg: #f1f5f9;
    }

    /* Dark Theme Variables overrides */
    [data-theme="dark"] {
        --bg-surface: #1e293b;
        --bg-body: #0f172a;
        --text-main: #f8fafc;
        --text-muted: #94a3b8;
        --border-color: #334155;
        --shadow-sm: 0 4px 12px rgba(0,0,0,0.2);
        --shadow-md: 0 10px 25px -5px rgba(0, 0, 0, 0.3), 0 8px 10px -6px rgba(0, 0, 0, 0.2);
        --badge-bg: #312e81;
        --btn-logout-bg: #451a03;
        --metric-blue: #0c4a6e;
        --metric-purple: #312e81;
        --metric-green: #064e3b;
        --metric-orange: #7c2d12;
        --date-badge-bg: #334155;
        --icon-container-bg: #334155;
        --gallery-bg: #020617;
    }

    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: 'Inter', sans-serif;
        background-color: var(--bg-body);
        color: var(--text-main);
        line-height: 1.5;
        overflow-x: hidden;
        transition: background-color var(--transition), color var(--transition);
    }

    /* ================= HEADER SECTION ================= */
    header {
        background: var(--bg-surface);
        border-bottom: 1px solid var(--border-color);
        position: sticky;
        top: 0;
        z-index: 100;
        box-shadow: var(--shadow-sm);
        transition: background var(--transition), border-color var(--transition);
    }

    .nav-container {
        max-width: 1300px;
        margin: auto;
        padding: 0 25px;
        height: 75px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .brand-logo {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 22px;
        font-weight: 700;
        color: var(--primary);
        text-decoration: none;
    }

    .nav-menu {
        display: flex;
        align-items: center;
        gap: 30px;
        list-style: none;
    }

    .nav-link {
        text-decoration: none;
        color: var(--text-muted);
        font-weight: 500;
        font-size: 15px;
        transition: var(--transition);
    }

    .nav-link:hover, .nav-link.active {
        color: var(--primary);
    }

    .user-profile-zone {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .role-badge {
        background: var(--badge-bg);
        color: var(--primary);
        padding: 5px 14px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        transition: background var(--transition);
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

    /* ================= MAIN HERO WORKSPACE LAYOUT ================= */
    .main-workspace {
        max-width: 1300px;
        margin: 40px auto;
        padding: 0 25px;
    }

    /* Welcome Banner */
    .welcome-banner {
        margin-bottom: 35px;
    }
    .welcome-banner h1 {
        font-size: 32px;
        font-weight: 700;
        margin-bottom: 6px;
    }
    .welcome-banner p {
        color: var(--text-muted);
    }

/* Container Box Frame Window */
.slider-viewport {
    position: relative;
    width: 100%;
    height: 420px;
    border-radius: 20px;
    overflow: hidden; 
    margin-bottom: 40px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
}

/* Wide Film-Strip Moving Track */
.slider-wrapper {
    display: flex;
    width: 300%; 
    height: 100%;
    transform: translateX(0%);
    transition: transform 0.6s cubic-bezier(0.4, 0, 0.2, 1);
}

/* Individual Isolated Slide Frame Box */
.slide-frame {
    flex: 0 0 33.3333%;
    width: 33.3333%;
    height: 100%;
    position: relative;
    background-size: cover;
    background-position: center;
    box-sizing: border-box;
}

/* Background Image Layers - Cleaned up URL strings */
.slide-1 { 
    background-image: linear-gradient(rgba(15,23,42,0.4), rgba(15,23,42,0.6)), 
    url('https://picsum.photos/id/101/1200/420'); 
}
.slide-2 { 
    background-image: linear-gradient(rgba(15,23,42,0.4), rgba(15,23,42,0.6)), 
    url('https://picsum.photos/id/102/1200/420'); 
}
.slide-3 { 
    background-image: linear-gradient(rgba(15,23,42,0.4), rgba(15,23,42,0.6)), 
    url('https://picsum.photos/id/103/1200/420'); 
}

/* Captions Context Box */
.slide-caption {
    position: absolute;
    bottom: 50px;
    left: 50px;
    color: white;
    max-width: 600px;
    z-index: 5;
}

.slide-caption h2 {
    font-size: 36px;
    font-weight: 700;
    margin: 0 0 12px 0;
    text-shadow: 0 2px 4px rgba(0,0,0,0.3);
}

.slide-caption p {
    font-size: 16px;
    margin: 0;
    opacity: 0.9;
    text-shadow: 0 1px 2px rgba(0,0,0,0.3);
}

/* Dots Nav Controllers Overlay Layout */
.slider-nav {
    position: absolute;
    bottom: 20px;
    left: 50%;
    transform: translateX(-50%);
    display: flex;
    gap: 10px;
    z-index: 10;
}

.dot-trigger {
    width: 12px;
    height: 12px;
    background: rgba(255, 255, 255, 0.4);
    border-radius: 50%;
    cursor: pointer;
    transition: all 0.3s ease;
}

.dot-trigger.active {
    background: white;
    width: 28px;
    border-radius: 6px;
}

    /* ================= CAMPUS LIVE STATISTICS COUNTERS ================= */
    .metric-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
        gap: 25px;
        margin-bottom: 40px;
    }

    .metric-card {
        background: var(--bg-surface);
        border: 1px solid var(--border-color);
        padding: 25px;
        border-radius: 16px;
        display: flex;
        align-items: center;
        gap: 20px;
        box-shadow: var(--shadow-sm);
        transition: background var(--transition), border-color var(--transition);
    }

    .metric-icon-box {
        width: 60px;
        height: 60px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
        transition: background var(--transition), color var(--transition);
    }

    .m-blue { background: var(--metric-blue); color: #0284c7; }
    .m-purple { background: var(--metric-purple); color: #4f46e5; }
    .m-green { background: var(--metric-green); color: #16a34a; }
    .m-orange { background: var(--metric-orange); color: #ea580c; }

    [data-theme="dark"] .m-blue { color: #38bdf8; }
    [data-theme="dark"] .m-purple { color: #818cf8; }
    [data-theme="dark"] .m-green { color: #4ade80; }
    [data-theme="dark"] .m-orange { color: #fb923c; }

    .metric-info h3 {
        font-size: 28px;
        font-weight: 700;
        line-height: 1.2;
    }
    .metric-info p {
        color: var(--text-muted);
        font-size: 14px;
        font-weight: 500;
    }

    /* Module Grid */
    .section-header {
        font-size: 22px;
        font-weight: 700;
        margin-bottom: 20px;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .module-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 25px;
        margin-bottom: 45px;
    }

    .module-card {
        background: var(--bg-surface);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        padding: 30px;
        text-decoration: none;
        color: inherit;
        position: relative;
        overflow: hidden;
        transition: var(--transition);
        box-shadow: var(--shadow-sm);
    }

    .module-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 4px;
        height: 100%;
        background: var(--primary);
        transform: scaleY(0);
        transition: var(--transition);
        transform-origin: bottom;
    }

    .module-card:hover {
        transform: translateY(-6px);
        box-shadow: var(--shadow-md);
        border-color: transparent;
    }

    .module-card:hover::before {
        transform: scaleY(1);
    }

    .icon-container {
        width: 50px;
        height: 50px;
        background: var(--icon-container-bg);
        border-radius: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 20px;
        color: var(--primary);
        margin-bottom: 20px;
        transition: var(--transition);
    }

    .module-card:hover .icon-container {
        background: var(--primary);
        color: white;
    }

    .module-card h3 {
        font-size: 18px;
        font-weight: 600;
        margin-bottom: 8px;
    }

    .module-card p {
        color: var(--text-muted);
        font-size: 14px;
    }


    /* Split Dashboard Panels */
    .split-layout {
        display: grid;
        grid-template-columns: 2fr 1fr;
        gap: 25px;
        margin-bottom: 40px;
    }

    @media (max-width: 900px) {
        .split-layout { grid-template-columns: 1fr; }
    }

    .panel-card {
        background: var(--bg-surface);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        padding: 25px;
        box-shadow: var(--shadow-sm);
        transition: background var(--transition), border-color var(--transition);
    }

    .notice-item {
        padding: 15px 0;
        border-bottom: 1px dashed var(--border-color);
        display: flex;
        gap: 15px;
        align-items: flex-start;
        transition: border-color var(--transition);
    }
    .notice-item:last-child { border: none; }

    .date-badge {
        background: var(--date-badge-bg);
        padding: 6px 10px;
        border-radius: 8px;
        font-size: 12px;
        font-weight: 600;
        text-align: center;
        min-width: 65px;
        color: var(--text-main);
        transition: background var(--transition), color var(--transition);
    }

    .notice-details h4 {
        font-size: 15px;
        font-weight: 600;
        margin-bottom: 4px;
    }
    .notice-details p {
        font-size: 13px;
        color: var(--text-muted);
    }

    .alumni-spotlight {
        text-align: center;
        padding: 15px 0;
    }

    .alumni-avatar {
        width: 85px;
        height: 85px;
        border-radius: 50%;
        object-fit: cover;
        margin-bottom: 12px;
        border: 3px solid #e0e7ff;
    }
    
    [data-theme="dark"] .alumni-avatar { border-color: #312e81; }

    .alumni-spotlight h4 { font-size: 16px; font-weight: 600; }
    .alumni-spotlight .sub { font-size: 13px; color: var(--primary); font-weight: 500; margin-bottom: 8px; }
    .alumni-spotlight .quote { font-size: 13px; color: var(--text-muted); font-style: italic; }

    /* ================= FOOTER COMPONENT ================= */
    footer {
        background: #0f172a;
        color: #94a3b8;
        padding: 50px 0 25px 0;
        margin-top: 60px;
    }

    [data-theme="dark"] footer {
        background: #020617;
        border-top: 1px solid var(--border-color);
    }

    .footer-container {
        max-width: 1300px;
        margin: auto;
        padding: 0 25px;
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 40px;
        border-bottom: 1px solid #334155;
        padding-bottom: 40px;
    }

    .footer-col h3 {
        color: white;
        font-size: 16px;
        font-weight: 600;
        margin-bottom: 20px;
    }

    .footer-col p {
        font-size: 14px;
        line-height: 1.6;
    }

    .footer-links {
        list-style: none;
    }

    .footer-links li {
        margin-bottom: 10px;
    }

    .footer-links a {
        color: #94a3b8;
        text-decoration: none;
        font-size: 14px;
        transition: var(--transition);
    }

    .footer-links a:hover {
        color: white;
        padding-left: 5px;
    }

    .footer-bottom {
        max-width: 1300px;
        margin: auto;
        padding: 25px 25px 0 25px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        font-size: 13px;
    }

    .social-icons {
        display: flex;
        gap: 15px;
    }

    .social-icons a {
        color: #64748b;
        font-size: 16px;
        transition: var(--transition);
    }

    .social-icons a:hover { color: white; }

    /* ================= FLOATING THEME TOGGLE BUTTON ================= */
    .theme-toggle-btn {
        position: fixed;
        bottom: 30px;
        right: 30px;
        width: 50px;
        height: 50px;
        border-radius: 50%;
        background-color: var(--primary);
        color: #ffffff;
        border: none;
        outline: none;
        cursor: pointer;
        box-shadow: 0 4px 14px rgba(79, 70, 229, 0.4);
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 20px;
        z-index: 999;
        transition: var(--transition);
    }

    .theme-toggle-btn:hover {
        transform: scale(1.1) rotate(15deg);
        background-color: var(--primary-dark);
    }
    
    
    /* ================= MULTI ROW WATER SLIDER ================= */

.water-multi-section {
    display: flex;
    flex-direction: column;
    gap: 18px;
    margin-bottom: 50px;
}

.water-row {
    overflow: hidden;
    width: 100%;
    padding: 10px 0;
}

/* shared track */
.water-track {
    display: flex;
    gap: 20px;
    width: max-content;
}

/* left to right */
.row-left {
    animation: moveLeft 25s linear infinite;
}

/* right to left */
.row-right {
    animation: moveRight 25s linear infinite;
}

/* CARD DESIGN (water bubble style) */
.water-card {
    min-width: 220px;
    padding: 16px 18px;
    border-radius: 16px;
    background: rgba(255,255,255,0.6);
    backdrop-filter: blur(12px);
    border: 2px solid rgba(79,70,229,0.25);
    box-shadow: 0 10px 25px rgba(0,0,0,0.06);
    position: relative;
    overflow: hidden;
    font-size: 14px;
    font-weight: 600;
    color: var(--text-main);
    transition: 0.4s;
}

/* bubble glow border */
.water-card::before {
    content: "";
    position: absolute;
    inset: -4px;
    border-radius: 18px;
    background: radial-gradient(circle at 30% 30%, rgba(79,70,229,0.35), transparent 60%),
                radial-gradient(circle at 70% 70%, rgba(14,165,233,0.25), transparent 60%);
    filter: blur(10px);
    opacity: 0.6;
    z-index: -1;
    animation: bubbleGlow 4s infinite alternate;
}

/* floating dots */
.water-card::after {
    content: "";
    position: absolute;
    inset: 0;
    background: radial-gradient(circle, rgba(255,255,255,0.25) 2px, transparent 3px);
    background-size: 25px 25px;
    opacity: 0.15;
    animation: floatBubbles 6s linear infinite;
}

/* hover effect */
.water-card:hover {
    transform: translateY(-6px) scale(1.05);
    box-shadow: 0 15px 35px rgba(79,70,229,0.2);
}

/* animations */
@keyframes moveLeft {
    0% { transform: translateX(0); }
    100% { transform: translateX(-50%); }
}

@keyframes moveRight {
    0% { transform: translateX(-50%); }
    100% { transform: translateX(0); }
}

@keyframes bubbleGlow {
    0% { opacity: 0.4; transform: scale(1); }
    100% { opacity: 0.9; transform: scale(1.05); }
}

@keyframes floatBubbles {
    0% { transform: translateY(0); }
    100% { transform: translateY(-20px); }
}

/* pause on hover (entire row) */
.water-row:hover .water-track {
    animation-play-state: paused;
}

/* dark mode */
[data-theme="dark"] .water-card {
    background: rgba(30,41,59,0.7);
    border: 1px solid rgba(148,163,184,0.2);
}


:root {
    --glow-cyan: #06b6d4;
    --glow-magenta: #d946ef;
    --bg: #0f1423;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f8fafc;
    padding: 30px;
}

.section-header {
    font-size: 22px;
    font-weight: 700;
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 10px;
}

/* ===== WRAPPER ===== */
.gallery-section {
    display: flex;
    flex-direction: column;
    gap: 18px;
}

/* ===== ROW ===== */
.slider-row {
    overflow: hidden;
    padding: 18px;
    border-radius: 18px;
    position: relative;
}

/* moving track */
.track {
    display: flex;
    gap: 18px;
    width: max-content;
    animation: scrollLeft 18s linear infinite;
}

/* reverse rows */
.track.reverse {
    animation: scrollRight 20s linear infinite;
}

/* ===== CARD ===== */
.slide {
    width: 140px;
    height: 140px;
    flex: 0 0 auto;
    display: flex;
    align-items: center;
    justify-content: center;
}

.slide-droplet {
    width: 100%;
    height: 100%;
    border-radius: 30% 70% 60% 40%;
    box-shadow: inset 5px 5px 10px rgba(0,0,0,0.4);
    display: flex;
    align-items: center;
    justify-content: center;
    animation: morph 6s ease-in-out infinite;
    transition: transform 0.3s;
}

.slide img {
    width: 85px;
    height: 85px;
    border-radius: 50%;
    border: 2px solid white;
    object-fit: cover;
}

/* hover */
.slide:hover .slide-droplet {
    transform: scale(1.08);
}

/* ===== ANIMATIONS ===== */
@keyframes scrollLeft {
    0% { transform: translateX(0); }
    100% { transform: translateX(-50%); }
}

@keyframes scrollRight {
    0% { transform: translateX(-50%); }
    100% { transform: translateX(0); }
}

@keyframes morph {
    0% { border-radius: 30% 70% 60% 40%; }
    50% { border-radius: 60% 40% 30% 70%; }
    100% { border-radius: 40% 60% 70% 30%; }
}


:root {
    --primary: #4f46e5;
    --primary-dark: #4338ca;

    --bg-surface: #ffffff;
    --bg-body: #f8fafc;
    --text-main: #0f172a;
    --text-muted: #64748b;
    --border-color: #e2e8f0;

    --shadow-sm: 0 2px 8px rgba(0,0,0,0.04);
    --transition: all 0.3s ease;
}

/* DARK MODE VARIABLES */
[data-theme="dark"] {
    --bg-surface: #1e293b;
    --bg-body: #0f172a;
    --text-main: #f8fafc;
    --text-muted: #94a3b8;
    --border-color: #334155;
    --shadow-sm: 0 4px 12px rgba(0,0,0,0.3);
}

/* IMPORTANT: ONLY ONE BODY STYLE */
body {
    margin: 0;
    font-family: 'Inter', sans-serif;
    background-color: var(--bg-body);
    color: var(--text-main);
    transition: var(--transition);
}

/* APPLY VARIABLES EVERYWHERE */
header,
.panel-card,
.metric-card,
.module-card,
footer {
    background-color: var(--bg-surface);
    color: var(--text-main);
    transition: var(--transition);
}

.nav-link,
.notice-details p,
.footer-links a {
    color: var(--text-muted);
}

/* FIX ICON BACKGROUND */
.icon-container {
    background: var(--border-color);
}

/* DARK MODE OVERRIDES */
[data-theme="dark"] .icon-container {
    background: #334155;
}

/* BUTTON */
.theme-toggle-btn {
    position: fixed;
    bottom: 25px;
    right: 25px;
    width: 52px;
    height: 52px;
    border-radius: 50%;
    background: var(--primary);
    color: white;
    border: none;
    cursor: pointer;
    box-shadow: 0 6px 18px rgba(0,0,0,0.25);
    transition: var(--transition);
}

.theme-toggle-btn:hover {
    transform: scale(1.1);
}






</style>
<script>
    (function () {
        const storedTheme = localStorage.getItem('academy-theme') || 'light';
        document.documentElement.setAttribute('data-theme', storedTheme);
    })();
</script>
</head>
<body>

<%
    if(session.getAttribute("role") == null) {
        session.setAttribute("role", "Guest"); 
    }
    String userRole = (String) session.getAttribute("role");
%>

<!-- DYNAMIC COMPACT HEADER -->
<header>
    <div class="nav-container">
        <a href="#" class="brand-logo">
            <i class="fa-solid fa-graduation-cap"></i> AcademyConnect
        </a>
        
        <ul class="nav-menu">
            <li><a href="#" class="nav-link active">Dashboard</a></li>
            <li><a href="manage_attendance.jsp" class="nav-link">Class Management</a></li>
            <li><a href="academic_calendar.jsp" class="nav-link">Academic Calendar</a></li>
            <li><a href="report_card.jsp" class="nav-link">Examinations</a></li>
        </ul>

        <div class="user-profile-zone">
            <span class="role-badge"><%= userRole %> Workspace</span>
            <a href="../logout.jsp" class="logout-btn">
                <i class="fa-solid fa-right-from-bracket"></i> Logout
            </a>
        </div>
    </div>
</header>

<!-- MAIN DASHBOARD HUB VIEWPORT -->
<main class="main-workspace">

    <div class="welcome-banner">
        <h1>Welcome Back, '<%= userRole %>'!</h1>
        <p>Here is an overview of what is happening across the campus workspace operations today.</p>
    </div>

    <!-- AUTOMATED SLIDER PRESENTATION WINDOW -->
    <div class="slider-viewport">
        <div class="slider-wrapper" id="sliderWrapper">
            
            <div class="slide-frame slide-1">
                <div class="slide-caption">
                    <h2>Empowering Academic Excellence</h2>
                    <p>Explore newly integrated administrative management modules, designed to optimize academic timetabling systems seamlessly.</p>
                </div>
            </div>
            
            <div class="slide-frame slide-2">
                <div class="slide-caption">
                    <h2>Modern Research Infrastructures</h2>
                    <p>Our computing frameworks have received massive upgrades supporting comprehensive student performance analytics.</p>
                </div>
            </div>
            
            <div class="slide-frame slide-3">
                <div class="slide-caption">
                    <h2>Vibrant Global Campus Culture</h2>
                    <p>Connect with cross-functional multi-disciplinary project labs shaping tech spaces worldwide.</p>
                </div>
            </div>
            
        </div>
        
        <div class="slider-nav" id="sliderNav">
            <div class="dot-trigger active" data-slide="0"></div>
            <div class="dot-trigger" data-slide="1"></div>
            <div class="dot-trigger" data-slide="2"></div>
        </div>
    </div>

        <div class="slider-nav">
            <div class="dot-trigger active" onclick="jumpToSlide(0)"></div>
            <div class="dot-trigger" onclick="jumpToSlide(1)"></div>
            <div class="dot-trigger" onclick="jumpToSlide(2)"></div>
        </div>
    </div>

    <!-- CAMPUS LIVE STATISTICS COUNTERS -->
    <div class="metric-grid">
        <div class="metric-card">
            <div class="metric-icon-box m-blue"><i class="fa-solid fa-building-columns"></i></div>
            <div class="metric-info"><h3>12</h3><p>Active Departments</p></div>
        </div>
        <div class="metric-card">
            <div class="metric-icon-box m-purple"><i class="fa-solid fa-user-graduate"></i></div>
            <div class="metric-info"><h3>1,420</h3><p>Enrolled Students</p></div>
        </div>
        <div class="metric-card">
            <div class="metric-icon-box m-green"><i class="fa-solid fa-book-open"></i></div>
            <div class="metric-info"><h3>48</h3><p>Total Courses</p></div>
        </div>
        <div class="metric-card">
            <div class="metric-icon-box m-orange"><i class="fa-solid fa-award"></i></div>
            <div class="metric-info"><h3>94%</h3><p>Placement Record</p></div>
        </div>
    </div>


<!-- sliderms  -->

<!-- ================= WATER BUBBLE MULTI-ROW SLIDER ================= -->
<h2 class="section-header">
    <i class="fa-solid fa-water" style="color:var(--primary)"></i>
    Campus Flow Highlights
</h2>

<div class="water-multi-section">

    <!-- ROW 1 (Left → Right) -->
    <div class="water-row">
        <div class="water-track row-left">
            <div class="water-card">AI Research Lab</div>
            <div class="water-card">Smart Attendance</div>
            <div class="water-card">Cloud Systems</div>
            <div class="water-card">Hackathon Zone</div>
            <div class="water-card">Digital Library</div>
            <div class="water-card">AI Research Lab</div>
        </div>
    </div>

    <!-- ROW 2 (Right → Left) -->
    <div class="water-row">
        <div class="water-track row-right">
            <div class="water-card">Cyber Security Lab</div>
            <div class="water-card">Data Science Hub</div>
            <div class="water-card">IoT Center</div>
            <div class="water-card">Robotics Lab</div>
            <div class="water-card">Startup Cell</div>
            <div class="water-card">Cyber Security Lab</div>
        </div>
    </div>

    <!-- ROW 3 (Left → Right) -->
    <div class="water-row">
        <div class="water-track row-left">
            <div class="water-card">Placement Drive</div>
            <div class="water-card">Career Cell</div>
            <div class="water-card">Internship Portal</div>
            <div class="water-card">Resume Builder</div>
            <div class="water-card">Mock Interviews</div>
            <div class="water-card">Placement Drive</div>
        </div>
    </div>

    <!-- ROW 4 (Right → Left) -->
    <div class="water-row">
        <div class="water-track row-right">
            <div class="water-card">Smart Campus</div>
            <div class="water-card">E-Learning</div>
            <div class="water-card">Online Exams</div>
            <div class="water-card">Virtual Labs</div>
            <div class="water-card">Student Portal</div>
            <div class="water-card">Smart Campus</div>
        </div>
    </div>

</div>

    <!-- MAIN INTERACTIVE HUB LINKS GRID -->
    <h2 class="section-header"><i class="fa-solid fa-layer-group" style="color:var(--primary)"></i> Operations Workspace Modules</h2>
    <div class="module-grid">
        <a href="manage_attendance" class="module-card">
            <div class="icon-container"><i class="fa-solid fa-chalkboard-user"></i></div>
            <h3>Class Workspace</h3>
            <p>Formulate setup entities, maintain divisions, assign teachers, and review existing dynamic academic configurations.</p>
        </a>
        <a href="#" class="module-card">
            <div class="icon-container"><i class="fa-solid fa-user-plus"></i></div>
            <h3>Assign Students</h3>
            <p>Enroll incoming undergraduate profiles into designated core lecture modules and track roster counts.</p>
        </a>
        <a href="#" class="module-card">
            <div class="icon-container"><i class="fa-solid fa-book"></i></div>
            <h3>Manage Subjects</h3>
            <p>Map structural learning objectives with specialized faculty expertise across active study tracks.</p>
        </a>
        <a href="#" class="module-card">
            <div class="academic_calendar.jsp"><i class="fa-solid fa-calendar-days"></i></div>
            <h3>Time-Table Scheduler</h3>
            <p>Design weekly structural lecture hours, room distributions, and minimize resource allocation conflicts.</p>
        </a>
    </div>

    <!-- TWO COLUMN SIDEBAR COMBINED VIEW PANEL -->
    <div class="split-layout">
<%@ page import="dao.AnnouncementDAO, model.Announcement, java.util.List, java.text.SimpleDateFormat" %>
<%
    List<Announcement> announcements = new AnnouncementDAO().getAllAnnouncements();
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd");
%>

<div class="panel-card">
    <h2 class="section-header">
        <i class="fa-solid fa-bullhorn" style="color:#ea580c"></i> Institutional Announcements
    </h2>
    
    <% if (announcements == null || announcements.isEmpty()) { %>
        <p style="color: #64748b; padding: 15px; text-align: center;">No announcements available.</p>
    <% } else { 
        for (Announcement ann : announcements) { 
            String dateBadge = (ann.getCreated_at() != null) ? dateFormat.format(ann.getCreated_at()).toUpperCase() : "NEW";
    %>
        <div class="notice-item">
            <div class="date-badge"><%= dateBadge %></div>
            <div class="notice-details">
                <h4><%= ann.getTitle() %></h4>
                <p><%= ann.getMessage() %></p>
            </div>
        </div>
    <% 
        } 
    } 
    %>
</div>

<div class="panel-card">
    <h2 class="section-header">
        <i class="fa-solid fa-user-astronaut" style="color:#0ea5e9"></i> Alumni Spotlight
    </h2>
    <div class="alumni-spotlight">
        <img src="https://th.bing.com/th/id/OIP.CyUzEDBEhDreUKmu0cgJ9wHaLH?w=204&h=306&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3" alt="Alumni Portrait" class="alumni-avatar">
        <h4>Saaho</h4>
        <div class="sub">Principal Solutions Architect, Enterprise Infrastructures</div>
        <p class="quote">"The complex system-design paradigms and laboratory structures here gave me the precise engineering foundation required to architect scalable, high-throughput cloud environments."</p>
    </div>
</div>
    </div>




<div id="gallerySection" class="gallery-section"></div>

</main>

<!-- FLOATING THEME TOGGLE BUTTON -->
<button class="theme-toggle-btn" id="themeToggleBtn" aria-label="Toggle Dark Mode">
    <i class="fa-solid fa-moon"></i>
</button>

<footer>
    <div class="footer-container">
        <div class="footer-col" style="grid-column: span 2;">
            <h3 style="color:var(--primary); font-size:20px;"><i class="fa-solid fa-graduation-cap"></i> AcademyConnect</h3>
            <p style="margin-top: 10px; max-width:340px;">A holistic institutional workspace platform managing standard course design, analytics tracing, and active resource coordination workflows.</p>
        </div>
        <div class="footer-col">
            <h3>Quick Actions</h3>
            <ul class="footer-links">
                <li><a href="manage_classes.jsp">Class Setups</a></li>
                <li><a href="#">Faculty Rosters</a></li>
                <li><a href="#">Student Directory</a></li>
            </ul>
        </div>
        <div class="footer-col">
            <h3>Support & Help</h3>
            <ul class="footer-links">
                <li><a href="#">Help Documentation</a></li>
                <li><a href="#">IT Service Desk</a></li>
            </ul>
        </div>
    </div>
    
    <div class="footer-bottom">
        <p>&copy; 2026 AcademyConnect Web System Context. All Rights Reserved.</p>
        <div class="social-icons">
            <a href="#"><i class="fa-brands fa-facebook"></i></a>
            <a href="#"><i class="fa-brands fa-twitter"></i></a>
            <a href="#"><i class="fa-brands fa-linkedin"></i></a>
        </div>
    </div>
</footer>

<script>
document.addEventListener("DOMContentLoaded", function () {

    // ==========================================
    // 1. THEME TOGGLE LOGIC
    // ==========================================
    const toggleBtn = document.getElementById("themeToggleBtn");
    const root = document.documentElement;
    const icon = toggleBtn ? toggleBtn.querySelector("i") : null;

    const savedTheme = localStorage.getItem("theme");
    if (savedTheme) {
        root.setAttribute("data-theme", savedTheme);
        if(icon) updateIcon(savedTheme);
    } else {
        root.setAttribute("data-theme", "light");
    }

    if (toggleBtn) {
        toggleBtn.addEventListener("click", function () {
            let currentTheme = root.getAttribute("data-theme");
            let newTheme = currentTheme === "dark" ? "light" : "dark";
            root.setAttribute("data-theme", newTheme);
            localStorage.setItem("theme", newTheme);
            updateIcon(newTheme);
        });
    }

    function updateIcon(theme) {
        if(!icon) return;
        if (theme === "dark") {
            icon.classList.remove("fa-moon");
            icon.classList.add("fa-sun");
        } else {
            icon.classList.remove("fa-sun");
            icon.classList.add("fa-moon");
        }
    }

    // ==========================================
    // 2. AUTOMATED SLIDER LOGIC (Moved Inside DOMContentLoaded)
    // ==========================================
 // ==========================================
// AUTOMATED SLIDER PRESENTATION ENGINE
// ==========================================
let currentSlide = 0;
const sliderWrapper = document.getElementById("sliderWrapper");
const sliderNav = document.getElementById("sliderNav");
const dotTriggers = document.querySelectorAll(".dot-trigger");
const totalSlides = 3;
let autoSlideInterval;

function initSlider() {
    if (!sliderWrapper) return; // Guard clause prevents initialization errors

    // 1. Core Slide Animation Movement Controller
    function changeToSlide(index) {
        currentSlide = index;
        // Shift formula calculation based on structural 3-panel split ratio matrix
        const positionShift = index * -33.3333; 
        sliderWrapper.style.transform = `translateX(${positionShift}%)`;
        
        // Update Indicator Dots Array
        dotTriggers.forEach((dot, i) => {
            dot.classList.toggle("active", i === currentSlide);
        });
    }

    // 2. Event Delegation for Navigation Click Intercepts
    if (sliderNav) {
        sliderNav.addEventListener("click", function(e) {
            const clickedDot = e.target.closest(".dot-trigger");
            if (!clickedDot) return;
            
            const targetIndex = parseInt(clickedDot.getAttribute("data-slide"), 10);
            
            // User Intercept Action: Clear automatic interval loops to prevent jittering transitions
            clearInterval(autoSlideInterval);
            changeToSlide(targetIndex);
            startAutoCycle(); 
        });
    }

    // 3. Automated Time Cycle Loop Wrapper
    function startAutoCycle() {
        autoSlideInterval = setInterval(() => {
            currentSlide = (currentSlide + 1) % totalSlides;
            changeToSlide(currentSlide);
        }, 4000);
    }

    // Run Engine Initializers
    changeToSlide(0);
    startAutoCycle();
}

// Call the script initializer wrapper
initSlider();
    // ==========================================
    // 3. DYNAMIC GALLERY LOGIC (Moved Inside DOMContentLoaded)
    // ==========================================
    const galleryData = [
        { reverse: false, images: [101, 102, 103, 104, 301, 302, 303, 304] },
        { reverse: true,  images: [201, 202, 203, 204, 301, 302, 303, 304] },
        { reverse: false, images: [301, 302, 303, 304, 301, 302, 303, 304] },
        { reverse: true,  images: [401, 402, 403, 404, 301, 302, 303, 304] }
    ];

    const container = document.getElementById("gallerySection");

    if (container) {
        galleryData.forEach(row => {
            const rowDiv = document.createElement("div");
            rowDiv.className = "slider-row";

            const track = document.createElement("div");
            track.className = "track";
            if (row.reverse) track.classList.add("reverse");

            row.images.forEach(id => {
                const slide = document.createElement("div");
                slide.className = "slide";

                const droplet = document.createElement("div");
                droplet.className = "slide-droplet";

                const img = document.createElement("img");
             // img.src = `https://picsum.photos/id/${id}/200/300`;
                img.src = `https://th.bing.com/th/id/OIP.CyUzEDBEhDreUKmu0cgJ9wHaLH?w=204&h=306&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3`;
                img.alt = "gallery image";

                droplet.appendChild(img);
                slide.appendChild(droplet);
                track.appendChild(slide);
            });

            rowDiv.appendChild(track);
            container.appendChild(rowDiv);
        });
    }
});
        
</script>
</body>
</html>