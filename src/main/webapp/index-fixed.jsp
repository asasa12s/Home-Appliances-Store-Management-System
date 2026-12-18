<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HomeAppliances - Premium Home Solutions</title>
    <link rel="icon" href="https://cdn-icons-png.flaticon.com/32/1946/1946488.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            color: #2d3748;
            background: #ffffff;
        }

        /* Header */
        header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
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

        .nav-links a:hover {
            background: rgba(255,255,255,0.15);
            color: white;
        }

        .nav-links a[style*="background: #ff6b6b"] {
            background: rgba(255,255,255,0.2) !important;
            color: white !important;
            padding: 0.5rem 1rem;
            border-radius: 8px;
        }

        /* Hero Section */
        .hero-section {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            color: white;
            padding: 8rem 2rem 6rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="20" cy="20" r="2" fill="rgba(255,255,255,0.1)"/><circle cx="80" cy="40" r="3" fill="rgba(255,255,255,0.1)"/><circle cx="40" cy="80" r="2" fill="rgba(255,255,255,0.1)"/></svg>');
            animation: float 20s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(180deg); }
        }

        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 800px;
            margin: 0 auto;
        }

        .hero-content h1 {
            font-size: clamp(2.5rem, 5vw, 4rem);
            font-weight: 800;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, #ffffff 0%, #f0f9ff 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero-content p {
            font-size: 1.25rem;
            margin-bottom: 2.5rem;
            opacity: 0.9;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        /* Buttons */
        .btn {
            padding: 0.75rem 2rem;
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

        .btn-primary {
            background: white;
            color: #7a5d91;
            font-size: 1.1rem;
        }

        .btn-primary:hover {
            background: #f0f0f0;
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }

        .btn-secondary {
            background: #e2e8f0;
            color: #2d3748;
        }

        .btn-secondary:hover {
            background: #cbd5e1;
        }

        /* Sections */
        section {
            padding: 5rem 2rem;
        }

        .section-header {
            text-align: center;
            margin-bottom: 3rem;
        }

        .section-header h2 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #2d3748;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .section-header p {
            color: #718096;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Categories Section */
        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 2rem;
            max-width: 1000px;
            margin: 0 auto;
        }

        .category-card {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s;
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }

        .category-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .category-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(190, 147, 197, 0.2);
        }

        .category-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
        }

        .category-card h3 {
            font-size: 1.3rem;
            color: #2d3748;
            margin-bottom: 0.5rem;
        }

        .category-card p {
            color: #718096;
            font-size: 0.9rem;
        }

        /* Products Section */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2rem;
            max-width: 1200px;
            margin: 0 auto 3rem;
        }

        .product-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s;
            position: relative;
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

        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(190, 147, 197, 0.2);
        }

        .product-image {
            width: 100%;
            height: 250px;
            object-fit: cover;
            background: #f8fafc;
        }

        .product-info {
            padding: 1.5rem;
        }

        .product-category {
            background: #e0e7ff;
            color: #3730a3;
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 0.75rem;
        }

        .product-name {
            font-size: 1.2rem;
            color: #2d3748;
            margin-bottom: 0.5rem;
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
            font-size: 0.9rem;
            margin-bottom: 1rem;
            line-height: 1.5;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .product-price {
            font-size: 1.3rem;
            font-weight: 700;
            color: #38a169;
            margin-bottom: 1rem;
        }

        /* Features Section */
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            max-width: 1000px;
            margin: 0 auto;
        }

        .feature-card {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(190, 147, 197, 0.15);
        }

        .feature-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .feature-card h3 {
            font-size: 1.3rem;
            color: #2d3748;
            margin-bottom: 0.75rem;
        }

        .feature-card p {
            color: #718096;
            line-height: 1.6;
        }

        /* Footer */
        footer {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            padding: 3rem 2rem 2rem;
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

        /* Animations */
        .fade-in-up {
            animation: fadeInUp 0.6s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }

            section {
                padding: 3rem 1rem;
            }

            .categories-grid,
            .products-grid,
            .features-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }

            .hero-section {
                padding: 6rem 1rem 4rem;
            }

            .hero-content h1 {
                font-size: 2rem;
            }

            .section-header h2 {
                font-size: 2rem;
            }
        }

        @media (max-width: 480px) {
            nav {
                padding: 1rem;
            }

            .logo {
                font-size: 1.5rem;
            }

            .footer-links {
                flex-direction: column;
                gap: 1rem;
            }
        }
    </style>
