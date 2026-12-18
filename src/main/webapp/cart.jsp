<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            line-height: 1.6;
            color: #2d3748;
            background: #ffffff !important; /* WHITE BACKGROUND */
        }

        /* HEADER - Updated with your theme */
        .header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%) !important;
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
            color: white !important;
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
            padding: 0.5rem 1.5rem;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
        }
        .btn-primary {
            background: white !important;
            color: #7a5d91 !important;
        }
        .btn-primary:hover {
            background: #f0f0f0 !important;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .btn-outline {
            border: 1px solid white;
            color: white;
            background: transparent;
        }
        .btn-outline:hover {
            background: rgba(255,255,255,0.1);
        }

        /* MAIN CONTENT */
        .main { padding: 6rem 2rem 2rem; }
        .container { max-width: 1000px; margin: 0 auto; }
        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 2rem;
            color: #2d3748;
        }

        /* CART CONTAINER */
        .cart-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            overflow: hidden;
            border: 1px solid rgba(122, 93, 145, 0.2);
        }
        .cart-item {
            display: grid;
            grid-template-columns: 100px 1fr auto auto auto;
            gap: 1rem;
            padding: 1.5rem;
            border-bottom: 1px solid rgba(122, 93, 145, 0.2);
            align-items: center;
        }
        .cart-item:last-child { border-bottom: none; }
        .cart-item:hover {
            background: linear-gradient(135deg, rgba(190, 147, 197, 0.05) 0%, rgba(154, 171, 198, 0.05) 100%);
        }
        .item-image {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
        }
        .item-info h3 {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: #2d3748;
        }
        .item-info p {
            color: #718096;
            font-size: 0.9rem;
        }
        .item-price {
            font-size: 1.2rem;
            font-weight: 600;
            color: #7a5d91 !important; /* Your theme color */
        }
        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .quantity-btn {
            width: 30px;
            height: 30px;
            border: 1px solid #7a5d91; /* Your theme color */
            background: white;
            cursor: pointer;
            border-radius: 4px;
            color: #7a5d91;
        }
        .quantity-btn:hover {
            background: #7a5d91;
            color: white;
        }
        .quantity-input {
            width: 50px;
            text-align: center;
            border: 1px solid #7a5d91; /* Your theme color */
            padding: 0.25rem;
            border-radius: 4px;
            background: #f8fafc;
        }
        .remove-btn {
            background: #be93c5 !important; /* Your theme color */
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            cursor: pointer;
        }
        .remove-btn:hover {
            background: #a87bb0 !important;
        }

        /* CART SUMMARY */
        .cart-summary {
            background: #f8fafc;
            padding: 2rem;
            border-top: 2px solid #7a5d91;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
        }
        .summary-row.total {
            font-size: 1.2rem;
            font-weight: 700;
            border-top: 1px solid #e2e8f0;
            padding-top: 1rem;
            color: #2d3748;
        }
        .checkout-btn {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important; /* Your gradient */
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 1rem;
            transition: all 0.3s;
        }
        .checkout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(190, 147, 197, 0.3);
        }

        /* EMPTY CART */
        .empty-cart {
            text-align: center;
            padding: 4rem 2rem;
            background: white;
            border: 2px dashed #be93c5;
            border-radius: 12px;
        }
        .empty-cart h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: #2d3748;
        }
        .continue-shopping {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important;
            color: white;
            padding: 1rem 2rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            display: inline-block;
            margin-top: 1rem;
        }
        .continue-shopping:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(190, 147, 197, 0.3);
        }

        @media (max-width: 768px) {
            .nav-menu { display: none; }
            .cart-item { grid-template-columns: 80px 1fr; gap: 1rem; }
            .cart-item > div:nth-child(3), .cart-item > div:nth-child(4), .cart-item > div:nth-child(5) { grid-column: 1 / -1; justify-self: start; }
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
                if (userSession != null && userSession.getAttribute("userId") != null) {
                    String username = (String) userSession.getAttribute("username");

                    // Get cart count from session
                    @SuppressWarnings("unchecked")
                    Map<Integer, Integer> cartSession = (Map<Integer, Integer>) userSession.getAttribute("cart");
                    int cartCount = 0;
                    if (cartSession != null) {
                        for (Integer qty : cartSession.values()) {
                            cartCount += qty;
                        }
                    }
            %>
            <span style="color: rgba(255,255,255,0.9);">Welcome, <%=username%></span>
            <a href="cart.jsp" style="position: relative; text-decoration: none; color: rgba(255,255,255,0.9); padding: 0.5rem;">
                🛒 Cart (<span id="cart-count-header"><%=cartCount%></span>)
            </a>
            <a href="user?action=logout" class="btn btn-primary">Logout</a>
            <%
                } else {
                    response.sendRedirect("login.jsp");
                    return;
                }
            %>
        </div>
    </nav>
</header>

<main class="main">
    <div class="container">
        <h1 class="page-title">Shopping Cart</h1>

        <%
            @SuppressWarnings("unchecked")
            Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");

            if (cart == null || cart.isEmpty()) {
        %>
        <div class="empty-cart">
            <h3>Your cart is empty</h3>
            <p>Add some products to get started!</p>
            <br>
            <a href="products.jsp" class="continue-shopping">Continue Shopping</a>
        </div>
        <%
        } else {
            Connection conn = null;
            PreparedStatement stmt = null;
            ResultSet rs = null;
            double total = 0;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");
        %>
        <div class="cart-container">
            <%
                for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                    int productId = entry.getKey();
                    int quantity = entry.getValue();

                    String sql = "SELECT * FROM products WHERE id = ?";
                    stmt = conn.prepareStatement(sql);
                    stmt.setInt(1, productId);
                    rs = stmt.executeQuery();

                    if (rs.next()) {
                        String name = rs.getString("name");
                        String category = rs.getString("category");
                        double price = rs.getDouble("price");
                        String image = rs.getString("image_url");
                        double itemTotal = price * quantity;
                        total += itemTotal;
            %>
            <div class="cart-item" data-product-id="<%=productId%>">
                <img src="<%=image%>" alt="<%=name%>" class="item-image">
                <div class="item-info">
                    <h3><%=name%></h3>
                    <p><%=category%></p>
                </div>
                <div class="item-price">$<%=String.format("%.2f", price)%></div>
                <div class="quantity-controls">
                    <button class="quantity-btn minus-btn" onclick="updateQuantity(<%=productId%>, -1)">-</button>
                    <input type="number" class="quantity-input" id="qty-<%=productId%>" value="<%=quantity%>" min="1" max="10"
                           onchange="setQuantity(<%=productId%>, this.value)">
                    <button class="quantity-btn plus-btn" onclick="updateQuantity(<%=productId%>, 1)">+</button>
                </div>
                <button class="remove-btn" onclick="removeItem(<%=productId%>)">Remove</button>
            </div>
            <%
                    }
                }
            %>
            <div class="cart-summary">
                <div class="summary-row">
                    <span>Subtotal:</span>
                    <span id="subtotal">$<%=String.format("%.2f", total)%></span>
                </div>
                <div class="summary-row">
                    <span>Shipping:</span>
                    <span><%=total >= 500 ? "Free" : "$25.00"%></span>
                </div>
                <div class="summary-row total">
                    <span>Total:</span>
                    <span id="total">$<%=String.format("%.2f", total + (total >= 500 ? 0 : 25))%></span>
                </div>
                <button class="checkout-btn" onclick="location.href='checkout.jsp'">Proceed to Checkout</button>
            </div>
        </div>
        <%
                } catch (Exception e) {
                    out.println("<p>Error loading cart: " + e.getMessage() + "</p>");
                } finally {
                    if (rs != null) try { rs.close(); } catch (Exception e) {}
                    if (stmt != null) try { stmt.close(); } catch (Exception e) {}
                    if (conn != null) try { conn.close(); } catch (Exception e) {}
                }
            }
        %>
    </div>
