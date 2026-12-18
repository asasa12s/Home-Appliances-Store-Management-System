<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.math.BigDecimal" %>
<%
    // FIX: Check for userId instead of "user"
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String orderIdParam = request.getParameter("orderId");
    if (orderIdParam == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    int orderId = Integer.parseInt(orderIdParam);

    // Get username for display
    String username = (String) session.getAttribute("username");
    if (username == null) {
        username = "Customer";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmation - Home Appliances Store</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            color: #2d3748;
        }

        /* Header */
        header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            padding: 1rem 0;
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 700;
            color: white;
            text-decoration: none;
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

        /* Main Content */
        main {
            max-width: 1200px;
            margin: 3rem auto;
            padding: 0 2rem;
        }

        .confirmation-box {
            background: white;
            border-radius: 20px;
            padding: 3rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            margin: 2rem auto;
            max-width: 900px;
            position: relative;
            overflow: hidden;
            animation: fadeIn 0.6s ease;
        }

        .confirmation-box::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .success-icon {
            text-align: center;
            font-size: 5rem;
            color: #38a169;
            margin-bottom: 1.5rem;
            animation: bounce 1s ease infinite alternate;
        }

        @keyframes bounce {
            from { transform: translateY(0); }
            to { transform: translateY(-10px); }
        }

        .confirmation-title {
            text-align: center;
            margin-bottom: 1.5rem;
        }

        .confirmation-title h1 {
            font-size: 2.5rem;
            font-weight: 700;
            color: #38a169;
            margin-bottom: 0.5rem;
        }

        .confirmation-title p {
            font-size: 1.1rem;
            color: #718096;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        .order-details {
            background: linear-gradient(135deg, #f8fafc, #edf2f7);
            padding: 2rem;
            border-radius: 15px;
            margin: 2rem 0;
            border: 1px solid #e2e8f0;
        }

        .details-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
            margin-bottom: 2rem;
        }

        .detail-section h2 {
            font-size: 1.5rem;
            color: #2d3748;
            margin-bottom: 1rem;
            border-bottom: 2px solid #e2e8f0;
            padding-bottom: 0.5rem;
        }

        .detail-section p {
            margin-bottom: 0.75rem;
            color: #4a5568;
        }

        .detail-section strong {
            color: #7a5d91;
            font-weight: 600;
        }

        .status-badge {
            background: #d1fae5;
            color: #065f46;
            padding: 0.4rem 1rem;
            border-radius: 20px;
            font-weight: 600;
            display: inline-block;
        }

        .items-section {
            margin-top: 2rem;
        }

        .items-section h3 {
            font-size: 1.3rem;
            color: #2d3748;
            margin-bottom: 1rem;
            border-bottom: 2px solid #e2e8f0;
            padding-bottom: 0.5rem;
        }

        .item-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem;
            background: white;
            border-radius: 10px;
            margin-bottom: 0.75rem;
            border: 1px solid #e2e8f0;
            transition: all 0.3s;
        }

        .item-row:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }

        .item-info {
            flex: 1;
        }

        .item-name {
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.25rem;
        }

        .item-quantity {
            color: #718096;
            font-size: 0.9rem;
        }

        .item-price {
            font-weight: 700;
            color: #38a169;
            font-size: 1.1rem;
        }

        .total-section {
            text-align: right;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 2px solid #e2e8f0;
        }

        .total-amount {
            font-size: 1.5rem;
            font-weight: 700;
            color: #2d3748;
        }

        .total-value {
            color: #7a5d91;
            font-size: 1.8rem;
        }

        /* Buttons */
        .action-buttons {
            text-align: center;
            margin-top: 2rem;
            display: flex;
            gap: 1rem;
            justify-content: center;
        }

        .btn {
            padding: 1rem 2rem;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            border: none;
            cursor: pointer;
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

        /* Footer */
        footer {
            text-align: center;
            padding: 2rem;
            color: #718096;
            margin-top: 3rem;
        }

        /* Error Message */
        .error-box {
            background: #fee2e2;
            color: #dc2626;
            padding: 1.5rem;
            border-radius: 10px;
            margin: 1.5rem 0;
            border: 1px solid #fecaca;
        }

        .error-box h3 {
            margin-bottom: 0.5rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }

            .confirmation-box {
                padding: 2rem 1.5rem;
                margin: 1rem;
            }

            .details-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }

            .action-buttons {
                flex-direction: column;
                align-items: stretch;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 480px) {
            nav {
                padding: 0 1rem;
            }

            .logo {
                font-size: 1.5rem;
            }

            .confirmation-title h1 {
                font-size: 2rem;
            }

            .success-icon {
                font-size: 4rem;
            }
        }
    </style>
