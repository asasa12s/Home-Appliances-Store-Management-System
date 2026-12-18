<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.math.BigDecimal" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String orderIdParam = request.getParameter("id");
    if (orderIdParam == null) {
        response.sendRedirect("orders.jsp");
        return;
    }
    int orderId = Integer.parseInt(orderIdParam);
    Integer userId = (Integer) session.getAttribute("userId");
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Details - Home Appliances Store</title>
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
            max-width: 1000px;
            margin: 3rem auto;
            padding: 0 2rem;
        }

        .order-container {
            background: white;
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            position: relative;
            overflow: hidden;
        }

        .order-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 2rem;
            color: #2d3748;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-align: center;
        }

        .order-info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
            margin-bottom: 3rem;
            background: linear-gradient(135deg, #f8fafc, #edf2f7);
            padding: 2rem;
            border-radius: 15px;
            border: 1px solid #e2e8f0;
        }

        .info-section h2 {
            font-size: 1.5rem;
            color: #2d3748;
            margin-bottom: 1.5rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #7a5d91;
        }

        .info-row {
            margin-bottom: 1rem;
        }

        .info-row strong {
            color: #7a5d91;
            font-weight: 600;
            display: inline-block;
            width: 140px;
        }

        .status-badge {
            background: #d1fae5;
            color: #065f46;
            padding: 0.4rem 1.2rem;
            border-radius: 20px;
            font-weight: 600;
            display: inline-block;
            font-size: 0.9rem;
        }

        .items-section {
            margin: 3rem 0;
        }

        .items-section h2 {
            font-size: 1.8rem;
            color: #2d3748;
            margin-bottom: 1.5rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #e2e8f0;
        }

        .items-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }

        .items-table thead {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
        }

        .items-table th {
            padding: 1.2rem;
            text-align: left;
            font-weight: 600;
            font-size: 1rem;
        }

        .items-table tbody tr {
            border-bottom: 1px solid #e2e8f0;
            transition: background 0.3s;
        }

        .items-table tbody tr:hover {
            background: #f8fafc;
        }

        .items-table td {
            padding: 1.2rem;
        }

        .product-cell {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .product-image {
            width: 70px;
            height: 70px;
            object-fit: cover;
            border-radius: 8px;
            background: #f8fafc;
        }

        .product-name {
            font-weight: 600;
            color: #2d3748;
        }

        .price-cell {
            text-align: right;
            font-weight: 500;
        }

        .subtotal-cell {
            text-align: right;
            font-weight: 700;
            color: #38a169;
        }

        .total-row {
            background: linear-gradient(135deg, #f8fafc, #edf2f7);
            font-weight: 700;
            font-size: 1.2rem;
        }

        .total-label {
            text-align: right;
            color: #2d3748;
        }

        .total-value {
            color: #7a5d91;
            font-size: 1.3rem;
        }

        /* Buttons */
        .action-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            margin-top: 3rem;
            padding-top: 2rem;
            border-top: 1px solid #e2e8f0;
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
        .error-message {
            background: #fee2e2;
            color: #dc2626;
            padding: 1.5rem;
            border-radius: 10px;
            margin: 2rem 0;
            border: 1px solid #fecaca;
            text-align: center;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }

            .order-info-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
                padding: 1.5rem;
            }

            .order-container {
                padding: 1.5rem;
            }

            .items-table {
                display: block;
                overflow-x: auto;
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

            .page-title {
                font-size: 2rem;
            }

            .product-cell {
                flex-direction: column;
                align-items: flex-start;
                gap: 0.5rem;
            }

            .product-image {
                width: 60px;
                height: 60px;
            }
        }
    </style>
</head>
<body>
<header>
    <nav>
        <a href="index" class="logo">HomeAppliances</a>
        <ul class="nav-links">
            <li><a href="index">Home</a></li>
            <li><a href="products">Products</a></li>
            <li><a href="cart">🛒 Cart (<span class="cart-count">0</span>)</a></li>
            <li><a href="orders">Orders</a></li>
            <li><a href="user?action=logout">Logout (<%=username%>)</a></li>
        </ul>
    </nav>
</header>

<main>
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

            // Verify order belongs to user
            String orderSql = "SELECT * FROM orders WHERE id = ? AND user_id = ?";
            PreparedStatement orderStmt = conn.prepareStatement(orderSql);
            orderStmt.setInt(1, orderId);
            orderStmt.setInt(2, userId);
            ResultSet orderRs = orderStmt.executeQuery();

            if (orderRs.next()) {
    %>
    <div class="order-container">
        <h1 class="page-title">Order Details</h1>

        <div class="order-info-grid">
            <div class="info-section">
                <h2>📋 Order Information</h2>
                <div class="info-row">
                    <strong>Order ID:</strong> #<%= orderId %>
                </div>
                <div class="info-row">
                    <strong>Order Date:</strong> <%= orderRs.getTimestamp("order_date") %>
                </div>
                <div class="info-row">
                    <strong>Status:</strong>
                    <span class="status-badge"><%= orderRs.getString("status") %></span>
                </div>
                <div class="info-row">
                    <strong>Total Amount:</strong> ₹<%= orderRs.getBigDecimal("total_amount").setScale(2) %>
                </div>
            </div>

            <div class="info-section">
                <h2>🚚 Shipping Address</h2>
                <div class="info-row">
                    <strong>Recipient:</strong>
                    <%= orderRs.getString("shipping_name") != null ? orderRs.getString("shipping_name") : username %>
                </div>
                <div class="info-row">
                    <strong>Address:</strong>
                    <%= orderRs.getString("shipping_address") != null ? orderRs.getString("shipping_address") : "Address not specified" %>
                </div>
                <div class="info-row">
                    <strong>City:</strong>
                    <%= orderRs.getString("shipping_city") != null ? orderRs.getString("shipping_city") : "City not specified" %>
                </div>
                <div class="info-row">
                    <strong>Phone:</strong>
                    <%= orderRs.getString("shipping_phone") != null ? orderRs.getString("shipping_phone") : "Phone not specified" %>
                </div>
            </div>
        </div>

        <div class="items-section">
            <h2>🛍️ Items Ordered</h2>
            <table class="items-table">
                <thead>
                <tr>
                    <th style="width: 45%;">Product</th>
                    <th style="width: 15%;">Quantity</th>
                    <th style="width: 20%;">Price</th>
                    <th style="width: 20%;">Subtotal</th>
                </tr>
                </thead>
                <tbody>
                <%
                    String itemsSql = "SELECT oi.*, p.name, p.image_url FROM order_items oi " +
                            "JOIN products p ON oi.product_id = p.id WHERE oi.order_id = ?";
                    PreparedStatement itemsStmt = conn.prepareStatement(itemsSql);
                    itemsStmt.setInt(1, orderId);
                    ResultSet itemsRs = itemsStmt.executeQuery();

                    while (itemsRs.next()) {
                        BigDecimal price = itemsRs.getBigDecimal("price");
                        int quantity = itemsRs.getInt("quantity");
                        BigDecimal subtotal = price.multiply(new BigDecimal(quantity));
                %>
                <tr>
                    <td>
                        <div class="product-cell">
                            <img src="<%= itemsRs.getString("image_url") != null ? itemsRs.getString("image_url") : "https://via.placeholder.com/70x70/f8f9fa/495057?text=Product" %>"
                                 alt="<%= itemsRs.getString("name") %>" class="product-image">
                            <span class="product-name"><%= itemsRs.getString("name") %></span>
                        </div>
                    </td>
                    <td style="text-align: center;"><%= quantity %></td>
                    <td class="price-cell">₹<%= price.setScale(2) %></td>
                    <td class="subtotal-cell">₹<%= subtotal.setScale(2) %></td>
                </tr>
                <%
                    }
                %>
                </tbody>
                <tfoot>
                <tr class="total-row">
                    <td colspan="3" class="total-label">Total Amount:</td>
                    <td class="total-value">₹<%= orderRs.getBigDecimal("total_amount").setScale(2) %></td>
                </tr>
                </tfoot>
            </table>
        </div>

        <div class="action-buttons">
            <a href="orders" class="btn btn-secondary">
                <span>← Back to Orders</span>
            </a>
            <a href="products" class="btn btn-primary">
                <span>🛍️ Continue Shopping</span>
            </a>
        </div>
    </div>
    <%
    } else {
    %>
    <div class="error-message">
        <h3>⚠️ Order Not Found</h3>
        <p>This order does not exist or you don't have permission to view it.</p>
        <a href="orders" class="btn btn-secondary" style="margin-top: 1rem;">Back to Orders</a>
    </div>
    <%
        }
        conn.close();
    } catch (Exception e) {
    %>
    <div class="error-message">
        <h3>⚠️ Error Loading Order</h3>
        <p>Error: <%= e.getMessage() %></p>
    </div>
    <%
        }
    %>
</main>

<footer>
    <p>&copy; 2026 HomeAppliances. All rights reserved. | Premium Home Solutions</p>
</footer>

<script>
    $(document).ready(function() {
        // Add animation to order container
        $('.order-container').hide().fadeIn(800);

        // Update cart count
        updateCartCount();
    });

    function updateCartCount() {
        $.ajax({
            url: 'cart?action=count',
            method: 'GET',
            dataType: 'json',
            success: function(response) {
                $('.cart-count').text(response.cartCount || 0);
            }
        });
    }
</script>
</body>
</html>