</head>
<body>
<header>
    <nav>
        <a href="index" class="logo">
            🏠 HomeAppliances
        </a>
        <ul class="nav-links">
            <li><a href="index">Home</a></li>
            <li><a href="products">Products</a></li>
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
    <!-- Professional Hero Section -->
    <section class="hero-section fade-in-up">
        <div class="hero-content">
            <h1>Premium Home Appliances</h1>
            <p>Transform your home with our curated collection of high-quality appliances from trusted brands</p>
            <a href="products" class="btn btn-primary">Explore Products</a>
        </div>
    </section>

    <!-- Featured Categories -->
    <section class="categories-section">
        <div class="section-header">
            <h2>Shop by Category</h2>
            <p>Discover our comprehensive range of home appliances across different categories</p>
        </div>

        <div class="categories-grid">
            <div class="category-card" onclick="filterByCategory('Kitchen')">
                <div class="category-icon">🍳</div>
                <h3>Kitchen</h3>
                <p>Refrigerators, Microwaves, Dishwashers</p>
            </div>
            <div class="category-card" onclick="filterByCategory('Laundry')">
                <div class="category-icon">👕</div>
                <h3>Laundry</h3>
                <p>Washers, Dryers, Laundry Care</p>
            </div>
            <div class="category-card" onclick="filterByCategory('Cooling')">
                <div class="category-icon">❄️</div>
                <h3>Cooling</h3>
                <p>Air Conditioners, Fans, Climate Control</p>
            </div>
            <div class="category-card" onclick="filterByCategory('Cleaning')">
                <div class="category-icon">🧹</div>
                <h3>Cleaning</h3>
                <p>Vacuums, Steam Mops, Floor Care</p>
            </div>
            <div class="category-card" onclick="filterByCategory('Entertainment')">
                <div class="category-icon">📺</div>
                <h3>Entertainment</h3>
                <p>TVs, Sound Systems, Home Theater</p>
            </div>
        </div>
    </section>

    <!-- Featured Products -->
    <section class="products-section">
        <div class="section-header">
            <h2>Featured Products</h2>
            <p>Handpicked appliances that combine quality, performance, and value</p>
        </div>

        <div class="products-grid" id="featuredProducts">
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                    String sql = "SELECT * FROM products ORDER BY RAND() LIMIT 6";
                    PreparedStatement stmt = conn.prepareStatement(sql);
                    ResultSet rs = stmt.executeQuery();

                    while (rs.next()) {
            %>
            <div class="product-card fade-in-up">
                <a href="product-details.jsp?id=<%= rs.getInt("id") %>">
                    <img src="https://via.placeholder.com/300x250/f8f9fa/495057?text=<%= rs.getString("name").replaceAll(" ", "+") %>"
                         alt="<%= rs.getString("name") %>" class="product-image">
                </a>
                <div class="product-info">
                    <div class="product-category"><%= rs.getString("category") %></div>
                    <h3 class="product-name">
                        <a href="product-details.jsp?id=<%= rs.getInt("id") %>"><%= rs.getString("name") %></a>
                    </h3>
                    <p class="product-description"><%= rs.getString("description") %></p>
                    <div class="product-price">₹<%= rs.getBigDecimal("price") %></div>
                    <% if (user != null) { %>
                    <button class="btn btn-primary add-to-cart" data-product-id="<%= rs.getInt("id") %>">
                        Add to Cart
                    </button>
                    <% } else { %>
                    <a href="login" class="btn btn-secondary">Login to Purchase</a>
                    <% } %>
                </div>
            </div>
            <%
                    }
                    conn.close();
                } catch (Exception e) {
                    out.println("<p>Error loading products: " + e.getMessage() + "</p>");
                }
            %>
        </div>

        <div style="text-align: center; margin-top: 3rem;">
            <a href="products" class="btn btn-primary">View All Products</a>
        </div>
    </section>

    <!-- Professional Features Section -->
    <section class="features-section">
        <div class="section-header">
            <h2>Why Choose HomeAppliances?</h2>
            <p>We're committed to providing the best shopping experience for your home needs</p>
        </div>

        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">🚚</div>
                <h3>Free Delivery</h3>
                <p>Free delivery on orders above ₹10,000 with professional installation service</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🛡️</div>
                <h3>Warranty Protection</h3>
                <p>Extended warranty options and comprehensive after-sales support</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">⭐</div>
                <h3>Premium Brands</h3>
                <p>Curated selection from top brands like Samsung, LG, Bosch, and more</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">💳</div>
                <h3>Secure Payment</h3>
                <p>Multiple payment options with bank-level security and easy EMI plans</p>
            </div>
        </div>
    </section>
</main>

<footer>
    <div class="footer-content">
        <div class="footer-links">
            <a href="about">About Us</a>
            <a href="contact">Contact</a>
            <a href="#">Privacy Policy</a>
            <a href="#">Terms of Service</a>
            <a href="#">Support</a>
        </div>
        <p>&copy; 2026 HomeAppliances. All rights reserved. | Premium Home Solutions</p>
    </div>
</footer>

<script>
    function filterByCategory(category) {
        window.location.href = 'products.jsp?category=' + category;
    }

    // Update cart count on page load
    $(document).ready(function() {
        <% if (user != null) { %>
        updateCartCount();
        <% } %>

        // Add to cart functionality
        $('.add-to-cart').click(function() {
            const productId = $(this).data('product-id');
            $.post('cart?action=add&id=' + productId, function(response) {
                if (response.success) {
                    alert('Product added to cart!');
                    updateCartCount();
                } else {
                    alert('Error adding product to cart');
                }
            }).fail(function() {
                alert('Error adding product to cart');
            });
        });
    });

    function updateCartCount() {
        $.get('cart?action=count', function(count) {
            $('#cart-count').text(count);
        });
    }
</script>
</body>
</html>