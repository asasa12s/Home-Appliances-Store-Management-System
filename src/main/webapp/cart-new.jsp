<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.util.*" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer userId = (Integer) session.getAttribute("userId");

    // Get cart from session
    @SuppressWarnings("unchecked")
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");

    // Calculate cart count
    int cartCount = 0;
    if (cart != null) {
        for (Integer qty : cart.values()) {
            cartCount += qty;
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart - HomeAppliances</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        /* Updated with YOUR color theme */
        .cart-page {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important; /* Your gradient */
            min-height: 100vh;
            padding: 2rem 0;
        }

        .cart-wrapper {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        .cart-title {
            text-align: center;
            color: white;
            margin-bottom: 3rem;
        }

        .cart-title h1 {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .cart-title p {
            font-size: 1.2rem;
            opacity: 0.9;
        }

        .cart-layout {
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 3rem;
        }

        .cart-items {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .cart-item-card {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            padding: 1.5rem;
            border: 2px solid rgba(190, 147, 197, 0.3); /* Your purple */
            border-radius: 15px;
            margin-bottom: 1.5rem;
            transition: all 0.3s ease;
        }

        .cart-item-card:hover {
            border-color: #be93c5; /* Your purple */
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(190, 147, 197, 0.2);
        }

        .item-img {
            width: 100px;
            height: 100px;
            border-radius: 12px;
            object-fit: cover;
        }

        .item-info {
            flex: 1;
        }

        .item-name {
            font-size: 1.2rem;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.5rem;
        }

        .item-category {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%) !important; /* Your gradient */
            color: white;
            padding: 0.2rem 0.8rem;
            border-radius: 20px;
            font-size: 0.8rem;
            display: inline-block;
            margin-bottom: 0.5rem;
        }

        .item-price {
            font-size: 1.1rem;
            font-weight: 600;
            color: #7a5d91 !important; /* Your purple */
        }

        .qty-section {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .qty-btn {
            width: 40px;
            height: 40px;
            border: none;
            background: #7a5d91 !important; /* Your purple */
            color: white;
            border-radius: 50%;
            cursor: pointer;
            font-size: 1.2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
        }

        .qty-btn:hover {
            background: #5c7aa3 !important; /* Your dark blue */
            transform: scale(1.1);
        }

        .qty-input {
            width: 60px;
            height: 40px;
            text-align: center;
            border: 2px solid #7a5d91; /* Your purple */
            border-radius: 10px;
            font-weight: 600;
            background: #f8fafc;
        }

        .remove-btn {
            background: #be93c5 !important; /* Your purple */
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .remove-btn:hover {
            background: #a87bb0 !important; /* Darker purple */
            transform: scale(1.05);
        }

        .cart-summary {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            height: fit-content;
            position: sticky;
            top: 2rem;
            border: 2px solid #7a5d91; /* Your purple */
        }

        .summary-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 1.5rem;
            text-align: center;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            padding: 1rem 0;
            border-bottom: 1px solid rgba(122, 93, 145, 0.2); /* Your purple */
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            padding: 1.5rem 0;
            font-size: 1.3rem;
            font-weight: 700;
            color: #2d3748;
            background: linear-gradient(135deg, rgba(190, 147, 197, 0.1) 0%, rgba(154, 171, 198, 0.1) 100%) !important; /* Your gradient */
            margin: 1rem -2rem;
            padding-left: 2rem;
            padding-right: 2rem;
            border-radius: 15px;
        }

        .checkout-btn {
            width: 100%;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important; /* Your gradient */
            color: white;
            border: none;
            padding: 1.2rem;
            border-radius: 15px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 1rem;
            text-decoration: none;
            display: block;
            text-align: center;
        }

        .checkout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(190, 147, 197, 0.3);
            color: white;
        }

        .continue-shopping {
            width: 100%;
            background: transparent;
            color: #7a5d91 !important; /* Your purple */
            border: 2px solid #7a5d91; /* Your purple */
            padding: 1rem;
            border-radius: 15px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 1rem;
            transition: all 0.3s ease;
            text-decoration: none;
            display: block;
            text-align: center;
        }

        .continue-shopping:hover {
            background: #7a5d91 !important; /* Your purple */
            color: white !important;
        }

        .empty-cart {
            text-align: center;
            padding: 4rem 2rem;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            border: 2px dashed #be93c5; /* Your purple */
        }

        .empty-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            color: #be93c5 !important; /* Your purple */
        }

        /* Header with your theme */
        header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%) !important; /* Your dark gradient */
        }

        .logo {
            color: white !important;
        }

        .nav-links a {
            color: rgba(255,255,255,0.9) !important;
        }

        .nav-links a:hover {
            color: white !important;
            background: rgba(255,255,255,0.15) !important;
        }

        .nav-links a.active {
            background: rgba(255,255,255,0.2) !important;
        }

        @media (max-width: 768px) {
            .cart-layout {
                grid-template-columns: 1fr;
                gap: 2rem;
            }

            .cart-item-card {
                flex-direction: column;
                text-align: center;
            }

            .cart-title h1 {
                font-size: 2rem;
            }
        }

        /* Price and total colors */
        .summary-row span:last-child {
            color: #7a5d91; /* Your purple */
            font-weight: 600;
        }

        .summary-total span:last-child {
            color: #7bc6cc !important; /* Your light blue */
        }

        .free-shipping-note {
            background: linear-gradient(135deg, rgba(123, 198, 204, 0.1) 0%, rgba(190, 147, 197, 0.1) 100%) !important;
            border-left: 4px solid #7bc6cc; /* Your light blue */
        }

        .free-shipping-note p {
            color: #2d3748 !important;
        }
    </style>
</head>
<body>
<header>
    <nav>
        <a href="index.jsp" class="logo">🏠 HomeAppliances</a>
        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="products.jsp">Products</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp">Contact</a></li>
            <li><a href="cart.jsp" class="active">🛒 Cart (<span id="cart-count-header"><%=cartCount%></span>)</a></li>
            <li><a href="orders.jsp">Orders</a></li>
            <li><a href="user?action=logout">Logout (<%=session.getAttribute("username")%>)</a></li>
        </ul>
    </nav>
</header>

<div class="cart-page">
    <div class="cart-wrapper">
        <div class="cart-title">
            <h1>🛒 Your Shopping Cart</h1>
            <p>Review your items and proceed to checkout</p>
        </div>

        <%
            BigDecimal total = BigDecimal.ZERO;
            boolean hasItems = false;
            int itemCount = 0;

            if (cart != null && !cart.isEmpty()) {
                hasItems = true;
                itemCount = cart.size();

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");
        %>

        <div class="cart-layout">
            <div class="cart-items">
                <h2 style="margin-bottom: 2rem; color: #2d3748;">Cart Items (<%=itemCount%>)</h2>
                <%
                    for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                        int productId = entry.getKey();
                        int quantity = entry.getValue();

                        String sql = "SELECT * FROM products WHERE id = ?";
                        PreparedStatement stmt = conn.prepareStatement(sql);
                        stmt.setInt(1, productId);
                        ResultSet rs = stmt.executeQuery();

                        if (rs.next()) {
                            BigDecimal itemPrice = rs.getBigDecimal("price");
                            BigDecimal subtotal = itemPrice.multiply(new BigDecimal(quantity));
                            total = total.add(subtotal);
                %>
                <div class="cart-item-card" data-product-id="<%= productId %>">
                    <img src="<%= rs.getString("image_url") != null ? rs.getString("image_url") : "https://via.placeholder.com/100x100/be93c5/white?text=" + rs.getString("name").replaceAll(" ", "+") %>"
                         alt="<%= rs.getString("name") %>" class="item-img">

                    <div class="item-info">
                        <div class="item-category"><%= rs.getString("category") %></div>
                        <div class="item-name"><%= rs.getString("name") %></div>
                        <div class="item-price">$<%= itemPrice.setScale(2, BigDecimal.ROUND_HALF_UP) %> each</div>
                    </div>

                    <div class="qty-section">
                        <button class="qty-btn decrease" onclick="updateQuantity(<%= productId %>, -1)">-</button>
                        <input type="number" class="qty-input" id="qty-<%= productId %>" value="<%= quantity %>" min="1" max="10" readonly>
                        <button class="qty-btn increase" onclick="updateQuantity(<%= productId %>, 1)">+</button>
                    </div>

                    <div style="text-align: right;">
                        <div style="font-size: 1.2rem; font-weight: 700; color: #7bc6cc; margin-bottom: 0.5rem;">
                            $<%= subtotal.setScale(2, BigDecimal.ROUND_HALF_UP) %>
                        </div>
                        <button class="remove-btn" onclick="removeItem(<%= productId %>)">
                            🗑️ Remove
                        </button>
                    </div>
                </div>
                <%
                        }
                        rs.close();
                        stmt.close();
                    }
                    conn.close();
                %>
            </div>

            <div class="cart-summary">
                <h3 class="summary-title">Order Summary</h3>

                <div class="summary-row">
                    <span>Items (<%= itemCount %>):</span>
                    <span>$<%= total.setScale(2, BigDecimal.ROUND_HALF_UP) %></span>
                </div>

                <div class="summary-row">
                    <span>Shipping:</span>
                    <span>
                            <% if (total.compareTo(new BigDecimal("500")) >= 0) { %>
                                <span style="color: #7bc6cc; font-weight: 600;">FREE</span>
                            <% } else { %>
                                $25.00
                            <% } %>
                        </span>
                </div>

                <div class="summary-row">
                    <span>Tax (10%):</span>
                    <span>$<%= total.multiply(new BigDecimal("0.10")).setScale(2, BigDecimal.ROUND_HALF_UP) %></span>
                </div>

                <div class="summary-total">
                    <span>Total:</span>
                    <span>$
                            <%
                                BigDecimal shipping = total.compareTo(new BigDecimal("500")) >= 0 ? BigDecimal.ZERO : new BigDecimal("25.00");
                                BigDecimal tax = total.multiply(new BigDecimal("0.10"));
                                BigDecimal finalTotal = total.add(shipping).add(tax);
                                out.print(finalTotal.setScale(2, BigDecimal.ROUND_HALF_UP));
                            %>
                        </span>
                </div>

                <% if (total.compareTo(new BigDecimal("500")) < 0) { %>
                <div class="free-shipping-note" style="background: #fef5e7; padding: 1rem; border-radius: 10px; margin: 1rem 0; text-align: center; border-left: 4px solid #7bc6cc;">
                    <p style="margin: 0; color: #744210; font-weight: 500;">
                        💡 Add $<%= new BigDecimal("500").subtract(total).setScale(2, BigDecimal.ROUND_HALF_UP) %> more for FREE shipping!
                    </p>
                </div>
                <% } %>

                <a href="checkout.jsp" class="checkout-btn">
                    🚀 Proceed to Checkout
                </a>
                <a href="products.jsp" class="continue-shopping">
                    🛍️ Continue Shopping
                </a>
            </div>
        </div>

        <%
        } catch (Exception e) {
        %>
        <div class="empty-cart">
            <h2 style="color: #e53e3e;">Error Loading Cart</h2>
            <p>Error: <%= e.getMessage() %></p>
            <a href="products.jsp" class="checkout-btn" style="display: inline-block; text-decoration: none;">
                Continue Shopping
            </a>
        </div>
        <%
            }
        } else {
        %>
        <div class="empty-cart">
            <div class="empty-icon">🛒</div>
            <h2 style="color: #2d3748; margin-bottom: 1rem;">Your cart is empty</h2>
            <p style="color: #718096; margin-bottom: 2rem;">Looks like you haven't added any items yet.</p>
            <a href="products.jsp" class="checkout-btn" style="display: inline-block; text-decoration: none;">
                Start Shopping
            </a>
        </div>
        <%
            }
        %>
    </div>
</div>

<script>
    function updateQuantity(productId, change) {
        const input = document.getElementById('qty-' + productId);
        let newQuantity = parseInt(input.value) + change;

        if (newQuantity >= 1 && newQuantity <= 10) {
            $.ajax({
                url: 'cart',
                method: 'POST',
                data: {
                    action: 'update',
                    productId: productId,
                    quantity: newQuantity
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