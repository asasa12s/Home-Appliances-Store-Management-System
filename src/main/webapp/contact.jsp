<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            line-height: 1.6;
            color: #2d3748;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
        }

        .header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
        }
        .nav {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
        }
        .logo {
            font-size: 1.8rem;
            font-weight: 700;
            color: white;
            text-decoration: none;
        }
        .nav-menu {
            display: flex;
            list-style: none;
            gap: 2rem;
        }
        .nav-menu a {
            text-decoration: none;
            color: rgba(255,255,255,0.9);
            font-weight: 500;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            transition: all 0.3s;
        }
        .nav-menu a:hover,
        .nav-menu a.active {
            color: white;
            background: rgba(255,255,255,0.15);
        }
        .nav-actions {
            display: flex;
            gap: 1rem;
            align-items: center;
        }
        .btn {
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            border: none;
            cursor: pointer;
        }

        /* Login button: White outline */
        .btn-outline {
            border: 2px solid white;
            color: white;
            background: transparent;
        }
        .btn-outline:hover {
            background: rgba(255,255,255,0.1);
        }

        /* Register button: White background with purple text */
        .btn-primary {
            background: white;
            color: #7a5d91;
        }
        .btn-primary:hover {
            background: #f0f0f0;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .main {
            padding: 6rem 2rem 3rem;
        }
        .container {
            max-width: 1000px;
            margin: 0 auto;
        }
        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 3rem;
            color: #2d3748;
            text-align: center;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .contact-info {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-bottom: 3rem;
        }
        .contact-card {
            background: white;
            padding: 2.5rem 2rem;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .contact-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .contact-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(190, 147, 197, 0.15);
        }

        .contact-icon {
            font-size: 2.5rem;
            margin-bottom: 1.5rem;
            color: #7a5d91;
        }
        .contact-card h3 {
            margin-bottom: 0.75rem;
            color: #2d3748;
            font-size: 1.3rem;
        }
        .contact-card p {
            color: #718096;
            line-height: 1.7;
        }

        .contact-form {
            background: white;
            padding: 2.5rem;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            position: relative;
            overflow: hidden;
        }

        .contact-form::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .form-title {
            text-align: center;
            margin-bottom: 2.5rem;
            color: #2d3748;
            font-size: 1.5rem;
            font-weight: 600;
        }
        .form-group {
            margin-bottom: 1.5rem;
        }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: #2d3748;
        }
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 1rem;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s;
        }
        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #7a5d91;
            box-shadow: 0 0 0 3px rgba(122, 93, 145, 0.1);
        }
        .submit-btn {
            width: 100%;
            padding: 1.2rem;
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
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

        @media (max-width: 768px) {
            .nav-menu { display: none; }
            .contact-info {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }
            .contact-card {
                padding: 2rem 1.5rem;
            }
            .contact-form {
                padding: 2rem 1.5rem;
            }
            .page-title {
                font-size: 2rem;
                margin-bottom: 2rem;
            }
        }
    </style>
</head>
<body>
<header class="header">
    <nav class="nav">
        <a href="index.jsp" class="logo">HomeAppliances</a>
        <ul class="nav-menu">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="products.jsp">Products</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp" class="active">Contact</a></li>
        </ul>
        <div class="nav-actions">
            <%
                HttpSession userSession = request.getSession(false);
                if (userSession != null && userSession.getAttribute("userId") != null) {
                    String username = (String) userSession.getAttribute("username");
                    String role = (String) userSession.getAttribute("role");
            %>
            <span style="color: rgba(255,255,255,0.9);">Welcome, <%=username%></span>

            <%-- Admin Panel Link --%>
            <% if ("admin".equals(role)) { %>
            <a href="admin?action=dashboard" class="btn btn-outline" style="background: rgba(255,107,107,0.2); color: white;">
                <i class="fas fa-cogs"></i> Admin Panel
            </a>
            <% } %>

            <a href="user?action=logout" class="btn btn-primary">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
            <%
            } else {
            %>
            <!-- LOGIN BUTTON: White outline -->
            <a href="login.jsp" class="btn btn-outline">
                <i class="fas fa-sign-in-alt"></i> Login
            </a>

            <!-- REGISTER BUTTON: White background with purple text -->
            <a href="register.jsp" class="btn btn-primary">
                <i class="fas fa-user-plus"></i> Register
            </a>
            <%
                }
            %>
        </div>
    </nav>
</header>

<main class="main">
    <div class="container">
        <h1 class="page-title">Contact Us</h1>

        <div class="contact-info">
            <div class="contact-card">
                <div class="contact-icon">📍</div>
                <h3>Address</h3>
                <p>123 Appliance Street<br>Home City, HC 12345</p>
            </div>
            <div class="contact-card">
                <div class="contact-icon">📞</div>
                <h3>Phone</h3>
                <p>+1 (555) 123-4567<br>Mon-Fri 9AM-6PM</p>
            </div>
            <div class="contact-card">
                <div class="contact-icon">✉️</div>
                <h3>Email</h3>
                <p>info@homeappliances.com<br>support@homeappliances.com</p>
            </div>
        </div>

        <div class="contact-form">
            <h2 class="form-title">Send us a Message</h2>
            <form id="contactForm">
                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" required>
                </div>
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" required>
                </div>
                <div class="form-group">
                    <label for="subject">Subject</label>
                    <input type="text" id="subject" name="subject" required>
                </div>
                <div class="form-group">
                    <label for="message">Message</label>
                    <textarea id="message" name="message" rows="5" required></textarea>
                </div>
                <button type="submit" class="submit-btn">
                    <span>Send Message</span>
                </button>
            </form>
        </div>
    </div>
</main>

<script>
    $('#contactForm').on('submit', function(e) {
        e.preventDefault();

        // Collect form data
        const formData = {
            name: $('#name').val(),
            email: $('#email').val(),
            subject: $('#subject').val(),
            message: $('#message').val()
        };

        // Send to API
        $.post('../api/messages', formData, function(response) {
            if (response.success) {
                alert('Thank you for your message! We will get back to you soon.');
                $('#contactForm')[0].reset();
            } else {
                alert('Error sending message. Please try again.');
            }
        }).fail(function() {
            alert('Error sending message. Please try again.');
        });
    });
</script>
</body>
</html>