<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://code.jquery.com/ui/1.13.1/jquery-ui.min.js"></script>
    <link rel="stylesheet" href="https://code.jquery.com/ui/1.13.1/themes/base/jquery-ui.css">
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
            overflow-x: hidden;
        }

        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><radialGradient id="grad1" cx="50%" cy="50%" r="50%"><stop offset="0%" style="stop-color:rgba(255,255,255,0.1);stop-opacity:1" /><stop offset="100%" style="stop-color:rgba(255,255,255,0);stop-opacity:1" /></radialGradient></defs><circle cx="20" cy="20" r="2" fill="url(%23grad1)"/><circle cx="80" cy="40" r="3" fill="url(%23grad1)"/><circle cx="40" cy="80" r="2" fill="url(%23grad1)"/><circle cx="90" cy="90" r="1" fill="url(%23grad1)"/><circle cx="10" cy="60" r="2" fill="url(%23grad1)"/></svg>');
            animation: float 25s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            33% { transform: translateY(-30px) rotate(120deg); }
            66% { transform: translateY(30px) rotate(240deg); }
        }

        .register-container {
            background: white;
            border-radius: 24px;
            box-shadow: 0 32px 64px rgba(0,0,0,0.2);
            overflow: hidden;
            width: 100%;
            max-width: 1100px;
            display: grid;
            grid-template-columns: 1fr 1.2fr;
            min-height: 750px;
            position: relative;
            z-index: 1;
        }

        .register-visual {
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

        .register-visual::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(190, 147, 197, 0.05) 0%, transparent 70%);
            animation: pulse 6s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1) rotate(0deg); opacity: 0.5; }
            50% { transform: scale(1.2) rotate(180deg); opacity: 0.8; }
        }

        .visual-content {
            text-align: center;
            position: relative;
            z-index: 2;
        }

        .visual-icon {
            width: 140px;
            height: 140px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 2rem;
            font-size: 3.5rem;
            color: white;
            border: 3px solid rgba(255,255,255,0.3);
            box-shadow: 0 10px 30px rgba(190, 147, 197, 0.3);
            animation: iconFloat 4s ease-in-out infinite;
        }

        @keyframes iconFloat {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }

        .visual-title {
            font-size: 2.8rem;
            font-weight: 800;
            margin-bottom: 1rem;
            color: #be93c5;
        }

        .visual-subtitle {
            font-size: 1.2rem;
            color: #4a5568;
            opacity: 0.9;
            line-height: 1.6;
            margin-bottom: 2rem;
        }

        .visual-features {
            list-style: none;
            text-align: left;
        }

        .visual-features li {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1rem;
            font-size: 1rem;
            color: #4a5568;
        }

        .visual-features i {
            width: 20px;
            text-align: center;
            color: #be93c5;
        }

        .register-form-section {
            padding: 3rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
            overflow-y: auto;
            background: white;
        }

        .form-header {
            text-align: center;
            margin-bottom: 2rem;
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

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .form-group {
            position: relative;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
            margin-bottom: 1.5rem;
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

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 1rem 1rem 1rem 3rem;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            background: white;
            font-family: inherit;
            appearance: none;
            -webkit-appearance: none;
            -moz-appearance: none;
            cursor: pointer;
        }

        .form-group select {
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%239ca3af' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 1rem center;
            background-size: 16px 16px;
            padding-right: 2.5rem;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #be93c5;
            background: white;
            box-shadow: 0 0 0 4px rgba(190, 147, 197, 0.1);
            transform: translateY(-1px);
        }

        .form-group input:focus + .input-icon,
        .form-group select:focus + .input-icon {
            color: #be93c5;
        }

        .form-group.error input,
        .form-group.error select {
            border-color: #ef4444;
            background: #fef2f2;
        }

        .form-group.success input,
        .form-group.success select {
            border-color: #7bc6cc;
            background: #f0fdf4;
        }

        .error-message, .success-message {
            font-size: 0.875rem;
            margin-top: 0.5rem;
            display: none;
            font-weight: 500;
        }

        .error-message {
            color: #ef4444;
        }

        .success-message {
            color: #7bc6cc;
        }

        .form-group.error .error-message {
            display: block;
        }

        .form-group.success .success-message {
            display: block;
        }

        .password-strength {
            margin-top: 0.75rem;
            display: none;
        }

        .strength-bar {
            height: 6px;
            background: #e5e7eb;
            border-radius: 3px;
            overflow: hidden;
            margin-bottom: 0.5rem;
        }

        .strength-fill {
            height: 100%;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            border-radius: 3px;
        }

        .strength-text {
            font-size: 0.85rem;
            font-weight: 600;
        }

        /* Profile Picture Upload */
        .profile-picture-container {
            text-align: center;
            margin-bottom: 1.5rem;
        }

        .profile-preview {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: #f8f9fa;
            margin: 0 auto 1rem;
            border: 3px solid #e5e7eb;
            overflow: hidden;
            position: relative;
            cursor: pointer;
            transition: all 0.3s;
        }

        .profile-preview:hover {
            border-color: #be93c5;
            transform: scale(1.05);
        }

        .profile-preview img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: none;
        }

        .profile-placeholder {
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            color: #9ca3af;
        }

        .profile-placeholder i {
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
        }

        .profile-upload-btn {
            display: inline-block;
            padding: 0.75rem 1.5rem;
            background: #f8f9fa;
            border: 2px solid #e5e7eb;
            border-radius: 8px;
            color: #374151;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .profile-upload-btn:hover {
            background: #be93c5;
            border-color: #be93c5;
            color: white;
        }

        #profilePicture {
            display: none;
        }

        /* Improved Calendar Styling */
        .ui-datepicker {
            background: white;
            border: 2px solid #e5e7eb;
            border-radius: 16px;
            padding: 1rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
            font-family: 'Inter', sans-serif;
            width: 320px;
            z-index: 9999 !important;
            animation: calendarSlide 0.3s ease-out;
        }

        @keyframes calendarSlide {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .ui-datepicker-header {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            color: white;
            border: none;
            border-radius: 12px;
            padding: 1rem;
            margin-bottom: 1rem;
            position: relative;
        }

        .ui-datepicker-title {
            font-weight: 700;
            font-size: 1.1rem;
            text-align: center;
        }

        .ui-datepicker-prev, .ui-datepicker-next {
            cursor: pointer;
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            transition: all 0.3s;
            background: rgba(255,255,255,0.1);
        }

        .ui-datepicker-prev {
            left: 1rem;
        }

        .ui-datepicker-next {
            right: 1rem;
        }

        .ui-datepicker-prev:hover, .ui-datepicker-next:hover {
            background: rgba(255,255,255,0.2);
            transform: translateY(-50%) scale(1.1);
        }

        .ui-datepicker-prev span, .ui-datepicker-next span {
            display: none;
        }

        .ui-datepicker-prev:before {
            content: "‹";
            font-size: 1.5rem;
            color: white;
            font-weight: bold;
        }

        .ui-datepicker-next:before {
            content: "›";
            font-size: 1.5rem;
            color: white;
            font-weight: bold;
        }

        .ui-datepicker-calendar {
            width: 100%;
            border-collapse: separate;
            border-spacing: 4px;
        }

        .ui-datepicker-calendar th {
            color: #be93c5;
            font-weight: 700;
            padding: 0.75rem;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .ui-datepicker-calendar td {
            border-radius: 8px;
            overflow: hidden;
            transition: all 0.2s;
        }

        .ui-datepicker-calendar td:hover {
            background: #f8f9fa;
        }

        .ui-datepicker-calendar td a {
            text-align: center;
            padding: 0.75rem;
            display: block;
            transition: all 0.3s;
            border-radius: 8px;
            color: #374151;
            font-weight: 500;
            text-decoration: none;
            border: 2px solid transparent;
        }

        .ui-datepicker-calendar td a:hover {
            background: #be93c5;
            color: white;
            transform: scale(1.05);
            box-shadow: 0 4px 12px rgba(190, 147, 197, 0.3);
        }

        .ui-datepicker-calendar .ui-state-active {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            color: white;
            border: 2px solid #be93c5;
            box-shadow: 0 4px 12px rgba(190, 147, 197, 0.3);
            font-weight: 600;
        }

        .ui-datepicker-calendar .ui-datepicker-today a {
            background: rgba(190, 147, 197, 0.1);
            border: 2px solid #be93c5;
            color: #be93c5;
            font-weight: 600;
        }

        .ui-datepicker-calendar .ui-datepicker-unselectable {
            opacity: 0.4;
            cursor: not-allowed;
        }

        .ui-datepicker-calendar .ui-datepicker-unselectable a:hover {
            background: transparent;
            color: #9ca3af;
            transform: none;
            box-shadow: none;
        }

        .ui-datepicker-buttonpane {
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px solid #e5e7eb;
        }

        .ui-datepicker-close {
            background: #be93c5;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .ui-datepicker-close:hover {
            background: #9aabc6;
            transform: translateY(-2px);
        }

        /* Terms and Conditions */
        .terms-group {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin: 1.5rem 0;
        }

        .terms-group input[type="checkbox"] {
            width: 20px;
            height: 20px;
            accent-color: #be93c5;
        }

        .terms-group label {
            margin-bottom: 0;
            font-size: 0.95rem;
            color: #4b5563;
        }

        .terms-group a {
            color: #be93c5;
            text-decoration: none;
            font-weight: 600;
        }

        .terms-group a:hover {
            text-decoration: underline;
        }

        .register-btn {
            width: 100%;
            padding: 1.2rem;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            margin: 1.5rem 0;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(190, 147, 197, 0.3);
        }

        .register-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.6s;
        }

        .register-btn:hover::before {
            left: 100%;
        }

        .register-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(190, 147, 197, 0.4);
        }

        .register-btn:disabled {
            opacity: 0.7;
            cursor: not-allowed;
            transform: none;
        }

        .login-link {
            text-align: center;
            padding: 1.5rem 0;
            border-top: 1px solid #e5e7eb;
            margin-top: 1rem;
        }

        .login-link a {
            color: #be93c5;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            position: relative;
        }

        .login-link a::after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 0;
            height: 2px;
            background: #be93c5;
            transition: width 0.3s;
        }

        .login-link a:hover::after {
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

        @media (max-width: 768px) {
            .register-container {
                grid-template-columns: 1fr;
                max-width: 500px;
            }

            .register-visual {
                padding: 2rem;
                min-height: 250px;
                border-right: none;
                border-bottom: 1px solid #e2e8f0;
            }

            .visual-icon {
                width: 100px;
                height: 100px;
                font-size: 2.5rem;
                margin-bottom: 1rem;
            }

            .visual-title {
                font-size: 2rem;
            }

            .register-form-section {
                padding: 2rem;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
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

            .ui-datepicker {
                width: 280px;
                left: 50% !important;
                transform: translateX(-50%);
            }
        }
    </style>
</head>
<body>
<a href="index.jsp" class="back-home">
    <i class="fas fa-arrow-left"></i>
    <span>Back to Home</span>
</a>

<div class="register-container">
    <div class="register-visual">
        <div class="visual-content">
            <div class="visual-icon">
                <i class="fas fa-user-plus"></i>
            </div>
            <h2 class="visual-title">Join Us Today</h2>
            <p class="visual-subtitle">Create your account and unlock exclusive benefits</p>
            <ul class="visual-features">
                <li><i class="fas fa-check"></i> Exclusive member discounts</li>
                <li><i class="fas fa-check"></i> Order tracking & history</li>
                <li><i class="fas fa-check"></i> Priority customer support</li>
                <li><i class="fas fa-check"></i> Early access to new products</li>
            </ul>
        </div>
    </div>

    <div class="register-form-section">
        <div class="form-header">
            <h1>Create Account</h1>
            <p>Fill in your details to get started</p>
        </div>

        <!-- Profile Picture Upload -->
        <div class="profile-picture-container">
            <div class="profile-preview" id="profilePreview">
                <div class="profile-placeholder">
                    <i class="fas fa-user-circle"></i>
                    <span>Upload Photo</span>
                </div>
                <img id="profileImage" src="" alt="Profile Preview">
            </div>
            <input type="file" id="profilePicture" name="profilePicture" accept="image/*">
            <label for="profilePicture" class="profile-upload-btn">
                <i class="fas fa-upload"></i> Choose Profile Picture
            </label>
            <div class="error-message" id="profilePictureError">
                <span></span>
            </div>
        </div>

        <form id="registerForm" method="post" action="user" enctype="multipart/form-data">
            <input type="hidden" name="action" value="register">

            <div class="form-row">
                <div class="form-group">
                    <label for="fullname">Full Name</label>
                    <div class="input-wrapper">
                        <input type="text" id="fullname" name="fullname" required>
                        <i class="fas fa-user input-icon"></i>
                    </div>
                    <div class="error-message" id="fullnameError">
                        <span></span>
                    </div>
                    <div class="success-message" id="fullnameSuccess">
                        <span></span>
                    </div>
                </div>

                <div class="form-group">
                    <label for="username">Username</label>
                    <div class="input-wrapper">
                        <input type="text" id="username" name="username" required>
                        <i class="fas fa-at input-icon"></i>
                    </div>
                    <div class="error-message" id="usernameError">
                        <span></span>
                    </div>
                    <div class="success-message" id="usernameSuccess">
                        <span></span>
                    </div>
                </div>
            </div>

            <div class="form-group full-width">
                <label for="email">Email Address</label>
                <div class="input-wrapper">
                    <input type="email" id="email" name="email" required>
                    <i class="fas fa-envelope input-icon"></i>
                </div>
                <div class="error-message" id="emailError">
                    <span></span>
                </div>
                <div class="success-message" id="emailSuccess">
                    <span></span>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="phone">Phone Number</label>
                    <div class="input-wrapper">
                        <input type="tel" id="phone" name="phone" required>
                        <i class="fas fa-phone input-icon"></i>
                    </div>
                    <div class="error-message" id="phoneError">
                        <span></span>
                    </div>
                    <div class="success-message" id="phoneSuccess">
                        <span></span>
                    </div>
                </div>

                <div class="form-group">
                    <label for="gender">Gender</label>
                    <div class="input-wrapper">
                        <select id="gender" name="gender" required>
                            <option value="" disabled selected>Select Gender</option>
                            <option value="male">Male</option>
                            <option value="female">Female</option>
                            <option value="other">Other</option>
                            <option value="prefer-not-to-say">Prefer not to say</option>
                        </select>
                        <i class="fas fa-venus-mars input-icon"></i>
                    </div>
                    <div class="error-message" id="genderError">
                        <span></span>
                    </div>
                </div>
            </div>

            <!-- Date of Birth - Improved Calendar Picker -->
            <div class="form-group full-width">
                <label for="dateOfBirth">Date of Birth</label>
                <div class="input-wrapper">
                    <input type="text" id="dateOfBirth" name="dateOfBirth" required readonly placeholder="Click to select date">
                    <i class="fas fa-calendar-alt input-icon"></i>
                </div>
                <div class="error-message" id="dateOfBirthError">
                    <span></span>
                </div>
                <div class="success-message" id="dateOfBirthSuccess">
                    <span></span>
                </div>
            </div>

            <div class="form-group full-width">
                <label for="password">Password</label>
                <div class="input-wrapper">
                    <input type="password" id="password" name="password" required>
                    <i class="fas fa-lock input-icon"></i>
                </div>
                <div class="password-strength" id="passwordStrength">
                    <div class="strength-bar">
                        <div class="strength-fill" id="strengthFill"></div>
                    </div>
                    <div class="strength-text" id="strengthText"></div>
                </div>
                <div class="error-message" id="passwordError">
                    <span></span>
                </div>
                <div class="success-message" id="passwordSuccess">
                    <span></span>
                </div>
            </div>

            <div class="form-group full-width">
                <label for="confirmPassword">Confirm Password</label>
                <div class="input-wrapper">
                    <input type="password" id="confirmPassword" name="confirmPassword" required>
                    <i class="fas fa-lock input-icon"></i>
                </div>
                <div class="error-message" id="confirmPasswordError">
                    <span></span>
                </div>
                <div class="success-message" id="confirmPasswordSuccess">
                    <span></span>
                </div>
            </div>

            <!-- Terms and Conditions -->
            <div class="terms-group">
                <input type="checkbox" id="terms" name="terms" required>
                <label for="terms">
                    I agree to the <a href="terms.jsp" target="_blank">Terms and Conditions</a> and <a href="privacy.jsp" target="_blank">Privacy Policy</a>
                </label>
            </div>
            <div class="error-message" id="termsError">
                <span></span>
            </div>

            <button type="submit" class="register-btn" id="registerBtn">
                <i class="fas fa-user-plus"></i>
                Create My Account
            </button>
        </form>

        <div class="login-link">
            <p>Already have an account? <a href="login.jsp">Sign in here</a></p>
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

        // Initialize Enhanced Date Picker
        $("#dateOfBirth").datepicker({
            dateFormat: "yy-mm-dd",
            changeMonth: true,
            changeYear: true,
            yearRange: "1900:2026", // Extended to 2026
            maxDate: "-13Y", // Must be at least 13 years old
            showButtonPanel: true,
            showOtherMonths: true,
            selectOtherMonths: true,
            numberOfMonths: 1,
            beforeShow: function(input, inst) {
                setTimeout(function() {
                    inst.dpDiv.css({
                        'z-index': 9999,
                        'border-radius': '16px',
                        'box-shadow': '0 20px 40px rgba(0,0,0,0.15)',
                        'animation': 'calendarSlide 0.3s ease-out'
                    });
                }, 0);
            },
            onClose: function(dateText, inst) {
                if (dateText) {
                    showSuccess('dateOfBirth', 'Date selected: ' + formatDate(dateText));
                }
            }
        });

        // Format date for display
        function formatDate(dateString) {
            const date = new Date(dateString);
            return date.toLocaleDateString('en-US', {
                year: 'numeric',
                month: 'long',
                day: 'numeric'
            });
        }

        // Profile picture preview
        $('#profilePicture').on('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    $('#profileImage').attr('src', e.target.result).show();
                    $('.profile-placeholder').hide();
                }
                reader.readAsDataURL(file);
                clearError('profilePicture');
            }
        });

        $('#profilePreview').on('click', function() {
            $('#profilePicture').click();
        });

        // Gender dropdown change
        $('#gender').on('change', function() {
            clearError('gender');
            if ($(this).val()) {
                showSuccess('gender', 'Gender selected');
            }
        });

        // Form validation events
        $('#fullname').on('blur', validateFullName).on('input', () => clearError('fullname'));
        $('#username').on('blur', validateUsername).on('input', () => clearError('username'));
        $('#email').on('blur', validateEmail).on('input', () => clearError('email'));
        $('#phone').on('blur', validatePhone).on('input', () => clearError('phone'));
        $('#password').on('input', function() {
            checkPasswordStrength();
            if ($(this).val().length > 0) validatePassword();
        });
        $('#confirmPassword').on('blur', validateConfirmPassword).on('input', () => clearError('confirmPassword'));
        $('#terms').on('change', () => clearError('terms'));
    });

    $('#registerForm').on('submit', function(e) {
        e.preventDefault();

        clearAllErrors();

        let isValid = true;

        if (!validateProfilePicture()) isValid = false;
        if (!validateFullName()) isValid = false;
        if (!validateUsername()) isValid = false;
        if (!validateEmail()) isValid = false;
        if (!validatePhone()) isValid = false;
        if (!validateGender()) isValid = false;
        if (!validateDateOfBirth()) isValid = false;
        if (!validatePassword()) isValid = false;
        if (!validateConfirmPassword()) isValid = false;
        if (!validateTerms()) isValid = false;

        if (isValid) {
            $('#registerBtn').html('<i class="fas fa-spinner fa-spin"></i> Creating Account...').prop('disabled', true);

            setTimeout(() => {
                this.submit();
            }, 1000);
        }
    });

    function validateProfilePicture() {
        const fileInput = $('#profilePicture')[0];
        if (fileInput.files.length === 0) {
            showSuccess('profilePicture', 'Default profile picture will be used');
            return true; // Profile picture is optional
        }

        const file = fileInput.files[0];
        const maxSize = 5 * 1024 * 1024; // 5MB

        if (!file.type.match('image.*')) {
            showError('profilePicture', 'Please upload an image file');
            return false;
        }

        if (file.size > maxSize) {
            showError('profilePicture', 'Image size should be less than 5MB');
            return false;
        }

        return true;
    }

    function validateFullName() {
        const fullname = $('#fullname').val().trim();

        if (fullname.length === 0) {
            showError('fullname', 'Full name is required');
            return false;
        }

        if (fullname.length < 2) {
            showError('fullname', 'Full name must be at least 2 characters');
            return false;
        }

        if (!/^[a-zA-Z\s]+$/.test(fullname)) {
            showError('fullname', 'Full name can only contain letters and spaces');
            return false;
        }

        showSuccess('fullname', 'Looks good!');
        return true;
    }

    function validateUsername() {
        const username = $('#username').val().trim();

        if (username.length === 0) {
            showError('username', 'Username is required');
            return false;
        }

        if (username.length < 3) {
            showError('username', 'Username must be at least 3 characters');
            return false;
        }

        if (!/^[a-zA-Z0-9_]+$/.test(username)) {
            showError('username', 'Username can only contain letters, numbers, and underscores');
            return false;
        }

        showSuccess('username', 'Username is available!');
        return true;
    }

    function validateEmail() {
        const email = $('#email').val().trim();
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (email.length === 0) {
            showError('email', 'Email address is required');
            return false;
        }

        if (!emailRegex.test(email)) {
            showError('email', 'Please enter a valid email address');
            return false;
        }

        showSuccess('email', 'Valid email address!');
        return true;
    }

    function validatePhone() {
        const phone = $('#phone').val().trim();
        const phoneRegex = /^[\+]?[0-9\s\-\(\)]{10,15}$/;

        if (phone.length === 0) {
            showError('phone', 'Phone number is required');
            return false;
        }

        if (!phoneRegex.test(phone)) {
            showError('phone', 'Please enter a valid phone number');
            return false;
        }

        showSuccess('phone', 'Valid phone number!');
        return true;
    }

    function validateGender() {
        const gender = $('#gender').val();

        if (!gender) {
            showError('gender', 'Please select your gender');
            return false;
        }

        return true;
    }

    function validateDateOfBirth() {
        const dateOfBirth = $('#dateOfBirth').val();

        if (!dateOfBirth) {
            showError('dateOfBirth', 'Please select your date of birth');
            return false;
        }

        // Validate age (must be at least 13 years old)
        const birthDate = new Date(dateOfBirth);
        const today = new Date();
        let age = today.getFullYear() - birthDate.getFullYear();
        const monthDiff = today.getMonth() - birthDate.getMonth();

        if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < birthDate.getDate())) {
            age--;
        }

        if (age < 13) {
            showError('dateOfBirth', 'You must be at least 13 years old to register');
            return false;
        }

        if (age > 120) {
            showError('dateOfBirth', 'Please enter a valid date of birth');
            return false;
        }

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

        showSuccess('password', 'Strong password!');
        return true;
    }

    function validateConfirmPassword() {
        const password = $('#password').val();
        const confirmPassword = $('#confirmPassword').val();

        if (confirmPassword.length === 0) {
            showError('confirmPassword', 'Please confirm your password');
            return false;
        }

        if (password !== confirmPassword) {
            showError('confirmPassword', 'Passwords do not match');
            return false;
        }

        showSuccess('confirmPassword', 'Passwords match!');
        return true;
    }

    function validateTerms() {
        const terms = $('#terms').prop('checked');

        if (!terms) {
            showError('terms', 'You must accept the Terms and Conditions');
            return false;
        }

        return true;
    }

    function checkPasswordStrength() {
        const password = $('#password').val();
        const strengthBar = $('#passwordStrength');
        const strengthFill = $('#strengthFill');
        const strengthText = $('#strengthText');

        if (password.length === 0) {
            strengthBar.hide();
            return;
        }

        strengthBar.show();

        let score = 0;

        if (password.length >= 6) score += 1;
        if (password.length >= 8) score += 1;
        if (/[a-z]/.test(password)) score += 1;
        if (/[A-Z]/.test(password)) score += 1;
        if (/\d/.test(password)) score += 1;
        if (/[^a-zA-Z\d]/.test(password)) score += 1;

        if (score < 3) {
            strengthFill.css({
                'width': '33%',
                'background': '#ef4444'
            });
            strengthText.text('Weak');
            strengthText.css('color', '#ef4444');
        } else if (score < 5) {
            strengthFill.css({
                'width': '66%',
                'background': '#f59e0b'
            });
            strengthText.text('Medium');
            strengthText.css('color', '#f59e0b');
        } else {
            strengthFill.css({
                'width': '100%',
                'background': '#7bc6cc'
            });
            strengthText.text('Strong');
            strengthText.css('color', '#7bc6cc');
        }
    }

    function showError(field, message) {
        const formGroup = $('#' + field).closest('.form-group, .profile-picture-container, .terms-group').parent().is('.terms-group') ?
            $('#' + field).closest('.terms-group') :
            $('#' + field).closest('.form-group, .profile-picture-container');

        formGroup.removeClass('success').addClass('error');
        $('#' + field + 'Error span').text(message);
    }

    function showSuccess(field, message) {
        const formGroup = $('#' + field).closest('.form-group, .profile-picture-container');
        formGroup.removeClass('error').addClass('success');
        $('#' + field + 'Success span').text(message);
    }

    function clearError(field) {
        const formGroup = $('#' + field).closest('.form-group, .profile-picture-container, .terms-group').parent().is('.terms-group') ?
            $('#' + field).closest('.terms-group') :
            $('#' + field).closest('.form-group, .profile-picture-container');
        formGroup.removeClass('error success');
    }

    function clearAllErrors() {
        $('.form-group, .profile-picture-container, .terms-group').removeClass('error success');
    }
</script>
</body>
</html>