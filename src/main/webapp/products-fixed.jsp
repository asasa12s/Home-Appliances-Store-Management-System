<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products - HomeAppliances</title>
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
        header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            padding: 1rem 0;
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        nav {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 2rem;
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

        .nav-links {
            display: flex;
            list-style: none;
            gap: 1.5rem;
            align-items: center;
        }

        .nav-links a {
            color: rgba(255,255,255,0.9);
            text-decoration: none;
            font-weight: 500;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            transition: all 0.3s;
        }

        .nav-links a:hover,
        .nav-links a.active {
            color: white;
            background: rgba(255,255,255,0.15);
        }

        .nav-links a[style*="background: #ff6b6b"] {
            background: rgba(255,255,255,0.2) !important;
            color: white !important;
            padding: 0.5rem 1rem;
            border-radius: 8px;
        }

        /* Main Content */
        main {
            max-width: 1200px;
            margin: 0 auto;
            padding: 4rem 2rem 2rem;
        }

        .products-header {
            text-align: center;
            margin-bottom: 3rem;
        }

        .products-header h1 {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #2d3748;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .products-header p {
            font-size: 1.2rem;
            color: #718096;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Filters */
        .products-filters {
            display: flex;
            gap: 1rem;
            justify-content: center;
            margin-bottom: 3rem;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 0.75rem 1.5rem;
            border: 2px solid #e2e8f0;
            background: white;
            color: #718096;
            border-radius: 50px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s;
            font-size: 0.95rem;
        }

        .filter-btn:hover,
        .filter-btn.active {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            border-color: #7a5d91;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(122, 93, 145, 0.2);
        }

        /* Products Grid */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 2rem;
            margin-bottom: 2rem;
        }

        .product-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            transition: all 0.3s;
            position: relative;
            display: flex;
            flex-direction: column;
        }

        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(190, 147, 197, 0.15);
        }

        .product-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .product-image-container {
            width: 100%;
            height: 250px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f8fafc;
            padding: 1rem;
        }

        .product-image {
            width: auto;
            height: auto;
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
            background: #f8fafc;
            transition: transform 0.3s;
        }

        .product-card:hover .product-image {
            transform: scale(1.05);
        }

        .product-info {
            padding: 1.5rem;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .product-category {
            background: #e0e7ff;
            color: #3730a3;
            padding: 0.3rem 0.8rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 0.75rem;
        }

        .product-name {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 0.75rem;
            color: #2d3748;
            flex-grow: 1;
        }

        .product-name a {
            color: inherit;
            text-decoration: none;
        }

        .product-name a:hover {
            color: #7a5d91;
        }

        .product-description {
            color: #718096;
            font-size: 0.95rem;
            line-height: 1.5;
            margin-bottom: 1rem;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .product-price {
            font-size: 1.5rem;
            font-weight: 700;
            color: #38a169;
            margin-bottom: 1.5rem;
        }

        .product-actions {
            display: flex;
            gap: 0.75rem;
        }

        .btn {
            padding: 0.75rem 1.25rem;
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
            flex: 1;
        }

        .btn-primary {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            position: relative;
            overflow: hidden;
        }

        .btn-primary::before {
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

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(122, 93, 145, 0.3);
        }

        .btn-primary:hover::before {
            opacity: 1;
        }

        .btn-primary span {
            position: relative;
            z-index: 1;
        }

        .btn-secondary {
            background: white;
            color: #7a5d91;
            border: 2px solid #7a5d91;
        }

        .btn-secondary:hover {
            background: #f8fafc;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(122, 93, 145, 0.1);
        }

        /* Footer */
        footer {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            padding: 3rem 2rem 2rem;
            margin-top: 4rem;
        }

        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            text-align: center;
        }

        .footer-links {
            display: flex;
            justify-content: center;
            gap: 2rem;
            margin-bottom: 2rem;
            flex-wrap: wrap;
        }

        .footer-links a {
            color: rgba(255,255,255,0.9);
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-links a:hover {
            color: white;
        }

        footer p {
            opacity: 0.8;
            font-size: 0.9rem;
        }

        /* Error Message */
        .error-container {
            background: white;
            border-radius: 20px;
            padding: 3rem;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            position: relative;
            overflow: hidden;
            grid-column: 1 / -1;
        }

        .error-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .error-container h3 {
            color: #2d3748;
            margin-bottom: 1rem;
        }

        .error-container p {
            color: #718096;
            margin-bottom: 1.5rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }

            .products-grid {
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
                gap: 1.5rem;
            }

            .products-header h1 {
                font-size: 2.5rem;
            }

            .products-filters {
                overflow-x: auto;
                padding-bottom: 0.5rem;
                justify-content: flex-start;
            }

            .filter-btn {
                flex-shrink: 0;
            }

            .product-image-container {
                height: 200px;
            }
        }

        @media (max-width: 480px) {
            nav {
                padding: 0 1rem;
            }

            main {
                padding: 3rem 1rem 1rem;
            }

            .products-grid {
                grid-template-columns: 1fr;
            }

            .logo {
                font-size: 1.5rem;
            }

            .products-header h1 {
                font-size: 2rem;
            }

            .product-actions {
                flex-direction: column;
            }

            .product-image-container {
                height: 180px;
            }
        }
    </style>
</head>
<body>
<header>
    <nav>
        <a href="index" class="logo">🏠 HomeAppliances</a>
        <ul class="nav-links">
            <li><a href="index">Home</a></li>
            <li><a href="products" class="active">Products</a></li>
            <li><a href="about">About</a></li>
            <li><a href="contact">Contact</a></li>
            <%
                HttpSession userSession = request.getSession(false);
                String user = null;
                String role = null;
                if (userSession != null) {
                    user = (String) userSession.getAttribute("username");
                    role = (String) userSession.getAttribute("role");
                }
                if (user != null) {
            %>
            <li><a href="cart">🛒 Cart (<span id="cart-count">0</span>)</a></li>
            <li><a href="orders">Orders</a></li>

            <%-- Admin Panel Link --%>
            <% if ("admin".equals(role)) { %>
            <li><a href="admin?action=dashboard" style="background: rgba(255,255,255,0.2); color: white; padding: 0.5rem 1rem; border-radius: 8px;">
                <i class="fas fa-cogs"></i> Admin Panel
            </a></li>
            <% } %>

            <li><a href="user?action=logout">Logout (<%=user%>)</a></li>
            <% } else { %>
            <li><a href="login">Login</a></li>
            <li><a href="register">Register</a></li>
            <% } %>
        </ul>
    </nav>
</header>

<main>
    <div class="products-header">
        <h1>Our Products</h1>
        <p>Discover premium home appliances from trusted brands</p>
    </div>

    <div class="products-filters">
        <button class="filter-btn active" data-category="all">All Products</button>
        <button class="filter-btn" data-category="Kitchen">Kitchen</button>
        <button class="filter-btn" data-category="Laundry">Laundry</button>
        <button class="filter-btn" data-category="Cooling">Cooling</button>
        <button class="filter-btn" data-category="Cleaning">Cleaning</button>
        <button class="filter-btn" data-category="Entertainment">Entertainment</button>
    </div>

    <div class="products-grid" id="productsGrid">
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                String categoryFilter = request.getParameter("category");
                String sql;
                PreparedStatement stmt;

                if (categoryFilter != null && !categoryFilter.isEmpty()) {
                    sql = "SELECT * FROM products WHERE category = ? ORDER BY name";
                    stmt = conn.prepareStatement(sql);
                    stmt.setString(1, categoryFilter);
                } else {
                    sql = "SELECT * FROM products ORDER BY category, name";
                    stmt = conn.prepareStatement(sql);
                }

                ResultSet rs = stmt.executeQuery();

                while (rs.next()) {
        %>
        <div class="product-card" data-category="<%= rs.getString("category") %>">
            <a href="product-details.jsp?id=<%= rs.getInt("id") %>">
                <div class="product-image-container">
                    <img src="<%= rs.getString("image_url") != null ? rs.getString("image_url") : "https://via.placeholder.com/300x250/7a5d91/ffffff?text=" + rs.getString("name").replaceAll(" ", "+") %>"
                         alt="<%= rs.getString("name") %>" class="product-image">
                </div>
            </a>
            <div class="product-info">
                <div class="product-category"><%= rs.getString("category") %></div>
                <h3 class="product-name">
                    <a href="product-details.jsp?id=<%= rs.getInt("id") %>"><%= rs.getString("name") %></a>
                </h3>
                <p class="product-description"><%= rs.getString("description") %></p>
                <div class="product-price">₹<%= rs.getBigDecimal("price").setScale(2) %></div>
                <div class="product-actions">
                    <% if (user != null) { %>
                    <button class="btn btn-primary add-to-cart" data-product-id="<%= rs.getInt("id") %>">
                        <span><i class="fas fa-shopping-cart"></i> Add to Cart</span>
                    </button>
                    <a href="product-details.jsp?id=<%= rs.getInt("id") %>" class="btn btn-secondary">
                        <span><i class="fas fa-eye"></i> Details</span>
                    </a>
                    <% } else { %>
                    <a href="login" class="btn btn-secondary" style="flex: 1;">
                        <span><i class="fas fa-sign-in-alt"></i> Login to Purchase</span>
                    </a>
                    <% } %>
                </div>
            </div>
        </div>
        <%
            }
            conn.close();
        } catch (Exception e) {
        %>
        <div class="error-container">
            <h3>Error loading products</h3>
            <p>We encountered an error while loading the products. Please try again later.</p>
            <a href="products" class="btn btn-primary">
                <span><i class="fas fa-redo"></i> Try Again</span>
            </a>
        </div>
        <%
            }
        %>
    </div>
