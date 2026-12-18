<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HomeAppliances - Premium Home Solutions</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; line-height: 1.6; color: #1a202c; background: #f8fafc; }

        /* Header - Dark Theme */
        .header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
            box-shadow: 0 4px 20px rgba(0,0,0,0.15);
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
        }
        .nav-menu a {
            text-decoration: none;
            color: rgba(255,255,255,0.9);
            font-weight: 500;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            transition: all 0.3s;
        }
        .nav-menu a:hover, .nav-menu a.active {
            color: white;
            background: rgba(255,255,255,0.15);
        }
        .nav-actions {
            display: flex;
            gap: 1rem;
            align-items: center;
        }
        .btn {
            padding: 0.6rem 1.2rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 0.9rem;
        }
        .btn-primary {
            background: white;
            color: #7a5d91;
        }
        .btn-primary:hover {
            background: #f0f0f0;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .btn-outline {
            border: 2px solid white;
            color: white;
            background: transparent;
        }
        .btn-outline:hover {
            background: rgba(255,255,255,0.1);
        }
        .cart-btn {
            position: relative;
            background: rgba(255,255,255,0.15);
            color: white;
            padding: 0.6rem;
            border-radius: 8px;
            text-decoration: none;
        }
        .cart-count {
            position: absolute;
            top: -8px;
            right: -8px;
            background: #ff6b6b;
            color: white;
            border-radius: 50%;
            width: 22px;
            height: 22px;
            font-size: 0.7rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            border: 2px solid #7a5d91;
        }

        /* Hero Section with Gradient */
        .hero {
            min-height: 100vh;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            position: relative;
            padding-top: 80px;
        }
        .hero-content {
            max-width: 800px;
            padding: 0 2rem;
        }
        .hero h1 {
            font-size: clamp(2.5rem, 6vw, 4rem);
            font-weight: 800;
            margin-bottom: 1.5rem;
            text-shadow: 0 2px 10px rgba(0,0,0,0.2);
        }
        .hero p {
            font-size: 1.25rem;
            margin-bottom: 2.5rem;
            opacity: 0.95;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }
        .hero-btn {
            background: white;
            color: #7a5d91;
            padding: 1rem 2.5rem;
            font-size: 1.1rem;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
            transition: all 0.3s;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
        .hero-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
        }

        /* Featured Products - SIMPLE & CLEAN GRID */
        .featured-section {
            padding: 5rem 2rem;
            background: white;
            position: relative;
        }
        .section-title {
            text-align: center;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #2d3748;
        }
        .section-subtitle {
            text-align: center;
            color: #718096;
            margin-bottom: 3rem;
            font-size: 1.1rem;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        /* PRODUCTS GRID - Clean and minimal */
        .featured-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr); /* 4 columns */
            gap: 2rem;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 1rem;
        }

        .featured-product {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            border: 1px solid #e2e8f0;
            text-align: center;
            padding-bottom: 1.5rem;
        }

        .featured-product:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(122, 93, 145, 0.15);
        }

        .product-image-container {
            height: 250px;
            background: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            margin-bottom: 1.5rem;
        }

        .product-image {
            width: 100%;
            height: 100%;
            object-fit: contain; /* Show whole image without cropping */
            padding: 1rem;
            transition: transform 0.3s ease;
        }

        .featured-product:hover .product-image {
            transform: scale(1.05);
        }

        .shop-now-btn {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            padding: 0.8rem 2rem;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            transition: all 0.3s;
            box-shadow: 0 5px 15px rgba(122, 93, 145, 0.2);
        }

        .shop-now-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(122, 93, 145, 0.3);
        }

        /* Categories Section */
        .categories-section {
            padding: 5rem 0;
            background: linear-gradient(135deg, #f8fafc 0%, #edf2f7 100%);
        }

        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        .category-card {
            background: white;
            padding: 2rem 1.5rem;
            border-radius: 15px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }

        .category-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(122, 93, 145, 0.15);
        }

        .category-icon {
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            color: white;
            font-size: 1.8rem;
        }

        .category-name {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: #2d3748;
        }

        .category-count {
            color: #718096;
            font-size: 0.9rem;
        }

        /* Footer - Dark Theme */
        .footer {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            padding: 3rem 0 1.5rem;
            text-align: center;
        }
        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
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
            transition: all 0.3s;
        }
        .footer-links a:hover {
            color: white;
            transform: translateY(-2px);
        }
        .footer p {
            color: rgba(255,255,255,0.7);
            font-size: 0.9rem;
            margin-top: 1.5rem;
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .featured-grid {
                grid-template-columns: repeat(2, 1fr); /* 2 columns on tablets */
            }
        }

        @media (max-width: 768px) {
            .nav-menu { display: none; }
            .featured-grid {
                grid-template-columns: 1fr; /* 1 column on mobile */
                max-width: 400px;
            }
            .featured-product {
                max-width: 400px;
                margin: 0 auto;
            }
            .categories-grid {
                grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            }
            .footer-links {
                gap: 1rem;
            }
        }
    </style>
