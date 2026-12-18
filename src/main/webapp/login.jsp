<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
            position: relative;
            overflow: hidden;
        }

        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><radialGradient id="grad1" cx="50%" cy="50%" r="50%"><stop offset="0%" style="stop-color:rgba(255,255,255,0.1);stop-opacity:1" /><stop offset="100%" style="stop-color:rgba(255,255,255,0);stop-opacity:1" /></radialGradient></defs><circle cx="20" cy="20" r="2" fill="url(%23grad1)"/><circle cx="80" cy="40" r="3" fill="url(%23grad1)"/><circle cx="40" cy="80" r="2" fill="url(%23grad1)"/><circle cx="90" cy="90" r="1" fill="url(%23grad1)"/><circle cx="10" cy="60" r="2" fill="url(%23grad1)"/></svg>');
            animation: float 20s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            33% { transform: translateY(-20px) rotate(120deg); }
            66% { transform: translateY(20px) rotate(240deg); }
        }

        .login-container {
            background: white;
            border-radius: 24px;
            box-shadow: 0 32px 64px rgba(0,0,0,0.2);
            overflow: hidden;
            width: 100%;
            max-width: 900px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            min-height: 600px;
            position: relative;
            z-index: 1;
        }

        .login-visual {
            background: #f8f9fa;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 3rem;
            color: #2d3748;
            position: relative;
            overflow: hidden;
            border-right: 1px solid #e2e8f0;
        }

        .login-visual::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(190, 147, 197, 0.05) 0%, transparent 70%);
            animation: pulse 4s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); opacity: 0.5; }
            50% { transform: scale(1.1); opacity: 0.8; }
        }

        .visual-content {
            text-align: center;
            position: relative;
            z-index: 2;
        }

        .visual-icon {
            width: 120px;
            height: 120px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 2rem;
            font-size: 3rem;
            color: white;
            border: 2px solid rgba(255,255,255,0.3);
            box-shadow: 0 10px 30px rgba(190, 147, 197, 0.3);
        }

        .visual-title {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 1rem;
            color: #be93c5;
        }

        .visual-subtitle {
            font-size: 1.1rem;
            color: #4a5568;
            line-height: 1.6;
            opacity: 0.9;
        }

        .login-form-section {
            padding: 3rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: white;
        }

        .form-header {
            text-align: center;
            margin-bottom: 2.5rem;
        }

        .form-header h1 {
            font-size: 2.2rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 0.5rem;
        }

        .form-header p {
            color: #64748b;
            font-size: 1rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.75rem;
            font-weight: 600;
            color: #374151;
            font-size: 0.95rem;
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-size: 1.1rem;
            z-index: 2;
        }

        .form-group input {
            width: 100%;
            padding: 1rem 1rem 1rem 3rem;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            background: white;
            font-family: inherit;
        }

        .form-group input:focus {
            outline: none;
            border-color: #be93c5;
            background: white;
            box-shadow: 0 0 0 4px rgba(190, 147, 197, 0.1);
            transform: translateY(-1px);
        }

        .form-group input:focus + .input-icon {
            color: #be93c5;
        }

        .form-group.error input {
            border-color: #ef4444;
            background: #fef2f2;
        }

        .form-group.success input {
            border-color: #7bc6cc;
            background: #f0fdf4;
        }

        .error-message {
            color: #ef4444;
            font-size: 0.875rem;
            margin-top: 0.5rem;
            display: none;
            font-weight: 500;
        }

        .form-group.error .error-message {
            display: block;
        }

        .login-btn {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            margin: 1rem 0;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(190, 147, 197, 0.3);
        }

        .login-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.6s;
        }

        .login-btn:hover::before {
            left: 100%;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(190, 147, 197, 0.4);
        }

        .login-btn:active {
            transform: translateY(0);
        }

        .login-btn:disabled {
            opacity: 0.7;
            cursor: not-allowed;
            transform: none;
        }

        .divider {
            display: flex;
            align-items: center;
            margin: 1.5rem 0;
            color: #9ca3af;
            font-size: 0.9rem;
        }

        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: #e5e7eb;
        }

        .divider span {
            padding: 0 1rem;
        }

        .register-link {
            text-align: center;
            padding: 1.5rem 0;
            border-top: 1px solid #e5e7eb;
            margin-top: 1rem;
        }

        .register-link a {
            color: #be93c5;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            position: relative;
        }

        .register-link a::after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 0;
            height: 2px;
            background: #be93c5;
            transition: width 0.3s;
        }

        .register-link a:hover::after {
            width: 100%;
        }

        .back-home {
            position: absolute;
            top: 2rem;
            left: 2rem;
            color: white;
            text-decoration: none;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s;
            background: rgba(255,255,255,0.2);
            padding: 0.75rem 1rem;
            border-radius: 50px;
            backdrop-filter: blur(10px);
            z-index: 10;
            border: 1px solid rgba(255,255,255,0.3);
        }

        .back-home:hover {
            transform: translateX(-5px);
            background: rgba(255,255,255,0.3);
        }

        .success-alert {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            color: white;
            padding: 1rem;
            border-radius: 12px;
            margin-bottom: 1.5rem;
            text-align: center;
            font-weight: 500;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            box-shadow: 0 4px 15px rgba(190, 147, 197, 0.3);
        }

        @media (max-width: 768px) {
            .login-container {
                grid-template-columns: 1fr;
                max-width: 450px;
            }

            .login-visual {
                padding: 2rem;
                min-height: 200px;
                border-right: none;
                border-bottom: 1px solid #e2e8f0;
            }

            .visual-icon {
                width: 80px;
                height: 80px;
                font-size: 2rem;
                margin-bottom: 1rem;
            }

            .visual-title {
                font-size: 1.8rem;
            }

            .login-form-section {
                padding: 2rem;
            }

            .back-home {
                position: static;
                display: inline-flex;
                margin-bottom: 2rem;
                justify-content: center;
                width: 100%;
                color: #be93c5;
                background: rgba(190, 147, 197, 0.1);
                border: 1px solid rgba(190, 147, 197, 0.2);
            }
        }
    </style>
