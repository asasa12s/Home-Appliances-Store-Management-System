<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
        body {
            font-family: 'Inter', sans-serif;
            line-height: 1.6;
            color: #2d3748;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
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
        .nav-menu a:hover {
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
            padding: 6rem 2rem 2rem;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .product-detail {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4rem;
            margin-bottom: 3rem;
            background: white;
            border-radius: 20px;
            padding: 3rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            position: relative;
            overflow: hidden;
        }

        .product-detail::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .product-image-container {
            position: relative;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f8fafc;
            min-height: 450px;
        }

        .product-image {
            width: 100%;
            height: auto;
            max-height: 450px;
            object-fit: contain;
            transition: transform 0.3s;
        }

        .product-image:hover {
            transform: scale(1.02);
        }

        .product-info h1 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #2d3748;
        }

        .product-category {
            background: #e0e7ff;
            color: #3730a3;
            padding: 0.4rem 1rem;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 1.5rem;
        }

        .product-price {
            font-size: 2.5rem;
            font-weight: 700;
            color: #38a169;
            margin-bottom: 2rem;
        }

        .product-description {
            color: #718096;
            margin-bottom: 2rem;
            line-height: 1.8;
            font-size: 1.1rem;
            padding: 1rem 0;
            border-top: 1px solid #e2e8f0;
            border-bottom: 1px solid #e2e8f0;
        }

        .quantity-selector {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 2rem;
            background: #f8fafc;
            padding: 1rem;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
        }

        .quantity-label {
            font-weight: 600;
            color: #2d3748;
        }

        .quantity-btn {
            width: 40px;
            height: 40px;
            border: 1px solid #e2e8f0;
            background: white;
            cursor: pointer;
            border-radius: 8px;
            font-size: 1.2rem;
            font-weight: 600;
            transition: all 0.3s;
        }

        .quantity-btn:hover {
            background: #7a5d91;
            color: white;
            border-color: #7a5d91;
        }

        .quantity-input {
            width: 60px;
            text-align: center;
            border: 2px solid #e2e8f0;
            padding: 0.5rem;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: 600;
        }

        .quantity-input:focus {
            outline: none;
            border-color: #7a5d91;
        }

        .add-to-cart-btn {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            padding: 1.2rem 2.5rem;
            border: none;
            border-radius: 12px;
            font-size: 1.2rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
            width: 100%;
        }

        .add-to-cart-btn::before {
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

        .add-to-cart-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(122, 93, 145, 0.3);
        }

        .add-to-cart-btn:hover::before {
            opacity: 1;
        }

        .add-to-cart-btn span {
            position: relative;
            z-index: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .stock-info {
            background: #f0fff4;
            color: #22543d;
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 1.5rem;
            border: 1px solid #9ae6b4;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .back-to-products {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            color: #7a5d91;
            text-decoration: none;
            font-weight: 600;
            margin-top: 2rem;
            transition: color 0.3s;
        }

        .back-to-products:hover {
            color: #5c7aa3;
        }

        .error-container {
            background: white;
            border-radius: 20px;
            padding: 4rem;
            text-align: center;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            position: relative;
            overflow: hidden;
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

        @media (max-width: 768px) {
            .nav-menu { display: none; }
            .product-detail {
                grid-template-columns: 1fr;
                gap: 2rem;
                padding: 2rem;
            }
            .product-info h1 {
                font-size: 2rem;
            }
            .product-price {
                font-size: 2rem;
            }
            .product-image-container {
                min-height: 300px;
            }
            .product-image {
                max-height: 300px;
            }
        }

        @media (max-width: 480px) {
            .nav {
                padding: 1rem;
            }
            .main {
                padding: 5rem 1rem 1rem;
            }
            .container {
                padding: 0;
            }
            .product-detail {
                padding: 1.5rem;
                border-radius: 15px;
            }
            .quantity-selector {
                flex-wrap: wrap;
            }
            .product-image-container {
                min-height: 250px;
            }
            .product-image {
                max-height: 250px;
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
            <li><a href="contact.jsp">Contact</a></li>
        </ul>
        <div class="nav-actions">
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
            <span style="color: rgba(255,255,255,0.9);">Welcome, <%=user%></span>

            <%-- Admin Panel Link --%>
            <% if ("admin".equals(role)) { %>
            <a href="admin?action=dashboard" class="btn btn-outline" style="background: rgba(255,255,255,0.2); color: white;">
                <i class="fas fa-cogs"></i> Admin Panel
            </a>
            <% } %>

            <a href="user?action=logout" class="btn btn-primary">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
            <% } else { %>
            <!-- LOGIN BUTTON: White outline -->
            <a href="login.jsp" class="btn btn-outline">
                <i class="fas fa-sign-in-alt"></i> Login
            </a>

            <!-- REGISTER BUTTON: White background with purple text -->
            <a href="register.jsp" class="btn btn-primary">
                <i class="fas fa-user-plus"></i> Register
            </a>
            <% } %>
        </div>
    </nav>
</header>

<main class="main">
    <div class="container">
        <%
            String productId = request.getParameter("id");
            if (productId != null) {
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                    String sql = "SELECT * FROM products WHERE id = ?";
                    stmt = conn.prepareStatement(sql);
                    stmt.setInt(1, Integer.parseInt(productId));
                    rs = stmt.executeQuery();

                    if (rs.next()) {
                        String name = rs.getString("name");
                        String category = rs.getString("category");
                        double price = rs.getDouble("price");
                        String description = rs.getString("description");
                        String image = rs.getString("image_url");
                        int stockQuantity = rs.getInt("stock_quantity");
        %>
        <div class="product-detail">
            <div class="product-image-container">
                <img src="<%= image != null ? image : "https://via.placeholder.com/600x450/f8f9fa/495057?text=" + name.replaceAll(" ", "+") %>"
                     alt="<%=name%>" class="product-image">
            </div>
            <div class="product-info">
                <h1><%=name%></h1>
                <span class="product-category"><%=category%></span>
                <div class="product-price">₹<%=String.format("%.2f", price)%></div>

                <% if (stockQuantity > 0) { %>
                <div class="stock-info">
                    <i class="fas fa-check-circle"></i>
                    In Stock: <%=stockQuantity%> units available
                </div>
                <% } else { %>
                <div class="stock-info" style="background: #fee2e2; color: #991b1b; border-color: #fecaca;">
                    <i class="fas fa-times-circle"></i>
                    Out of Stock
                </div>
                <% } %>

                <p class="product-description"><%=description != null ? description : "Premium quality appliance designed for modern homes. Built with cutting-edge technology and durable materials to ensure years of reliable service."%></p>

                <% if (stockQuantity > 0 && user != null) { %>
                <div class="quantity-selector">
                    <span class="quantity-label">Quantity:</span>
                    <button class="quantity-btn" onclick="changeQuantity(-1)">-</button>
                    <input type="number" id="quantity" class="quantity-input" value="1" min="1" max="<%=stockQuantity%>">
                    <button class="quantity-btn" onclick="changeQuantity(1)">+</button>
                </div>

                <button class="add-to-cart-btn" onclick="addToCart(<%=productId%>)">
                    <span><i class="fas fa-shopping-cart"></i> Add to Cart</span>
                </button>
                <% } else if (stockQuantity > 0) { %>
                <a href="login.jsp" class="add-to-cart-btn" style="text-decoration: none; text-align: center;">
                    <span><i class="fas fa-sign-in-alt"></i> Login to Purchase</span>
                </a>
                <% } else { %>
                <button class="add-to-cart-btn" style="background: #cbd5e1; cursor: not-allowed;" disabled>
                    <span><i class="fas fa-times-circle"></i> Out of Stock</span>
                </button>
                <% } %>

                <a href="products.jsp" class="back-to-products">
                    <i class="fas fa-arrow-left"></i> Back to Products
                </a>
            </div>
        </div>
        <%
        } else {
        %>
        <div class="error-container">
            <h2 style="color: #2d3748; margin-bottom: 1rem;">Product not found</h2>
            <p style="color: #718096; margin-bottom: 2rem;">The product you're looking for doesn't exist or has been removed.</p>
            <a href="products.jsp" class="btn btn-primary">
                <i class="fas fa-arrow-left"></i> Back to Products
            </a>
        </div>
        <%
            }
        } catch (Exception e) {
        %>
        <div class="error-container">
            <h2 style="color: #2d3748; margin-bottom: 1rem;">Error loading product</h2>
            <p style="color: #718096; margin-bottom: 2rem;">We encountered an error while loading the product details.</p>
            <a href="products.jsp" class="btn btn-primary">
                <i class="fas fa-arrow-left"></i> Back to Products
            </a>
        </div>
        <%
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception e) {}
                if (stmt != null) try { stmt.close(); } catch (Exception e) {}
                if (conn != null) try { conn.close(); } catch (Exception e) {}
            }
        } else {
        %>
        <div class="error-container">
            <h2 style="color: #2d3748; margin-bottom: 1rem;">No product specified</h2>
            <p style="color: #718096; margin-bottom: 2rem;">Please select a product to view details.</p>
            <a href="products.jsp" class="btn btn-primary">
                <i class="fas fa-arrow-left"></i> Back to Products
            </a>
        </div>
        <%
            }
        %>
    </div>
</main>

<script>
    function changeQuantity(change) {
        const quantityInput = document.getElementById('quantity');
        let currentValue = parseInt(quantityInput.value);
        let newValue = currentValue + change;
        let maxValue = parseInt(quantityInput.max);

        if (newValue >= 1 && newValue <= maxValue) {
            quantityInput.value = newValue;
        }
    }

    function addToCart(productId) {
        const quantity = document.getElementById('quantity').value;

        $.post('cart', {
            action: 'add',
            productId: productId,
            quantity: quantity
        }, function(response) {
            alert('Product added to cart!');
        }).fail(function() {
            alert('Error adding product to cart. Please try again.');
        });
    }
</script>
</body>
</html>