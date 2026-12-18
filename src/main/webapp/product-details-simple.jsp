<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Details - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        .product-details-page {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            min-height: 100vh;
            padding: 2rem 0;
        }

        .product-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        /* Header */
        header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            padding: 1rem 0;
            margin-bottom: 2rem;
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
            margin: 0;
            padding: 0;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: rgba(255,255,255,0.9);
            font-weight: 500;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            transition: all 0.3s;
        }

        .nav-links a:hover {
            background: rgba(255,255,255,0.15);
            color: white;
        }

        .product-card {
            background: white;
            border-radius: 20px;
            padding: 3rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 3rem;
            align-items: center;
            position: relative;
            overflow: hidden;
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

        .product-image-section {
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f8fafc;
            border-radius: 15px;
            padding: 2rem;
            min-height: 400px;
        }

        .product-image {
            width: 100%;
            height: auto;
            max-height: 400px;
            object-fit: contain;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            transition: transform 0.3s;
        }

        .product-image:hover {
            transform: scale(1.02);
        }

        .product-info h1 {
            font-size: 2.5rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 1rem;
        }

        .product-category {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.9rem;
            display: inline-block;
            margin-bottom: 1rem;
            font-weight: 600;
        }

        .product-price {
            font-size: 2.2rem;
            font-weight: 700;
            color: #38a169;
            margin: 1rem 0;
        }

        .product-description {
            color: #4a5568;
            font-size: 1.1rem;
            line-height: 1.6;
            margin-bottom: 2rem;
            padding: 1rem 0;
            border-top: 1px solid #e2e8f0;
            border-bottom: 1px solid #e2e8f0;
        }

        .product-features {
            background: linear-gradient(135deg, #f8fafc, #edf2f7);
            padding: 1.5rem;
            border-radius: 15px;
            margin: 2rem 0;
            border: 1px solid #e2e8f0;
        }

        .product-features h3 {
            color: #2d3748;
            margin-bottom: 1rem;
            font-size: 1.3rem;
        }

        .product-features ul {
            list-style: none;
            padding-left: 0;
        }

        .product-features li {
            padding: 0.5rem 0;
            color: #4a5568;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .product-features li:before {
            content: '✓';
            color: #38a169;
            font-weight: bold;
        }

        .product-actions {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }

        .btn {
            padding: 1rem 2rem;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            font-size: 1rem;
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
            box-shadow: 0 10px 30px rgba(122, 93, 145, 0.3);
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

        .error-card {
            background: white;
            border-radius: 20px;
            padding: 4rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .error-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .error-card h2 {
            color: #2d3748;
            margin-bottom: 1rem;
        }

        .error-card p {
            color: #718096;
            margin-bottom: 2rem;
            font-size: 1.1rem;
        }

        @media (max-width: 768px) {
            .product-card {
                grid-template-columns: 1fr;
                gap: 2rem;
                padding: 2rem;
            }

            .product-info h1 {
                font-size: 2rem;
            }

            .product-actions {
                flex-direction: column;
            }

            .nav-links {
                display: none;
            }

            nav {
                padding: 0 1rem;
            }

            .product-image-section {
                min-height: 300px;
                padding: 1rem;
            }

            .product-image {
                max-height: 300px;
            }
        }

        @media (max-width: 480px) {
            .product-container {
                padding: 0 1rem;
            }

            .product-card {
                padding: 1.5rem;
            }

            .product-image-section {
                min-height: 250px;
            }

            .product-image {
                max-height: 250px;
            }

            .logo {
                font-size: 1.5rem;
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
            <li><a href="products">Products</a></li>
            <li><a href="about">About</a></li>
            <li><a href="contact">Contact</a></li>
            <%
                String user = (String) session.getAttribute("user");
                String username = (String) session.getAttribute("username");
                String role = (String) session.getAttribute("role");

                if (user != null) {
            %>
            <li><a href="cart">🛒 Cart</a></li>
            <li><a href="orders">Orders</a></li>

            <%-- Admin Panel Link --%>
            <% if ("admin".equals(role)) { %>
            <li><a href="admin?action=dashboard" style="background: rgba(255,255,255,0.2); color: white; padding: 0.5rem 1rem; border-radius: 8px;">
                <i class="fas fa-cogs"></i> Admin Panel
            </a></li>
            <% } %>

            <li><a href="user?action=logout">Logout (<%=username != null ? username : user%>)</a></li>
            <% } else { %>
            <li><a href="login">Login</a></li>
            <li><a href="register">Register</a></li>
            <% } %>
        </ul>
    </nav>
</header>

<div class="product-details-page">
    <div class="product-container">
        <%
            String prodId = request.getParameter("id");
            if (prodId != null) {
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                    String sql = "SELECT * FROM products WHERE id = ?";
                    PreparedStatement stmt = conn.prepareStatement(sql);
                    stmt.setInt(1, Integer.parseInt(prodId));
                    ResultSet rs = stmt.executeQuery();

                    if (rs.next()) {
        %>

        <div class="product-card">
            <div class="product-image-section">
                <img src="<%= rs.getString("image_url") != null ? rs.getString("image_url") : "https://via.placeholder.com/500x400/7a5d91/ffffff?text=" + rs.getString("name").replaceAll(" ", "+") %>"
                     alt="<%= rs.getString("name") %>" class="product-image">
            </div>

            <div class="product-info">
                <div class="product-category"><%= rs.getString("category") %></div>
                <h1><%= rs.getString("name") %></h1>
                <div class="product-price">₹<%= rs.getBigDecimal("price").setScale(2) %></div>

                <div class="product-description">
                    <%= rs.getString("description") != null ? rs.getString("description") : "Premium quality appliance designed for modern homes. Built with cutting-edge technology and durable materials to ensure years of reliable service." %>
                </div>

                <div class="product-features">
                    <h3>Key Features:</h3>
                    <ul>
                        <li>Energy Efficient Design</li>
                        <li>2 Year Manufacturer Warranty</li>
                        <li>Free Installation Service</li>
                        <li>24/7 Customer Support</li>
                        <li>Premium Build Quality</li>
                        <li>Easy to Use Interface</li>
                    </ul>
                </div>

                <div class="product-actions">
                    <% if (user != null) { %>
                    <button class="btn btn-primary add-to-cart" data-product-id="<%= rs.getInt("id") %>">
                        <span><i class="fas fa-shopping-cart"></i> Add to Cart</span>
                    </button>
                    <a href="cart" class="btn btn-secondary">
                        <span><i class="fas fa-eye"></i> View Cart</span>
                    </a>
                    <% } else { %>
                    <a href="login" class="btn btn-primary">
                        <span><i class="fas fa-sign-in-alt"></i> Login to Purchase</span>
                    </a>
                    <% } %>
                </div>
            </div>
        </div>

        <%
        } else {
        %>
        <div class="error-card">
            <h2>Product Not Found</h2>
            <p>The product you're looking for doesn't exist or has been removed.</p>
            <a href="products" class="btn btn-primary">
                <span><i class="fas fa-arrow-left"></i> Browse Products</span>
            </a>
        </div>
        <%
            }
            conn.close();
        } catch (Exception e) {
        %>
        <div class="error-card">
            <h2>Error Loading Product</h2>
            <p>We encountered an error while loading the product details.</p>
            <a href="products" class="btn btn-primary">
                <span><i class="fas fa-arrow-left"></i> Browse Products</span>
            </a>
        </div>
        <%
            }
        } else {
        %>
        <div class="error-card">
            <h2>No Product Selected</h2>
            <p>Please select a product to view details.</p>
            <a href="products" class="btn btn-primary">
                <span><i class="fas fa-arrow-left"></i> Browse Products</span>
            </a>
        </div>
        <%
            }
        %>
    </div>
</div>

<script>
    // Add to cart functionality
    $('.add-to-cart').click(function() {
        const productId = $(this).data('product-id');

        $.ajax({
            url: 'cart',
            method: 'POST',
            data: {
                action: 'add',
                productId: productId,
                quantity: 1
            },
            success: function(response) {
                alert('Product added to cart!');
            },
            error: function() {
                alert('Error adding product to cart');
            }
        });
    });

    // Add animation to product card
    $(document).ready(function() {
        $('.product-card, .error-card').hide().fadeIn(800);
    });
</script>
</body>
</html>