</main>

<footer>
    <div class="footer-content">
        <div class="footer-links">
            <a href="about">About Us</a>
            <a href="contact">Contact</a>
            <a href="#">Privacy Policy</a>
            <a href="#">Terms of Service</a>
        </div>
        <p>&copy; 2026 HomeAppliances. All rights reserved. | Premium Home Solutions</p>
    </div>
</footer>

<script>
    // Filter products by category
    $('.filter-btn').click(function() {
        $('.filter-btn').removeClass('active');
        $(this).addClass('active');

        const category = $(this).data('category');

        if (category === 'all') {
            $('.product-card').show();
        } else {
            $('.product-card').hide();
            $('.product-card[data-category="' + category + '"]').show();
        }
    });

    // Add to cart functionality
    $('.add-to-cart').click(function(e) {
        e.preventDefault();
        const button = $(this);
        const productId = button.data('product-id');
        const originalContent = button.html();

        button.html('<span><i class="fas fa-spinner fa-spin"></i> Adding...</span>');
        button.prop('disabled', true);

        $.ajax({
            url: 'cart',
            method: 'POST',
            data: {
                action: 'add',
                productId: productId,
                quantity: 1
            },
            success: function(response) {
                button.html('<span><i class="fas fa-check"></i> Added!</span>');
                setTimeout(() => {
                    button.html(originalContent);
                    button.prop('disabled', false);
                }, 2000);
                updateCartCount();
            },
            error: function() {
                button.html('<span><i class="fas fa-exclamation-circle"></i> Error</span>');
                setTimeout(() => {
                    button.html(originalContent);
                    button.prop('disabled', false);
                }, 2000);
            }
        });
    });

    // Update cart count on page load
    $(document).ready(function() {
        <% if (user != null) { %>
        updateCartCount();
        <% } %>

        // Add animation to product cards
        $('.product-card').each(function(index) {
            $(this).css({
                'opacity': '0',
                'transform': 'translateY(20px)'
            });

            setTimeout(() => {
                $(this).animate({
                    'opacity': '1',
                    'transform': 'translateY(0)'
                }, 300);
            }, index * 100);
        });
    });

    function updateCartCount() {
        $.ajax({
            url: 'cart?action=count',
            method: 'GET',
            dataType: 'json',
            success: function(data) {
                $('#cart-count').text(data.cartCount || 0);
            }
        });
    }
</script>
</body>
</html>