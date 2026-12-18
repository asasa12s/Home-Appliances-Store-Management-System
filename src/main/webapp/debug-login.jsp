<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.security.MessageDigest" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login Debug - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            padding: 2rem;
            color: #2d3748;
        }

        .debug-container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            position: relative;
            overflow: hidden;
        }

        .debug-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        h2 {
            color: #2d3748;
            margin-bottom: 2rem;
            font-size: 2rem;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-align: center;
        }

        .debug-info {
            background: #f8fafc;
            padding: 1.5rem;
            border-radius: 12px;
            margin-bottom: 2rem;
            border: 2px solid #e2e8f0;
        }

        .debug-info p {
            margin-bottom: 1rem;
            line-height: 1.6;
        }

        .debug-info strong {
            color: #7a5d91;
        }

        .hash-result {
            background: linear-gradient(135deg, #f8fafc, #edf2f7);
            padding: 1rem;
            border-radius: 8px;
            border-left: 4px solid #7a5d91;
            margin: 1rem 0;
            font-family: monospace;
            font-size: 0.9rem;
            word-break: break-all;
        }

        .test-form {
            background: #f8fafc;
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.5rem;
        }

        .form-group input[type="text"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 1rem;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s;
        }

        .form-group input[type="text"]:focus,
        .form-group input[type="password"]:focus {
            outline: none;
            border-color: #7a5d91;
            box-shadow: 0 0 0 3px rgba(122, 93, 145, 0.1);
        }

        .submit-btn {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            width: 100%;
            position: relative;
            overflow: hidden;
        }

        .submit-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
            opacity: 0;
            transition: opacity 0.3s;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(122, 93, 145, 0.3);
        }

        .submit-btn:hover::before {
            opacity: 1;
        }

        .submit-btn span {
            position: relative;
            z-index: 1;
        }

        .credentials-box {
            background: linear-gradient(135deg, #f8fafc, #edf2f7);
            padding: 1.5rem;
            border-radius: 12px;
            border: 2px dashed #be93c5;
        }

        .credentials-box h3 {
            color: #7a5d91;
            margin-bottom: 1rem;
            font-size: 1.3rem;
        }

        .credential-item {
            display: flex;
            align-items: center;
            margin-bottom: 0.75rem;
            padding: 0.75rem;
            background: white;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
        }

        .credential-item strong {
            color: #7a5d91;
            width: 120px;
        }

        .credential-item code {
            background: #f8fafc;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            font-family: monospace;
            flex: 1;
            color: #2d3748;
        }

        .note {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            color: #856404;
            padding: 1rem;
            border-radius: 8px;
            margin-top: 2rem;
            font-size: 0.9rem;
        }

        @media (max-width: 768px) {
            body {
                padding: 1rem;
            }

            .debug-container {
                padding: 1.5rem;
            }

            h2 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
<div class="debug-container">
    <h2>🔧 Login Debug Page</h2>

    <div class="debug-info">
        <p><strong>Password Hashing Test:</strong></p>
        <%
            // Test password hashing
            String testPassword = "hello123";
            try {
                MessageDigest md = MessageDigest.getInstance("SHA-256");
                byte[] hash = md.digest(testPassword.getBytes());
                StringBuilder sb = new StringBuilder();
                for (byte b : hash) {
                    sb.append(String.format("%02x", b));
                }
                String hashedPassword = sb.toString();
                out.println("<p>Test password '<strong>hello123</strong>' hashes to:</p>");
                out.println("<div class='hash-result'>" + hashedPassword + "</div>");
            } catch (Exception e) {
                out.println("<p>❌ Error hashing password: " + e.getMessage() + "</p>");
            }
        %>
    </div>

    <div class="test-form">
        <form action="user" method="post">
            <input type="hidden" name="action" value="login">

            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" value="admin">
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" value="hello123">
            </div>

            <button type="submit" class="submit-btn">
                <span>🔐 Test Login</span>
            </button>
        </form>
    </div>

    <div class="credentials-box">
        <h3>📋 Test Credentials</h3>
        <div class="credential-item">
            <strong>Username:</strong>
            <code>admin</code>
        </div>
        <div class="credential-item">
            <strong>Password:</strong>
            <code>hello123</code>
        </div>
        <div class="credential-item">
            <strong>Password Hash:</strong>
            <%
                try {
                    MessageDigest md = MessageDigest.getInstance("SHA-256");
                    byte[] hash = md.digest(testPassword.getBytes());
                    StringBuilder sb = new StringBuilder();
                    for (byte b : hash) {
                        sb.append(String.format("%02x", b));
                    }
                    String hashedPassword = sb.toString();
                    out.println("<code>" + hashedPassword + "</code>");
                } catch (Exception e) {
                    out.println("<code>Error generating hash</code>");
                }
            %>
        </div>
    </div>

    <div class="note">
        <strong>💡 Note:</strong> This page is for debugging purposes only. It should be removed or disabled in production environments.
    </div>
</div>
</body>
</html>