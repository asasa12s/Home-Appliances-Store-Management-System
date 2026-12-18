<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login Status Check - HomeAppliances</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #2d3748;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .status-container {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(122, 93, 145, 0.15);
            max-width: 500px;
            width: 100%;
            position: relative;
            overflow: hidden;
        }

        .status-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        h2 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-align: center;
        }

        p {
            margin: 0.75rem 0;
            line-height: 1.6;
        }

        .logged-in {
            background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%);
            color: #065f46;
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #a7f3d0;
            margin: 1rem 0;
            font-weight: 500;
        }

        .logged-out {
            background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%);
            color: #991b1b;
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #fecaca;
            margin: 1rem 0;
            font-weight: 500;
        }

        .session-info {
            background: #f8fafc;
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            margin: 1rem 0;
            font-family: monospace;
            font-size: 0.9rem;
        }

        form {
            margin: 1.5rem 0;
            padding: 1rem;
            background: #f8fafc;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 0.75rem 1rem;
            margin: 0.5rem 0;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s;
            background: white;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            outline: none;
            border-color: #7a5d91;
            box-shadow: 0 0 0 3px rgba(122, 93, 145, 0.1);
        }

        input[type="submit"] {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 0.5rem;
            width: 100%;
        }

        input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(122, 93, 145, 0.3);
        }

        a {
            display: inline-block;
            margin: 0.5rem 0;
            color: #7a5d91;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
            padding: 0.5rem 1rem;
            border-radius: 8px;
        }

        a:hover {
            background: linear-gradient(135deg, rgba(122, 93, 145, 0.1) 0%, rgba(92, 122, 163, 0.1) 100%);
            text-decoration: underline;
        }

        .action-links {
            display: flex;
            gap: 1rem;
            margin-top: 1.5rem;
            flex-wrap: wrap;
        }

        .action-links a {
            flex: 1;
            min-width: 120px;
            text-align: center;
            padding: 0.75rem 1rem;
            border: 2px solid #7a5d91;
            border-radius: 10px;
        }

        .action-links a:first-child {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            border: none;
        }

        .action-links a:first-child:hover {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .action-links a:last-child:hover {
            background: linear-gradient(135deg, rgba(122, 93, 145, 0.1) 0%, rgba(92, 122, 163, 0.1) 100%);
        }

        .emoji {
            margin-right: 0.5rem;
        }

        @media (max-width: 480px) {
            .status-container {
                padding: 1.5rem;
            }

            h2 {
                font-size: 1.75rem;
            }

            .action-links {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
<div class="status-container">
    <h2>Login Status Check</h2>

    <%
        String user = (String) session.getAttribute("user");
        if (user != null) {
    %>
    <div class="logged-in">
        <span class="emoji">✅</span> You are logged in as: <strong><%= user %></strong>
    </div>
    <div class="session-info">
        <p><strong>Session ID:</strong> <%= session.getId() %></p>
        <p><strong>User ID:</strong> <%= session.getAttribute("userId") %></p>
    </div>
    <div class="action-links">
        <a href="user?action=logout">Logout</a>
        <a href="index">Go to Homepage</a>
    </div>
    <% } else { %>
    <div class="logged-out">
        <span class="emoji">❌</span> You are not logged in
    </div>
    <form action="user" method="post">
        <input type="hidden" name="action" value="login">
        <p>Username: <input type="text" name="username" value="salmaadmin"></p>
        <p>Password: <input type="password" name="password" value="1234"></p>
        <p><input type="submit" value="Login"></p>
    </form>
    <div class="action-links">
        <a href="index">Go to Homepage</a>
    </div>
    <% } %>
</div>
</body>
</html>