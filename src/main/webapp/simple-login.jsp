<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Simple Login - HomeAppliances</title>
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

        .simple-container {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(122, 93, 145, 0.15);
            max-width: 400px;
            width: 100%;
            position: relative;
            overflow: hidden;
        }

        .simple-container::before {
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
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-align: center;
        }

        form {
            margin: 1.5rem 0;
        }

        p {
            margin: 1rem 0;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s;
            background: #f8fafc;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            outline: none;
            border-color: #7a5d91;
            box-shadow: 0 0 0 3px rgba(122, 93, 145, 0.1);
            background: white;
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
            margin-top: 1rem;
            width: 100%;
        }

        input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(122, 93, 145, 0.3);
        }

        a {
            display: inline-block;
            margin-top: 1rem;
            color: #7a5d91;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            text-align: center;
            width: 100%;
        }

        a:hover {
            background: linear-gradient(135deg, rgba(122, 93, 145, 0.1) 0%, rgba(92, 122, 163, 0.1) 100%);
            text-decoration: underline;
        }

        .demo-info {
            background: linear-gradient(135deg, #e0e7ff 0%, #dbeafe 100%);
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #c7d2fe;
            margin-top: 1.5rem;
            font-size: 0.9rem;
        }

        .demo-info p {
            margin: 0.5rem 0;
        }

        @media (max-width: 480px) {
            .simple-container {
                padding: 1.5rem;
            }

            h2 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
<div class="simple-container">
    <h2>Simple Login</h2>

    <form action="user" method="post">
        <input type="hidden" name="action" value="login">

        <p>Username: <input type="text" name="username" value="salmaadmin"></p>
        <p>Password: <input type="password" name="password" value="1234"></p>
        <p><input type="submit" value="Login"></p>
    </form>

    <a href="status.jsp">Check Login Status</a>

    <div class="demo-info">
        <p><strong>Demo Credentials:</strong></p>
        <p>Username: salmaadmin</p>
        <p>Password: 1234</p>
    </div>
</div>
</body>
</html>