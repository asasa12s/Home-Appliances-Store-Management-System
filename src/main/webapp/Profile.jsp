<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map, java.sql.*" %>
<%
    // Use a different variable name - "session" is reserved in JSP
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Get cart count from session
    int cartCount = 0;
    int orderCount = 0;
    String profilePicture = null;
    String phone = "";
    String address = "";

    // Calculate cart count from session
    Map<Integer, Integer> cart = (Map<Integer, Integer>) userSession.getAttribute("cart");
    if (cart != null) {
        cartCount = cart.values().stream().mapToInt(Integer::intValue).sum();
    }

    // Database connection for profile data and order count
    try {
        // Load database driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Use the same database credentials as your servlets
        String dbUrl = "jdbc:mysql://localhost:3306/home_appliances_db";
        String dbUser = "root";
        String dbPass = "121999";

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            int userId = (Integer) userSession.getAttribute("userId");

            // Get order count from orders table
            String orderQuery = "SELECT COUNT(*) as order_count FROM orders WHERE user_id = ?";
            pstmt = conn.prepareStatement(orderQuery);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                orderCount = rs.getInt("order_count");
            }
            rs.close();
            pstmt.close();

            // Get user profile details including profile_picture
            String userQuery = "SELECT phone, address, profile_picture FROM users WHERE id = ?";
            pstmt = conn.prepareStatement(userQuery);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                phone = rs.getString("phone") != null ? rs.getString("phone") : "";
                address = rs.getString("address") != null ? rs.getString("address") : "";
                profilePicture = rs.getString("profile_picture");
            }

        } finally {
            if (rs != null) try { rs.close(); } catch (Exception e) {}
            if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
            if (conn != null) try { conn.close(); } catch (Exception e) {}
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            color: #2d3748;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
        }

        /* Header */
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
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .nav-menu {
            display: flex;
            list-style: none;
            gap: 1.5rem;
            align-items: center;
        }

        .nav-menu a {
            color: rgba(255,255,255,0.9);
            text-decoration: none;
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

        .nav-actions span {
            color: rgba(255,255,255,0.9);
        }

        .btn {
            padding: 0.5rem 1.5rem;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
            font-size: 0.9rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            position: relative;
            overflow: hidden;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(122, 93, 145, 0.3);
        }

        .btn-outline {
            background: transparent;
            color: white;
            border: 2px solid rgba(255,255,255,0.5);
        }

        .btn-outline:hover {
            background: rgba(255,255,255,0.1);
            border-color: white;
            transform: translateY(-2px);
        }

        /* Main Content */
        .main {
            padding: 6rem 2rem 2rem;
        }

        .container {
            max-width: 1000px;
            margin: 0 auto;
        }

        .page-title {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 3rem;
            text-align: center;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .profile-container {
            display: grid;
            grid-template-columns: 300px 1fr;
            gap: 2rem;
        }

        .profile-sidebar {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            position: relative;
            overflow: hidden;
        }

        .profile-sidebar::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .profile-info {
            text-align: center;
            margin-bottom: 2rem;
        }

        .profile-avatar-container {
            position: relative;
            margin-bottom: 1rem;
        }

        .profile-avatar {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            border-radius: 50%;
            margin: 0 auto 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 2.5rem;
            overflow: hidden;
            cursor: pointer;
            transition: all 0.3s;
            border: 4px solid white;
            box-shadow: 0 5px 15px rgba(122, 93, 145, 0.2);
        }

        .profile-avatar:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 25px rgba(122, 93, 145, 0.3);
        }

        .profile-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .profile-name {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: #2d3748;
        }

        .profile-role {
            background: linear-gradient(135deg, #e0e7ff 0%, #dbeafe 100%);
            color: #3730a3;
            padding: 0.3rem 1rem;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            display: inline-block;
            border: 1px solid #c7d2fe;
        }

        .profile-stats {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .stat-item {
            text-align: center;
            padding: 1rem;
            background: #f8fafc;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s;
            border: 1px solid #e2e8f0;
        }

        .stat-item:hover {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(122, 93, 145, 0.1);
        }

        .stat-number {
            font-size: 1.5rem;
            font-weight: 700;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 0.25rem;
        }

        .stat-label {
            font-size: 0.9rem;
            color: #718096;
        }

        .profile-menu {
            list-style: none;
        }

        .profile-menu li {
            margin-bottom: 0.5rem;
        }

        .profile-menu a {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.75rem 1rem;
            color: #718096;
            text-decoration: none;
            border-radius: 12px;
            transition: all 0.3s;
            border: 1px solid transparent;
        }

        .profile-menu a:hover,
        .profile-menu a.active {
            background: linear-gradient(135deg, rgba(122, 93, 145, 0.1) 0%, rgba(92, 122, 163, 0.1) 100%);
            color: #7a5d91;
            border-color: rgba(122, 93, 145, 0.2);
        }

        .profile-content {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            position: relative;
            overflow: hidden;
        }

        .profile-content::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .form-title {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            color: #2d3748;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: #2d3748;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s;
            background: #f8fafc;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: #7a5d91;
            box-shadow: 0 0 0 3px rgba(122, 93, 145, 0.1);
            background: white;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        .alert {
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 1.5rem;
            border: 1px solid;
        }

        .alert-success {
            background: #d1fae5;
            color: #065f46;
            border-color: #a7f3d0;
        }

        .alert-error {
            background: #fee2e2;
            color: #991b1b;
            border-color: #fecaca;
        }

        .tab-content {
            display: none;
        }

        .tab-content.active {
            display: block;
        }

        .progress-bar {
            width: 100%;
            height: 4px;
            background: #e2e8f0;
            border-radius: 2px;
            margin-top: 0.5rem;
            overflow: hidden;
            display: none;
        }

        .progress-bar-fill {
            height: 100%;
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            width: 0%;
            transition: width 0.3s;
        }

        .orders-table {
            overflow-x: auto;
            margin-top: 1rem;
        }

        .orders-table table {
            width: 100%;
            border-collapse: collapse;
            min-width: 600px;
        }

        .orders-table th {
            padding: 1rem;
            text-align: left;
            border-bottom: 2px solid #e2e8f0;
            background: #f8fafc;
            font-weight: 600;
            color: #2d3748;
        }

        .orders-table td {
            padding: 1rem;
            border-bottom: 1px solid #e2e8f0;
        }

        .status-badge {
            padding: 0.3rem 0.75rem;
            border-radius: 20px;
            font-size: 0.875rem;
            font-weight: 500;
            display: inline-block;
            border: 1px solid;
        }

        .status-pending {
            background: #fef3c7;
            color: #92400e;
            border-color: #fde68a;
        }

        .status-processing {
            background: #dbeafe;
            color: #1e40af;
            border-color: #bfdbfe;
        }

        .status-shipped {
            background: #f3e8ff;
            color: #6b21a8;
            border-color: #e9d5ff;
        }

        .status-delivered {
            background: #d1fae5;
            color: #065f46;
            border-color: #a7f3d0;
        }

        .status-cancelled {
            background: #fee2e2;
            color: #991b1b;
            border-color: #fecaca;
        }

        .loading-spinner {
            display: inline-block;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        small {
            color: #718096;
            font-size: 0.875rem;
            display: block;
            margin-top: 0.25rem;
        }

        @media (max-width: 768px) {
            .nav-menu {
                display: none;
            }

            .nav-actions {
                flex-direction: column;
                align-items: flex-end;
            }

            .profile-container {
                grid-template-columns: 1fr;
            }

            .form-row {
                grid-template-columns: 1fr;
            }

            .orders-table {
                font-size: 0.875rem;
            }

            .main {
                padding: 5rem 1rem 1rem;
            }

            .page-title {
                font-size: 2.5rem;
            }

            .nav {
                padding: 1rem;
            }
        }

        @media (max-width: 480px) {
            .page-title {
                font-size: 2rem;
            }

            .profile-stats {
                grid-template-columns: 1fr;
            }

            .stat-item {
                padding: 0.75rem;
            }

            .profile-avatar {
                width: 80px;
                height: 80px;
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
<header class="header">
    <nav class="nav">
        <a href="index.jsp" class="logo">🏠 HomeAppliances</a>
        <ul class="nav-menu">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="products.jsp">Products</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp">Contact</a></li>
        </ul>
        <div class="nav-actions">
            <%
                String username = (String) userSession.getAttribute("username");
                String role = (String) userSession.getAttribute("role");
            %>
            <span>Welcome, <%=username%></span>

            <%-- Admin Panel Link --%>
            <% if ("admin".equals(role)) { %>
            <a href="admin?action=dashboard" class="btn btn-outline" style="background: rgba(255,255,255,0.2);">
                <i class="fas fa-cogs"></i> Admin Panel
            </a>
            <% } %>

            <a href="user?action=logout" class="btn btn-primary">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </nav>
</header>

<main class="main">
    <div class="container">
        <h1 class="page-title">My Profile</h1>

        <%
            String success = request.getParameter("success");
            String error = request.getParameter("error");

            if (success != null) {
        %>
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> <%= success %>
        </div>
        <% } %>

        <% if (error != null) { %>
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i> <%= error %>
        </div>
        <% } %>

        <div class="profile-container">
            <div class="profile-sidebar">
                <div class="profile-info">
                    <div class="profile-avatar-container">
                        <div class="profile-avatar" id="profileImagePreview">
                            <%
                                if (profilePicture != null && !profilePicture.isEmpty()) {
                            %>
                            <img src="uploads/<%= profilePicture %>" alt="Profile Picture" id="profileImage">
                            <% } else { %>
                            <i class="fas fa-user"></i>
                            <% } %>
                        </div>
                        <input type="file" id="profilePicture" name="profilePicture"
                               accept="image/*" style="display: none;">
                        <button type="button" class="btn btn-outline" id="changePictureBtn"
                                style="margin-top: 1rem; padding: 0.5rem 1rem; font-size: 0.875rem; border-color: #7a5d91; color: #7a5d91;">
                            <i class="fas fa-camera"></i> Change Picture
                        </button>
                        <div class="progress-bar" id="uploadProgress">
                            <div class="progress-bar-fill" id="uploadProgressFill"></div>
                        </div>
                    </div>
                    <h2 class="profile-name"><%= userSession.getAttribute("fullName") %></h2>
                    <div class="profile-role">
                        <%= "admin".equals(role) ? "Administrator" : "Customer" %>
                    </div>
                </div>

                <div class="profile-stats">
                    <div class="stat-item" onclick="viewOrders()">
                        <div class="stat-number" id="orderCount"><%= orderCount %></div>
                        <div class="stat-label">Orders</div>
                    </div>
                    <div class="stat-item" onclick="window.location.href='cart.jsp'">
                        <div class="stat-number" id="cartCount"><%= cartCount %></div>
                        <div class="stat-label">Cart Items</div>
                    </div>
                </div>

                <ul class="profile-menu">
                    <li><a href="#" class="active" data-tab="profile">
                        <i class="fas fa-user-circle"></i> Profile Information
                    </a></li>
                    <li><a href="#" data-tab="orders">
                        <i class="fas fa-shopping-bag"></i> My Orders
                    </a></li>
                    <li><a href="#" data-tab="security">
                        <i class="fas fa-shield-alt"></i> Security
                    </a></li>
                </ul>
            </div>

            <div class="profile-content">
                <!-- Profile Information Tab -->
                <div class="tab-content active" id="profile">
                    <h2 class="form-title">Profile Information</h2>
                    <form action="user" method="post" id="profileForm">
                        <input type="hidden" name="action" value="update-profile">

                        <div class="form-row">
                            <div class="form-group">
                                <label for="fullname">Full Name</label>
                                <input type="text" id="fullname" name="fullname"
                                       value="<%= userSession.getAttribute("fullName") %>" required>
                            </div>
                            <div class="form-group">
                                <label for="email">Email Address</label>
                                <input type="email" id="email" name="email"
                                       value="<%= userSession.getAttribute("email") %>" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="phone">Phone Number</label>
                                <input type="tel" id="phone" name="phone"
                                       value="<%= phone %>"
                                       placeholder="Enter your phone number">
                            </div>
                            <div class="form-group">
                                <label for="username">Username</label>
                                <input type="text" id="username" name="username"
                                       value="<%= userSession.getAttribute("username") %>" disabled>
                                <small>Username cannot be changed</small>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="address">Address</label>
                            <textarea id="address" name="address" rows="3"
                                      placeholder="Enter your shipping address"><%= address %></textarea>
                        </div>

                        <div class="form-group">
                            <label for="created_at">Member Since</label>
                            <input type="text" id="created_at"
                                   value="<%= userSession.getAttribute("created_at") %>" disabled>
                        </div>

                        <button type="submit" class="btn btn-primary" style="width: 100%; padding: 1rem; font-size: 1rem;">
                            <i class="fas fa-save"></i> Update Profile
                        </button>
                    </form>
                </div>

                <!-- Orders Tab -->
                <div class="tab-content" id="orders">
                    <h2 class="form-title">My Orders</h2>
                    <div id="ordersContent">
                        <% if (orderCount == 0) { %>
                        <div style="text-align: center; padding: 3rem 0; color: #718096;">
                            <i class="fas fa-shopping-bag" style="font-size: 3rem; margin-bottom: 1rem; color: #7a5d91;"></i>
                            <h3 style="color: #2d3748;">No Orders Yet</h3>
                            <p>You haven't placed any orders yet.</p>
                            <a href="products.jsp" class="btn btn-primary" style="margin-top: 1rem;">
                                <i class="fas fa-shopping-cart"></i> Start Shopping
                            </a>
                        </div>
                        <% } else { %>
                        <div id="ordersLoading" style="text-align: center; padding: 2rem;">
                            <i class="fas fa-spinner fa-spin" style="font-size: 2rem; color: #7a5d91;"></i>
                            <p style="color: #718096;">Loading orders...</p>
                        </div>
                        <div id="ordersList" style="display: none;"></div>
                        <% } %>
                    </div>
                </div>

                <!-- Security Tab -->
                <div class="tab-content" id="security">
                    <h2 class="form-title">Security Settings</h2>
                    <form id="changePasswordForm">
                        <input type="hidden" name="action" value="change-password">
                        <div class="form-group">
                            <label for="current_password">Current Password</label>
                            <input type="password" id="current_password" name="current_password" required>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="new_password">New Password</label>
                                <input type="password" id="new_password" name="new_password" required>
                                <small>Password must be at least 6 characters</small>
                            </div>
                            <div class="form-group">
                                <label for="confirm_password">Confirm New Password</label>
                                <input type="password" id="confirm_password" name="confirm_password" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary" style="width: 100%; padding: 1rem; font-size: 1rem;">
                            <i class="fas fa-key"></i> Change Password
                        </button>
                    </form>

                    <div style="margin-top: 2rem; padding-top: 2rem; border-top: 1px solid #e2e8f0;">
                        <h3 style="font-size: 1.1rem; margin-bottom: 1rem; color: #2d3748;">Account Actions</h3>
                        <div style="display: flex; gap: 1rem;">
                            <button class="btn btn-outline" style="flex: 1; color: #7a5d91; border-color: #7a5d91;" onclick="logout()">
                                <i class="fas fa-sign-out-alt"></i> Logout from all devices
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<script>
    $(document).ready(function() {
        // Initialize cart count
        updateCartCount();

        // Tab switching
        $('.profile-menu a').click(function(e) {
            e.preventDefault();

            $('.profile-menu a').removeClass('active');
            $(this).addClass('active');

            const tabId = $(this).data('tab');
            $('.tab-content').removeClass('active');
            $('#' + tabId).addClass('active');

            // If orders tab is clicked, load orders
            if (tabId === 'orders' && <%= orderCount %> > 0) {
                loadOrders();
            }
        });

        // Profile picture upload
        $('#changePictureBtn, #profileImagePreview').click(function() {
            $('#profilePicture').click();
        });

        $('#profilePicture').change(function(e) {
            const file = e.target.files[0];
            if (file) {
                // Validate file size (max 5MB)
                if (file.size > 5 * 1024 * 1024) {
                    alert('File size should not exceed 5MB');
                    return;
                }

                // Validate file type
                const validTypes = ['image/jpeg', 'image/png', 'image/gif'];
                if (!validTypes.includes(file.type)) {
                    alert('Only JPG, PNG and GIF images are allowed');
                    return;
                }

                const reader = new FileReader();
                reader.onload = function(event) {
                    // Preview image
                    $('#profileImagePreview').html(
                        '<img src="' + event.target.result + '" alt="Profile Picture">'
                    );

                    // Upload to server
                    uploadProfilePicture(file);
                };
                reader.readAsDataURL(file);
            }
        });

        // Profile form submission
        $('#profileForm').submit(function(e) {
            e.preventDefault();

            $.ajax({
                url: 'user',
                type: 'POST',
                data: $(this).serialize(),
                success: function() {
                    alert('Profile updated successfully!');
                    location.reload();
                },
                error: function() {
                    alert('Error updating profile. Please try again.');
                }
            });
        });

        // Change password form
        $('#changePasswordForm').submit(function(e) {
            e.preventDefault();

            const currentPassword = $('#current_password').val();
            const newPassword = $('#new_password').val();
            const confirmPassword = $('#confirm_password').val();

            if (newPassword !== confirmPassword) {
                alert('New passwords do not match!');
                return;
            }

            if (newPassword.length < 6) {
                alert('Password must be at least 6 characters long!');
                return;
            }

            // Note: You need to implement password change in UserServlet
            alert('Password change functionality needs to be implemented in UserServlet');
            $('#changePasswordForm')[0].reset();
        });
    });

    function updateCartCount() {
        const cartCount = <%= cartCount %>;
        $('#cartCount').text(cartCount);
    }

    function uploadProfilePicture(file) {
        const formData = new FormData();
        formData.append('profilePicture', file);
        formData.append('action', 'uploadProfilePicture');

        $('#uploadProgress').show();
        $('#uploadProgressFill').css('width', '0%');

        $.ajax({
            url: 'user',
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            xhr: function() {
                const xhr = new XMLHttpRequest();
                xhr.upload.addEventListener('progress', function(e) {
                    if (e.lengthComputable) {
                        const percentComplete = (e.loaded / e.total) * 100;
                        $('#uploadProgressFill').css('width', percentComplete + '%');
                    }
                }, false);
                return xhr;
            },
            success: function(response) {
                $('#uploadProgressFill').css('width', '100%');
                setTimeout(function() {
                    $('#uploadProgress').hide();
                    if (response.success) {
                        alert('Profile picture updated successfully!');
                        const img = $('#profileImagePreview img');
                        if (img.length) {
                            img.attr('src', 'uploads/' + response.filename + '?t=' + new Date().getTime());
                        }
                    } else {
                        alert('Error: ' + response.message);
                        $('#profileImagePreview').html('<i class="fas fa-user"></i>');
                    }
                }, 500);
            },
            error: function() {
                $('#uploadProgress').hide();
                alert('Failed to upload profile picture');
                $('#profileImagePreview').html('<i class="fas fa-user"></i>');
            }
        });
    }

    function loadOrders() {
        const orderCount = <%= orderCount %>;
        if (orderCount === 0) return;

        $('#ordersLoading').show();

        // Load orders directly from orders.jsp
        $.ajax({
            url: 'orders.jsp',
            type: 'GET',
            success: function(data) {
                $('#ordersLoading').hide();

                // Extract the orders container from the response
                const tempDiv = document.createElement('div');
                tempDiv.innerHTML = data;

                // Find the orders container in the loaded page
                const ordersContainer = tempDiv.querySelector('.orders-container');
                if (ordersContainer) {
                    // Remove the page header and only show the orders
                    const ordersContent = ordersContainer.innerHTML;
                    $('#ordersList').html(
                        '<div style="margin-bottom: 2rem;">' +
                        '<h3 style="color: #2d3748; margin-bottom: 1rem; font-size: 1.3rem;">Your Orders</h3>' +
                        '<p style="color: #718096; margin-bottom: 1.5rem;">You have <strong>' + orderCount + '</strong> order' + (orderCount > 1 ? 's' : '') + '</p>' +
                        '</div>' +
                        ordersContent
                    ).show();
                } else {
                    // If can't extract orders, show a link to orders page
                    $('#ordersList').html(
                        '<div style="text-align: center; padding: 2rem; color: #718096;">' +
                        '<i class="fas fa-shopping-bag" style="font-size: 2rem; margin-bottom: 1rem; color: #7a5d91;"></i>' +
                        '<h3 style="color: #2d3748; margin-bottom: 1rem;">View Your Orders</h3>' +
                        '<p style="margin-bottom: 2rem;">You have ' + orderCount + ' order' + (orderCount > 1 ? 's' : '') + '.</p>' +
                        '<a href="orders.jsp" class="btn btn-primary">' +
                        '<i class="fas fa-external-link-alt"></i> Go to Orders Page' +
                        '</a>' +
                        '</div>'
                    ).show();
                }
            },
            error: function() {
                $('#ordersLoading').html(
                    '<div style="text-align: center; padding: 2rem; color: #718096;">' +
                    '<i class="fas fa-exclamation-circle" style="font-size: 2rem; margin-bottom: 1rem; color: #7a5d91;"></i>' +
                    '<p>Failed to load orders. Please try again later.</p>' +
                    '<a href="orders.jsp" class="btn btn-primary" style="margin-top: 1rem;">View Order History</a>' +
                    '</div>'
                );
            }
        });
    }

    function fetchOrdersFromAPI() {
        // This function is not being used - it was trying to call an API endpoint that doesn't exist
        // Redirect to orders.jsp instead
        window.location.href = 'orders.jsp';
    }

    function displayOrders(orders) {
        // This function is not being used
    }

    function viewOrders() {
        window.location.href = 'orders.jsp';
    }

    function logout() {
        if (confirm('Are you sure you want to logout from all devices?')) {
            window.location.href = 'user?action=logout';
        }
    }
</script>
</body>
</html>