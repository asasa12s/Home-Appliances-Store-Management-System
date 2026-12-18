<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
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
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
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

        /* Main Content */
        .main {
            padding: 6rem 2rem 2rem;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 2rem;
            color: #2d3748;
            text-align: center;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        /* Filters */
        .filters {
            display: flex;
            gap: 1rem;
            margin-bottom: 3rem;
            flex-wrap: wrap;
            justify-content: center;
        }
        .filter-btn {
            padding: 0.75rem 1.5rem;
            border: 2px solid #e2e8f0;
            background: white;
            color: #718096;
            border-radius: 25px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 500;
        }
        .filter-btn:hover,
        .filter-btn.active {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            border-color: #7a5d91;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(122, 93, 145, 0.2);
        }

        /* Products Grid - CSS GRID REQUIRED */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-bottom: 2rem;
        }

        .product-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            transition: all 0.3s;
            cursor: pointer;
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
            font-size: 0.85rem;
            font-weight: 600;
            text-transform: uppercase;
            padding: 0.3rem 0.8rem;
            border-radius: 20px;
            display: inline-block;
            margin-bottom: 0.75rem;
        }

        .product-name {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 1rem;
            color: #2d3748;
            line-height: 1.4;
            flex-grow: 1;
        }

        .product-price {
            font-size: 1.5rem;
            font-weight: 700;
            color: #38a169;
            margin-bottom: 1.5rem;
        }

        .add-to-cart {
            width: 100%;
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            border: none;
            padding: 0.9rem;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            position: relative;
            overflow: hidden;
        }

        .add-to-cart::before {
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

        .add-to-cart:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(122, 93, 145, 0.3);
        }

        .add-to-cart:hover::before {
            opacity: 1;
        }

        .add-to-cart span {
            position: relative;
            z-index: 1;
        }

        .no-products {
            text-align: center;
            padding: 4rem 2rem;
            color: #718096;
            background: white;
            border-radius: 20px;
            grid-column: 1 / -1;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            position: relative;
            overflow: hidden;
        }

        .no-products::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .no-products h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: #2d3748;
        }

        .no-products p {
            font-size: 1.1rem;
            margin-bottom: 1.5rem;
        }

        .back-to-all {
            background: #f8fafc;
            color: #7a5d91;
            border: 2px solid #7a5d91;
            padding: 0.75rem 1.5rem;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .back-to-all:hover {
            background: #7a5d91;
            color: white;
            transform: translateY(-2px);
        }

        /* Products Count */
        .products-count {
            text-align: center;
            color: #718096;
            margin-bottom: 2rem;
            font-size: 1.1rem;
        }

        .products-count strong {
            color: #7a5d91;
            font-weight: 600;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-menu { display: none; }
            .products-grid { grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); }
            .filters {
                justify-content: flex-start;
                overflow-x: auto;
                padding-bottom: 0.5rem;
            }
            .filter-btn {
                flex-shrink: 0;
            }
            .page-title {
                font-size: 2rem;
            }
            .product-image-container {
                height: 200px;
            }
        }

        @media (max-width: 480px) {
            .nav {
                padding: 1rem;
            }
            .main {
                padding: 5rem 1rem 1rem;
            }
            .products-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }
            .filter-btn {
                padding: 0.6rem 1rem;
                font-size: 0.9rem;
            }
            .product-image-container {
                height: 180px;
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
            <li><a href="index.jsp">Home</a></li>
            <li><a href="products.jsp" class="active">Products</a></li>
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
            <span style="color: rgba(255,255,255,0.9);">Welcome, <%=username%></span>

            <%-- Admin Panel Link --%>
            <% if ("admin".equals(role)) { %>
            <a href="admin?action=dashboard" class="btn btn-outline" style="background: rgba(255,255,255,0.2); color: white;">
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
        <h1 class="page-title">Our Products</h1>

        <div class="filters">
            <button class="filter-btn active" onclick="filterProducts('all')">All Products</button>
            <%
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;
                int totalProducts = 0;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                    String sql = "SELECT DISTINCT category FROM products ORDER BY category";
                    stmt = conn.prepareStatement(sql);
                    rs = stmt.executeQuery();

                    while (rs.next()) {
                        String category = rs.getString("category");
            %>
            <button class="filter-btn" onclick="filterProducts('<%=category%>')"><%=category%></button>
            <%
                    }
                } catch (Exception e) {
                    // Silent error handling
                } finally {
                    if (rs != null) try { rs.close(); } catch (Exception e) {}
                    if (stmt != null) try { stmt.close(); } catch (Exception e) {}
                    if (conn != null) try { conn.close(); } catch (Exception e) {}
                }
            %>
        </div>

        <%
            String categoryFilter = request.getParameter("category");
            int productCount = 0;

            try {
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                // Get count for display
                String countSql = "SELECT COUNT(*) as count FROM products";
                if (categoryFilter != null && !categoryFilter.isEmpty() && !categoryFilter.equals("all")) {
                    countSql += " WHERE category = ?";
                }

                stmt = conn.prepareStatement(countSql);
                if (categoryFilter != null && !categoryFilter.isEmpty() && !categoryFilter.equals("all")) {
                    stmt.setString(1, categoryFilter);
                }
                rs = stmt.executeQuery();
                if (rs.next()) {
                    productCount = rs.getInt("count");
                }
                rs.close();
                stmt.close();
        %>

        <div class="products-count">
            Showing <strong><%= productCount %></strong> product<%= productCount != 1 ? "s" : "" %>
            <% if (categoryFilter != null && !categoryFilter.isEmpty() && !categoryFilter.equals("all")) { %>
            in <strong><%= categoryFilter %></strong> category
            <% } %>
        </div>

        <div class="products-grid">
            <%
                String sql = "SELECT * FROM products";
                if (categoryFilter != null && !categoryFilter.isEmpty() && !categoryFilter.equals("all")) {
                    sql += " WHERE category = ?";
                }
                sql += " ORDER BY name";

                stmt = conn.prepareStatement(sql);
                if (categoryFilter != null && !categoryFilter.isEmpty() && !categoryFilter.equals("all")) {
                    stmt.setString(1, categoryFilter);
                }
                rs = stmt.executeQuery();

                boolean hasProducts = false;
                while (rs.next()) {
                    hasProducts = true;
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String category = rs.getString("category");
                    double price = rs.getDouble("price");
                    String image = rs.getString("image_url");
                    String description = rs.getString("description");
            %>
            <div class="product-card" onclick="location.href='product-details.jsp?id=<%=id%>'">
                <div class="product-image-container">
                    <img src="<%= image != null ? image : "https://via.placeholder.com/400x300/f8f9fa/495057?text=" + name.replaceAll(" ", "+") %>"
                         alt="<%=name%>" class="product-image" loading="lazy">
                </div>
                <div class="product-info">
                    <div class="product-category"><%=category%></div>
                    <h3 class="product-name"><%=name%></h3>
                    <div class="product-price">₹<%=String.format("%.2f", price)%></div>
                    <% if (userSession != null && userSession.getAttribute("userId") != null) { %>
                    <button class="add-to-cart" onclick="event.stopPropagation(); addToCart(<%=id%>)">
                        <span><i class="fas fa-shopping-cart"></i> Add to Cart</span>
                    </button>
                    <% } else { %>
                    <a href="login.jsp" class="add-to-cart" style="text-decoration: none;">
                        <span><i class="fas fa-sign-in-alt"></i> Login to Purchase</span>
                    </a>
                    <% } %>
                </div>
            </div>
            <%
                }

                if (!hasProducts) {
            %>
            <div class="no-products">
                <h3>No products found</h3>
                <p>Try selecting a different category or check back later.</p>
                <a href="products.jsp" class="back-to-all">
                    <i class="fas fa-arrow-left"></i> View All Products
                </a>
            </div>
            <%
                }
            } catch (Exception e) {
            %>
            <div class="no-products">
                <h3>Error loading products</h3>
                <p>We're having trouble loading the products. Please try again later.</p>
                <a href="products.jsp" class="back-to-all">
                    <i class="fas fa-arrow-left"></i> Try Again
                </a>
            </div>
            <%
                } finally {
                    if (rs != null) try { rs.close(); } catch (Exception e) {}
                    if (stmt != null) try { stmt.close(); } catch (Exception e) {}
                    if (conn != null) try { conn.close(); } catch (Exception e) {}
                }
            %>
        </div>
    </div>
</main>

<script>
    function filterProducts(category) {
        if (category === 'all') {
            location.href = 'products.jsp';
        } else {
            location.href = 'products.jsp?category=' + encodeURIComponent(category);
        }
    }

    function addToCart(productId) {
        const button = $(event.target).closest('.add-to-cart');
        const originalText = button.html();

        button.html('<span><i class="fas fa-spinner fa-spin"></i> Adding...</span>');
        button.prop('disabled', true);

        $.post('cart', {
            action: 'add',
            productId: productId,
            quantity: 1
        })
            .done(function(response) {
                if (response.success) {
                    button.html('<span><i class="fas fa-check"></i> Added!</span>');
                    setTimeout(() => {
                        button.html(originalText);
                        button.prop('disabled', false);
                    }, 2000);
                } else {
                    alert('Error adding product to cart');
                    button.html(originalText);
                    button.prop('disabled', false);
                }
            })
            .fail(function() {
                alert('Please login to add items to cart');
                window.location.href = 'login.jsp';
            });
    }

    // Set active filter based on URL parameter
    $(document).ready(function() {
        const urlParams = new URLSearchParams(window.location.search);
        const category = urlParams.get('category');

        if (category) {
            $('.filter-btn').removeClass('active');
            $('.filter-btn').each(function() {
                if ($(this).text() === category) {
                    $(this).addClass('active');
                }
            });
        }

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
</script>
</body>
</html>