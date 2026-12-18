<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.math.BigDecimal" %>
<%
    // Check if user is logged in
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer userId = (Integer) session.getAttribute("userId");
    String username = (String) session.getAttribute("username");
    if (username == null) {
        username = "Customer";
    }

    List<Map<String, Object>> orders = new ArrayList<>();

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, userId);
        ResultSet rs = stmt.executeQuery();

        while (rs.next()) {
            Map<String, Object> order = new HashMap<>();
            order.put("id", rs.getInt("id"));
            order.put("order_date", rs.getTimestamp("order_date"));
            order.put("status", rs.getString("status"));
            order.put("total_amount", rs.getBigDecimal("total_amount"));
            order.put("shipping_address", rs.getString("shipping_address"));
            order.put("shipping_city", rs.getString("shipping_city"));
            order.put("shipping_name", rs.getString("shipping_name"));
            orders.add(order);
        }

        rs.close();
        stmt.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - HomeAppliances</title>
    <link rel="icon" href="https://cdn-icons-png.flaticon.com/32/1946/1946488.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            line-height: 1.6;
            color: #2d3748;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
        }
        .header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
        }
        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
        }
        .logo {
            font-size: 2rem;
            font-weight: 800;
            color: white;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .nav-menu {
            display: flex;
            list-style: none;
            gap: 2.5rem;
            align-items: center;
        }
        .nav-menu a {
            text-decoration: none;
            color: rgba(255,255,255,0.9);
            font-weight: 500;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            transition: all 0.3s ease;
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
            border: none;
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        /* Cart button: White outline */
        .btn-outline {
            border: 2px solid white;
            color: white;
            background: transparent;
        }
        .btn-outline:hover {
            background: rgba(255,255,255,0.1);
        }

        /* Primary button: White background with purple text */
        .btn-primary {
            background: white;
            color: #7a5d91;
        }
        .btn-primary:hover {
            background: #f0f0f0;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        .btn-sm {
            padding: 0.5rem 1rem;
            font-size: 0.9rem;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 8rem 2rem 4rem;
        }
        .page-header {
            text-align: center;
            margin-bottom: 4rem;
        }
        .page-header h1 {
            font-size: 3rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, #7a5d91, #5c7aa3);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .page-header p {
            font-size: 1.2rem;
            color: #718096;
            max-width: 600px;
            margin: 0 auto;
        }
        .orders-container {
            background: white;
            padding: 3rem;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.08);
            position: relative;
            overflow: hidden;
        }

        .orders-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .empty-orders {
            text-align: center;
            padding: 4rem 2rem;
        }
        .empty-orders i {
            font-size: 5rem;
            color: #be93c5;
            margin-bottom: 1.5rem;
            opacity: 0.6;
        }
        .empty-orders h3 {
            font-size: 1.8rem;
            color: #2d3748;
            margin-bottom: 1rem;
            font-weight: 600;
        }
        .empty-orders p {
            color: #718096;
            margin-bottom: 2rem;
            font-size: 1.1rem;
            line-height: 1.6;
        }

        .order-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .order-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .order-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(190, 147, 197, 0.15);
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1.5rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid #e2e8f0;
        }
        .order-id {
            font-size: 1.3rem;
            font-weight: 600;
            color: #2d3748;
        }
        .order-date {
            color: #718096;
            font-size: 0.9rem;
            margin-top: 0.3rem;
        }
        .order-status {
            display: inline-block;
            padding: 0.4rem 1rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        .status-processing { background: #fff3cd; color: #856404; }
        .status-shipped { background: #dbeafe; color: #1e40af; }
        .status-delivered { background: #d1fae5; color: #065f46; }
        .status-cancelled { background: #fee2e2; color: #991b1b; }

        .order-details {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 1.5rem;
            margin-bottom: 1.5rem;
        }

        .detail-item {
            background: #f8fafc;
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
        }

        .detail-item label {
            display: block;
            color: #718096;
            font-size: 0.85rem;
            margin-bottom: 0.5rem;
            font-weight: 500;
        }

        .detail-item span {
            font-weight: 600;
            color: #2d3748;
            display: block;
        }

        .total-amount {
            color: #7a5d91 !important;
            font-size: 1.2rem;
        }

        .order-actions {
            text-align: right;
        }

        .orders-count {
            font-size: 1.1rem;
            color: #718096;
            margin-bottom: 2rem;
            font-weight: 500;
        }

        .orders-count strong {
            color: #7a5d91;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-menu {
                display: none;
            }

            .container {
                padding: 6rem 1rem 2rem;
            }

            .orders-container {
                padding: 2rem 1.5rem;
            }

            .page-header h1 {
                font-size: 2.5rem;
            }

            .order-details {
                grid-template-columns: 1fr;
                gap: 1rem;
            }

            .order-header {
                flex-direction: column;
                gap: 1rem;
                align-items: flex-start;
            }

            .order-actions {
                text-align: left;
            }
        }

        @media (max-width: 480px) {
            .nav-container {
                padding: 1rem;
            }

            .logo {
                font-size: 1.5rem;
            }

            .page-header h1 {
                font-size: 2rem;
            }

            .empty-orders i {
                font-size: 4rem;
            }

            .empty-orders h3 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
<header class="header">
    <nav class="nav-container">
        <a href="index.jsp" class="logo"><i class="fas fa-home"></i> HomeAppliances</a>
        <ul class="nav-menu">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="products.jsp">Products</a></li>
            <li><a href="orders.jsp" class="active">My Orders</a></li>
            <li><a href="user?action=logout">Logout (<%=username%>)</a></li>
        </ul>
        <div class="nav-actions">
            <a href="cart.jsp" class="btn btn-outline"><i class="fas fa-shopping-cart"></i> Cart</a>
        </div>
    </nav>
</header>

<main class="container">
    <div class="page-header">
        <h1>My Orders</h1>
        <p>Track and manage your orders with ease</p>
    </div>

    <div class="orders-container">
        <% if (orders.isEmpty()) { %>
        <div class="empty-orders">
            <i class="fas fa-shopping-bag"></i>
            <h3>No Orders Yet</h3>
            <p>You haven't placed any orders yet. Start shopping to see your orders here.</p>
            <a href="products.jsp" class="btn btn-primary">
                <i class="fas fa-shopping-bag"></i>
                Start Shopping
            </a>
        </div>
        <% } else { %>
        <div class="orders-count">
            You have <strong><%= orders.size() %></strong> order<%= orders.size() > 1 ? "s" : "" %>
        </div>

        <% for (Map<String, Object> order : orders) {
            String status = (String) order.get("status");
            String statusClass = "status-processing";
            if ("Delivered".equalsIgnoreCase(status)) {
                statusClass = "status-delivered";
            } else if ("Shipped".equalsIgnoreCase(status)) {
                statusClass = "status-shipped";
            } else if ("Cancelled".equalsIgnoreCase(status)) {
                statusClass = "status-cancelled";
            }
        %>
        <div class="order-card">
            <div class="order-header">
                <div>
                    <div class="order-id">Order #<%= order.get("id") %></div>
                    <div class="order-date"><%= order.get("order_date") %></div>
                </div>
                <span class="order-status <%= statusClass %>"><%= status %></span>
            </div>

            <div class="order-details">
                <div class="detail-item">
                    <label>Total Amount</label>
                    <span class="total-amount">₹<%= ((BigDecimal) order.get("total_amount")).setScale(2) %></span>
                </div>
                <div class="detail-item">
                    <label>Shipping To</label>
                    <span><%= order.get("shipping_name") %></span>
                </div>
                <div class="detail-item">
                    <label>Shipping Address</label>
                    <span><%= order.get("shipping_address") %>, <%= order.get("shipping_city") %></span>
                </div>
            </div>

            <div class="order-actions">
                <a href="order-details.jsp?id=<%= order.get("id") %>" class="btn btn-primary btn-sm">
                    <i class="fas fa-eye"></i> View Details
                </a>
            </div>
        </div>
        <% } %>
        <% } %>
    </div>
</main>

<script>
    // Update cart count on page load
    document.addEventListener('DOMContentLoaded', function() {
        fetch('cart?action=count')
            .then(response => response.json())
            .then(data => {
                const cartElements = document.querySelectorAll('[href*="cart"], .cart-count');
                cartElements.forEach(el => {
                    if (el.textContent.includes('Cart')) {
                        el.innerHTML = el.innerHTML.replace(/\([^)]*\)/, '(' + data.cartCount + ')');
                    } else if (el.classList.contains('cart-count')) {
                        el.textContent = data.cartCount;
                    }
                });
            });
    });
</script>
</body>
</html>