</head>
<body>
<header class="header">
    <nav class="nav">
        <a href="index.jsp" class="logo">
            <i class="fas fa-home"></i> HomeAppliances
        </a>
        <ul class="nav-menu">
            <li><a href="index.jsp" class="active">Home</a></li>
            <li><a href="products.jsp">Products</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp">Contact</a></li>
        </ul>
        <div class="nav-actions">
            <%
                HttpSession userSession = request.getSession(false);
                if (userSession != null && userSession.getAttribute("userId") != null) {
                    String username = (String) userSession.getAttribute("username");
                    String role = (String) userSession.getAttribute("role");
            %>
            <a href="cart.jsp" class="cart-btn">
                <i class="fas fa-shopping-cart"></i>
                <span class="cart-count" id="cartCount">0</span>
            </a>
            <span style="color: rgba(255,255,255,0.9);">Welcome, <%=username%></span>

            <a href="Profile.jsp" class="btn btn-outline">
                <i class="fas fa-user"></i> Profile
            </a>

            <% if ("admin".equals(role)) { %>
            <a href="admin?action=dashboard" class="btn btn-outline" style="background: rgba(255,107,107,0.2);">
                <i class="fas fa-cogs"></i> Admin
            </a>
            <% } %>

            <a href="user?action=logout" class="btn btn-outline">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
            <%
            } else {
            %>
            <a href="login.jsp" class="btn btn-outline">
                <i class="fas fa-sign-in-alt"></i> Login
            </a>
            <a href="register.jsp" class="btn btn-outline">
                <i class="fas fa-user-plus"></i> Register
            </a>
            <%
                }
            %>
        </div>
    </nav>
</header>

<section class="hero">
    <div class="hero-content">
        <h1>Premium Home Appliances</h1>
        <p>Transform your home with our curated collection of premium appliances designed for modern living</p>
        <a href="products.jsp" class="hero-btn">
            <span>Shop Now</span>
            <i class="fas fa-arrow-right"></i>
        </a>
    </div>
</section>

<section class="featured-section">
    <h2 class="section-title">Featured Products</h2>
    <p class="section-subtitle">Discover our handpicked selection of premium home appliances</p>

    <div class="featured-grid">
        <%
            Connection conn = null;
            PreparedStatement stmt = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                // Get 4 specific products by ID - these are the featured products
                // Change these IDs to whichever products you want to feature
                String sql = "SELECT * FROM products WHERE id IN (1, 2, 13, 14) ORDER BY FIELD(id, 1, 2, 13, 14)";
                stmt = conn.prepareStatement(sql);
                rs = stmt.executeQuery();

                while (rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String image = rs.getString("image_url");

                    // Use placeholder if no image
                    if (image == null || image.trim().isEmpty()) {
                        image = "https://via.placeholder.com/400x300/7a5d91/ffffff?text=" + java.net.URLEncoder.encode(name, "UTF-8");
                    }
        %>
        <div class="featured-product">
            <div class="product-image-container">
                <img src="<%=image%>" alt="<%=name%>" class="product-image">
            </div>
            <a href="product-details.jsp?id=<%=id%>" class="shop-now-btn">
                Shop Now <i class="fas fa-arrow-right"></i>
            </a>
        </div>
        <%
                }
            } catch (Exception e) {
                out.println("<div style='text-align: center; color: #ef4444; padding: 2rem;'>Error loading featured products: " + e.getMessage() + "</div>");
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception e) {}
                if (stmt != null) try { stmt.close(); } catch (Exception e) {}
                if (conn != null) try { conn.close(); } catch (Exception e) {}
            }
        %>
    </div>
</section>

<section class="categories-section">
    <div class="container">
        <h2 class="section-title">Shop by Category</h2>
        <p class="section-subtitle">Browse our extensive collection organized by category</p>
        <div class="categories-grid">
            <%
                try {
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                    String sql = "SELECT category, COUNT(*) as count FROM products GROUP BY category";
                    stmt = conn.prepareStatement(sql);
                    rs = stmt.executeQuery();

                    String[] categoryIcons = {"fas fa-utensils", "fas fa-tshirt", "fas fa-snowflake", "fas fa-broom", "fas fa-tv", "fas fa-blender", "fas fa-fan", "fas fa-thermometer-half"};
                    int index = 0;

                    while (rs.next()) {
                        String category = rs.getString("category");
                        int count = rs.getInt("count");
                        String icon = index < categoryIcons.length ? categoryIcons[index] : "fas fa-home";
                        index++;
            %>
            <div class="category-card" onclick="location.href='products.jsp?category=<%=category%>'">
                <div class="category-icon">
                    <i class="<%=icon%>"></i>
                </div>
                <h3 class="category-name"><%=category%></h3>
                <p class="category-count"><%=count%> Products</p>
            </div>
            <%
                    }
                } catch (Exception e) {
                    out.println("<div style='text-align: center; color: #ef4444;'>Error loading categories</div>");
                } finally {
                    if (rs != null) try { rs.close(); } catch (Exception e) {}
                    if (stmt != null) try { stmt.close(); } catch (Exception e) {}
                    if (conn != null) try { conn.close(); } catch (Exception e) {}
                }
            %>
        </div>
    </div>
</section>

<footer class="footer">
    <div class="footer-content">
        <div class="footer-links">
            <a href="index.jsp">Home</a>
            <a href="products.jsp">Products</a>
            <a href="about.jsp">About Us</a>
            <a href="contact.jsp">Contact</a>
            <a href="#">Privacy Policy</a>
            <a href="#">Terms of Service</a>
        </div>
        <p>&copy; 2026 HomeAppliances. All rights reserved. | Presented by Asasa Shakeel</p>
    </div>
</footer>

<script>
    $(document).ready(function() {
        loadCartCount();
    });

    function loadCartCount() {
        $.get('cart?action=count')
            .done(function(response) {
                const count = response.cartCount || 0;
                $('#cartCount').text(count);
                if (count > 0) {
                    $('#cartCount').show();
                } else {
                    $('#cartCount').hide();
                }
            })
            .fail(function() {
                $('#cartCount').hide();
            });
    }
</script>
</body>
</html>