</main>

<script>
    function updateQuantity(productId, change) {
        const input = document.getElementById('qty-' + productId);
        let newQuantity = parseInt(input.value) + change;

        if (newQuantity >= 1 && newQuantity <= 10) {
            setQuantity(productId, newQuantity);
        }
    }

    function setQuantity(productId, quantity) {
        if (quantity < 1 || quantity > 10) return;

        $.ajax({
            url: 'cart',
            method: 'POST',
            data: {
                action: 'update',
                productId: productId,
                quantity: quantity
            },
            dataType: 'json',
            success: function(response) {
                if (response.success) {
                    document.getElementById('cart-count-header').textContent = response.cartCount;
                    location.reload();
                }
            },
            error: function(xhr, status, error) {
                alert('Error updating quantity: ' + error);
            }
        });
    }

    function removeItem(productId) {
        if (confirm('Remove this item from cart?')) {
            $.ajax({
                url: 'cart',
                method: 'POST',
                data: {
                    action: 'remove',
                    productId: productId
                },
                dataType: 'json',
                success: function(response) {
                    if (response.success) {
                        document.getElementById('cart-count-header').textContent = response.cartCount;
                        location.reload();
                    }
                },
                error: function(xhr, status, error) {
                    alert('Error removing item: ' + error);
                }
            });
        }
    }
</script>
</body>
</html>