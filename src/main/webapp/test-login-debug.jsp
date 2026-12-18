<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.security.MessageDigest" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login Test - HomeAppliances</title>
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

        .test-container {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(122, 93, 145, 0.15);
            max-width: 600px;
            width: 100%;
            position: relative;
            overflow: hidden;
        }

        .test-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        h2 {
            font-size: 1.75rem;
            font-weight: 700;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        h3 {
            font-size: 1.25rem;
            font-weight: 600;
            margin: 1.5rem 0 1rem;
            color: #2d3748;
        }

        p {
            margin: 0.75rem 0;
            line-height: 1.6;
        }

        .success {
            background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%);
            color: #065f46;
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #a7f3d0;
            margin: 1rem 0;
            font-weight: 500;
        }

        .error {
            background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%);
            color: #991b1b;
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #fecaca;
            margin: 1rem 0;
            font-weight: 500;
        }

        .info-box {
            background: #f8fafc;
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            margin: 1rem 0;
            font-family: monospace;
            font-size: 0.9rem;
        }

        hr {
            border: none;
            height: 1px;
            background: linear-gradient(90deg, #e2e8f0, #7a5d91, #e2e8f0);
            margin: 1.5rem 0;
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

        .credentials-box {
            background: linear-gradient(135deg, #e0e7ff 0%, #dbeafe 100%);
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #c7d2fe;
            margin: 1rem 0;
        }

        .credentials-box p {
            margin: 0.5rem 0;
        }

        .hash-display {
            word-break: break-all;
            font-family: monospace;
            font-size: 0.85rem;
            color: #5c7aa3;
            background: #f8fafc;
            padding: 0.75rem;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
        }

        @media (max-width: 480px) {
            .test-container {
                padding: 1.5rem;
            }

            h2 {
                font-size: 1.5rem;
            }

            .hash-display {
                font-size: 0.75rem;
            }
        }
    </style>
</head>
<body>
<div class="test-container">
    <h2>Login Test</h2>

    <%
        String testUser = "admin";
        String testPass = "hello123";

        try {
            // Hash the test password
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(testPass.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) {
                sb.append(String.format("%02x", b));
            }
            String hashedPassword = sb.toString();

            out.println("<div class='credentials-box'>");
            out.println("<p><strong>Testing login for:</strong> " + testUser + "</p>");
            out.println("<p><strong>Password:</strong> " + testPass + "</p>");
            out.println("</div>");

            out.println("<p><strong>Password hash:</strong></p>");
            out.println("<div class='hash-display'>" + hashedPassword + "</div>");

            // Test database connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

            String sql = "SELECT * FROM users WHERE (username = ? OR email = ?) AND password = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, testUser);
            stmt.setString(2, testUser);
            stmt.setString(3, hashedPassword);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                out.println("<div class='success'>");
                out.println("✅ LOGIN SHOULD WORK!");
                out.println("</div>");
                out.println("<div class='info-box'>");
                out.println("<p>Found user: " + rs.getString("username") + "</p>");
                out.println("<p>Email: " + rs.getString("email") + "</p>");
                out.println("<p>Full Name: " + rs.getString("full_name") + "</p>");
                out.println("</div>");
            } else {
                out.println("<div class='error'>");
                out.println("❌ Login will fail - no matching user found");
                out.println("</div>");
            }

            conn.close();

        } catch (Exception e) {
            out.println("<div class='error'>");
            out.println("Error: " + e.getMessage());
            out.println("</div>");
        }
    %>

    <hr>
    <h3>Try Login:</h3>
    <form action="user" method="post">
        <input type="hidden" name="action" value="login">
        <p>Username: <input type="text" name="username" value="admin"></p>
        <p>Password: <input type="password" name="password" value="hello123"></p>
        <p><input type="submit" value="Login"></p>
    </form>

    <a href="login">Go to main login page</a>
</div>
</body>
</html>