</head>
<body>
<a href="index.jsp" class="back-home">
    <i class="fas fa-arrow-left"></i>
    <span>Back to Home</span>
</a>

<div class="login-container">
    <div class="login-visual">
        <div class="visual-content">
            <div class="visual-icon">
                <i class="fas fa-home"></i>
            </div>
            <h2 class="visual-title">Welcome Back</h2>
            <p class="visual-subtitle">Access your account to continue shopping for premium home appliances and manage your orders.</p>
        </div>
    </div>

    <div class="login-form-section">
        <div class="form-header">
            <h1>Sign In</h1>
            <p>Enter your credentials to access your account</p>
        </div>

        <%
            String success = request.getParameter("success");
            if (success != null) {
        %>
        <div class="success-alert">
            <i class="fas fa-check-circle"></i>
            <%=success%>
        </div>
        <%
            }
        %>

        <form id="loginForm" method="post" action="user">
            <input type="hidden" name="action" value="login">

            <div class="form-group">
                <label for="username">Username or Email</label>
                <div class="input-wrapper">
                    <input type="text" id="username" name="username" required>
                    <i class="fas fa-user input-icon"></i>
                </div>
                <div class="error-message" id="usernameError">
                    <span></span>
                </div>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <div class="input-wrapper">
                    <input type="password" id="password" name="password" required>
                    <i class="fas fa-lock input-icon"></i>
                </div>
                <div class="error-message" id="passwordError">
                    <span></span>
                </div>
            </div>

            <button type="submit" class="login-btn" id="loginBtn">
                <i class="fas fa-sign-in-alt"></i>
                Sign In to Account
            </button>
        </form>

        <div class="divider">
            <span>New to HomeAppliances?</span>
        </div>

        <div class="register-link">
            <p>Don't have an account? <a href="register.jsp">Create your account</a></p>
        </div>
    </div>
</div>

<script>
    $(document).ready(function() {
        const urlParams = new URLSearchParams(window.location.search);
        const error = urlParams.get('error');

        if (error) {
            showError('username', decodeURIComponent(error));
        }

        $('#username, #password').on('input', function() {
            clearError($(this).attr('id'));
        });

        $('#username').on('blur', validateUsername);
        $('#password').on('blur', validatePassword);
    });

    $('#loginForm').on('submit', function(e) {
        e.preventDefault();

        clearAllErrors();

        let isValid = true;

        if (!validateUsername()) isValid = false;
        if (!validatePassword()) isValid = false;

        if (isValid) {
            $('#loginBtn').html('<i class="fas fa-spinner fa-spin"></i> Signing In...').prop('disabled', true);

            setTimeout(() => {
                this.submit();
            }, 800);
        }
    });

    function validateUsername() {
        const username = $('#username').val().trim();

        if (username.length === 0) {
            showError('username', 'Username or email is required');
            return false;
        }

        if (username.length < 3) {
            showError('username', 'Username must be at least 3 characters');
            return false;
        }

        if (username.includes('@')) {
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(username)) {
                showError('username', 'Please enter a valid email address');
                return false;
            }
        }

        clearError('username');
        return true;
    }

    function validatePassword() {
        const password = $('#password').val();

        if (password.length === 0) {
            showError('password', 'Password is required');
            return false;
        }

        if (password.length < 6) {
            showError('password', 'Password must be at least 6 characters');
            return false;
        }

        clearError('password');
        return true;
    }

    function showError(field, message) {
        const formGroup = $('#' + field).closest('.form-group');
        formGroup.addClass('error');
        formGroup.find('.error-message span').text(message);
    }

    function clearError(field) {
        const formGroup = $('#' + field).closest('.form-group');
        formGroup.removeClass('error success');
    }

    function clearAllErrors() {
        $('.form-group').removeClass('error success');
    }
</script>
</body>
</html>