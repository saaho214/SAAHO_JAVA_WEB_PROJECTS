<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | School Management</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --bg-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --text-dark: #1f2937;
            --text-gray: #6b7280;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg-gradient);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            padding: 40px 20px; /* Provides safe spacing for scrolling on short viewports */
            box-sizing: border-box;
        }

        .register-card {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            width: 100%;
            max-width: 650px; /* Slightly widened to gracefully accommodate the 2-column layout */
            text-align: center;
            animation: fadeIn 0.5s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            margin: 0 0 10px 0;
            color: var(--text-dark);
            font-weight: 700;
            letter-spacing: -0.025em;
        }

        p.subtitle {
            color: var(--text-gray);
            margin-bottom: 30px;
            font-size: 0.95rem;
        }

        /* --- Compact 2-Column Grid Engine --- */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px 20px;
            text-align: left;
            margin-bottom: 24px;
        }

        /* Forces full width on specific fields like full address */
        .full-width {
            grid-column: span 2;
        }

        @media (max-width: 550px) {
            .form-grid {
                grid-template-columns: 1fr; /* Fallback to standard stacking on mobile devices */
            }
            .full-width {
                grid-column: span 1;
            }
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        label {
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 6px;
        }

        input, select, textarea {
            width: 100%;
            padding: 12px 16px;
            border: 1.5px solid #e5e7eb;
            border-radius: 10px;
            font-size: 0.95rem;
            box-sizing: border-box;
            transition: all 0.2s;
            background-color: #f9fafb;
            font-family: inherit;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: var(--primary);
            background-color: #fff;
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.1);
        }

        textarea {
            resize: vertical;
            min-height: 48px;
        }

        button {
            width: 100%;
            padding: 14px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: transform 0.1s, background 0.2s;
        }

        button:hover { background: var(--primary-hover); }
        button:active { transform: scale(0.98); }

        .footer-link {
            margin-top: 25px;
            font-size: 0.9rem;
            color: var(--text-gray);
        }

        .footer-link a {
            color: var(--primary);
            text-decoration: none;
            font-weight: 600;
        }

        .footer-link a:hover { text-decoration: underline; }

        .error-msg {
            background: #fff1f2;
            color: #e11d48;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 0.85rem;
            border: 1px solid #ffe4e6;
            text-align: center;
        }
    </style>
</head>
<body>

<div class="register-card">
    <div style="font-size: 40px; margin-bottom: 10px;">✍️</div>
    <h2>Join the Portal</h2>
    <p class="subtitle">Create your school management account</p>

    <% if(request.getParameter("error") != null) { %>
        <div class="error-msg">Registration failed. Please check your details.</div>
    <% } %>

    <form action="RegisterServlet" method="post">
        <div class="form-grid">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" placeholder="John Doe" required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="name@school.com" required>
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="pass" placeholder="••••••••" required>
            </div>

            <div class="form-group">
                <label>Account Type</label>
                <select name="role">
                    <option value="user">Student / Staff</option>
                    <option value="admin">Administrator</option>
                </select>
            </div>

            <div class="form-group">
                <label>Phone Number</label>
                <input type="tel" name="phone" placeholder="Enter phone number" required>
            </div>

            <div class="form-group">
                <label>Date of Birth</label>
                <input type="date" name="dob" required>
            </div>

            <div class="form-group full-width">
                <label>Residential Address</label>
                <textarea name="address" rows="2" placeholder="Street, City, Postal Code..." required></textarea>
            </div>
        </div>

        <button type="submit">Register Now</button>
    </form>

    <div class="footer-link">
        Already have an account? <a href="login.jsp">Log in here</a>
    </div>
</div>

</body>
</html>