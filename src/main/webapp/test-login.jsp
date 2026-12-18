<!DOCTYPE html>
<html>
<head>
    <title>Direct Login Test - HomeAppliances</title>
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

        .login-test-container {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(122, 93, 145, 0.15);
            max-width: 400px;
            width: 100%;
            position: relative;
            overflow: hidden;
        }

        .login-test-container::before {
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
            margin-top: 1.5rem;
        }

        p {
            margin: 1rem 0;
        }

        label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: #2d3748;
        }

        input[type="text"] {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s;
            background: #f8fafc;
        }

        input[type="text"]:focus {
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

        .test-info {
            background: #f8fafc;
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            margin-top: 1.5rem;
            font-size: 0.9rem;
            color: #718096;
        }

        .test-info p {
            margin: 0.5rem 0;
        }

        @media (max-width: 480px) {
            .login-test-container {
                padding: 1.5rem;
            }

            h2 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
<div class="login-test-container">
    <h2>Direct Login Test</h2>

    <form action="user" method="post">
        <input type="hidden" name="action" value="login">

        <div>
            <label for="username">Username:</label>
            <input type="text" name="username" id="username" value="admin">
        </div>

        <div>
            <label for="password">Password:</label>
            <input type="text" name="password" id="password" value="admin123">
        </div>

        <input type="submit" value="Login">
    </form>

    <div class="test-info">
        <p><strong>Test Credentials:</strong></p>
        <p>Username: admin</p>
        <p>Password: admin123</p>
    </div>
</div>
</body>
</html>