</head>
<body>
<header>
    <nav>
        <a href="index.jsp" class="logo">HomeAppliances</a>
        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="products.jsp">Products</a></li>
            <li><a href="orders.jsp">My Orders</a></li>
            <li><a href="user?action=logout">Logout (<%=username%>)</a></li>
        </ul>
    </nav>
</header>

<main>
    <div class="confirmation-box">
        <div class="success-icon">✅</div>

        <div class="confirmation-title">
            <h1>Order Confirmed!</h1>
            <p>Thank you for your purchase. Your order has been successfully placed.</p>
            <p>An email confirmation has been sent to your registered email address.</p>
        </div>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                String orderSql = "SELECT * FROM orders WHERE id = ?";
                PreparedStatement orderStmt = conn.prepareStatement(orderSql);
                orderStmt.setInt(1, orderId);
                ResultSet orderRs = orderStmt.executeQuery();

                if (orderRs.next()) {
        %>
        <div class="order-details">
            <div class="details-grid">
                <div class="detail-section">
                    <h2>Order Information</h2>
                    <p><strong>Order ID:</strong> #<%= orderId %></p>
                    <p><strong>Order Date:</strong> <%= orderRs.getTimestamp("order_date") %></p>
                    <p><strong>Status:</strong> <span class="status-badge"><%= orderRs.getString("status") %></span></p>
                </div>
                <div class="detail-section">
                    <h2>Shipping Information</h2>
                    <p><strong>Recipient:</strong> <%= orderRs.getString("shipping_name") %></p>
                    <p><strong>Address:</strong> <%= orderRs.getString("shipping_address") %>, <%= orderRs.getString("shipping_city") %> <%= orderRs.getString("shipping_zip") %></p>
                    <p><strong>Phone:</strong> <%= orderRs.getString("shipping_phone") %></p>
                </div>
            </div>

            <div class="items-section">
                <h3>Items Ordered</h3>
                <%
                    String itemsSql = "SELECT oi.*, p.name FROM order_items oi " +
                            "JOIN products p ON oi.product_id = p.id WHERE oi.order_id = ?";
                    PreparedStatement itemsStmt = conn.prepareStatement(itemsSql);
                    itemsStmt.setInt(1, orderId);
                    ResultSet itemsRs = itemsStmt.executeQuery();

                    while (itemsRs.next()) {
                        BigDecimal price = itemsRs.getBigDecimal("price");
                        int quantity = itemsRs.getInt("quantity");
                        BigDecimal subtotal = price.multiply(new BigDecimal(quantity));
                %>
                <div class="item-row">
                    <div class="item-info">
                        <div class="item-name"><%= itemsRs.getString("name") %></div>
                        <div class="item-quantity">Quantity: <%= quantity %></div>
                    </div>
                    <div class="item-price">
                        ₹<%= subtotal.setScale(2) %>
                    </div>
                </div>
                <%
                    }
                    itemsRs.close();
                    itemsStmt.close();
                %>
            </div>

            <div class="total-section">
                <div class="total-amount">
                    Total Amount: <span class="total-value">₹<%= orderRs.getBigDecimal("total_amount").setScale(2) %></span>
                </div>
            </div>
        </div>
        <%
            }

            orderRs.close();
            orderStmt.close();
            conn.close();

        } catch (Exception e) {
        %>
        <div class="error-box">
            <h3>Error Loading Order Details</h3>
            <p>Error: <%= e.getMessage() %></p>
        </div>
        <%
            }
        %>

        <div class="action-buttons">
            <a href="orders.jsp" class="btn btn-primary">
                <span>📋 View All Orders</span>
            </a>
            <a href="products.jsp" class="btn btn-secondary">
                <span>🛍️ Continue Shopping</span>
            </a>
        </div>
    </div>
</main>

<footer>
    <p>&copy; 2026 HomeAppliances. All rights reserved. | Premium Home Solutions</p>
</footer>

<script>
    $(document).ready(function() {
        // Add animation
        $('.confirmation-box').hide().fadeIn(800);

        // Update cart count to 0 since cart was cleared
        $.ajax({
            url: 'cart?action=count',
            method: 'GET',
            dataType: 'json',
            success: function(response) {
                // Update cart count in navigation if it exists
                const cartElements = document.querySelectorAll('[href*="cart"], .cart-count');
                cartElements.forEach(el => {
                    if (el.textContent.includes('Cart')) {
                        el.innerHTML = el.innerHTML.replace(/\([^)]*\)/, '(' + response.cartCount + ')');
                    }
                });
            }
        });
    });
</script>
</body>
</html>