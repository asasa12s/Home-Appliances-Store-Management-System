<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.sql.*" %>
<%
    // Admin check
    if (session.getAttribute("role") == null || !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    String contextPath = request.getContextPath();
    String action = request.getParameter("action");
    if (action == null) action = "dashboard";

    // Database connection parameters
    String DB_URL = "jdbc:mysql://localhost:3306/home_appliances_db";
    String DB_USER = "root";
    String DB_PASSWORD = "121999";

    // Variables to store data
    Map<String, Integer> stats = new HashMap<>();
    List<Map<String, Object>> recentOrders = new ArrayList<>();
    List<Map<String, Object>> products = new ArrayList<>();
    List<Map<String, Object>> orders = new ArrayList<>();
    List<Map<String, Object>> users = new ArrayList<>();
    List<Map<String, Object>> messages = new ArrayList<>();
    Map<String, Object> singleProduct = new HashMap<>();
    Map<String, Object> singleOrder = new HashMap<>();
    List<Map<String, Object>> orderItems = new ArrayList<>();
    Map<String, Object> singleUser = new HashMap<>();

    Connection conn = null;

    try {
        // Load database driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

        // Load data based on action
        if ("dashboard".equals(action)) {
            // Load statistics
            String[] statQueries = {
                    "SELECT COUNT(*) FROM products",
                    "SELECT COUNT(*) FROM orders",
                    "SELECT COUNT(*) FROM users",
                    "SELECT COALESCE(SUM(total_amount), 0) FROM orders WHERE status='delivered'"
            };

            String[] statNames = {"totalProducts", "totalOrders", "totalUsers", "totalRevenue"};

            for (int i = 0; i < statQueries.length; i++) {
                PreparedStatement stmt = conn.prepareStatement(statQueries[i]);
                ResultSet rs = stmt.executeQuery();
                if (rs.next()) {
                    stats.put(statNames[i], rs.getInt(1));
                }
                rs.close();
                stmt.close();
            }

            // Load recent orders
            String ordersSql = "SELECT o.*, u.username FROM orders o JOIN users u ON o.user_id = u.id ORDER BY o.order_date DESC LIMIT 10";
            PreparedStatement ordersStmt = conn.prepareStatement(ordersSql);
            ResultSet ordersRs = ordersStmt.executeQuery();

            while (ordersRs.next()) {
                Map<String, Object> order = new HashMap<>();
                order.put("id", ordersRs.getInt("id"));
                order.put("username", ordersRs.getString("username"));
                order.put("total_amount", ordersRs.getBigDecimal("total_amount"));
                order.put("status", ordersRs.getString("status"));
                order.put("order_date", ordersRs.getTimestamp("order_date"));
                recentOrders.add(order);
            }
            ordersRs.close();
            ordersStmt.close();

        } else if ("products".equals(action)) {
            // Load all products
            String sql = "SELECT * FROM products ORDER BY created_at DESC";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> product = new HashMap<>();
                product.put("id", rs.getInt("id"));
                product.put("name", rs.getString("name"));
                product.put("description", rs.getString("description"));
                product.put("category", rs.getString("category"));
                product.put("price", rs.getBigDecimal("price"));
                product.put("stock_quantity", rs.getInt("stock_quantity"));
                product.put("image_url", rs.getString("image_url"));
                product.put("created_at", rs.getTimestamp("created_at"));
                products.add(product);
            }
            rs.close();
            stmt.close();

        } else if ("product-form".equals(action)) {
            String id = request.getParameter("id");
            if (id != null && !id.isEmpty()) {
                String sql = "SELECT * FROM products WHERE id = ?";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setInt(1, Integer.parseInt(id));
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    singleProduct.put("id", rs.getInt("id"));
                    singleProduct.put("name", rs.getString("name"));
                    singleProduct.put("description", rs.getString("description"));
                    singleProduct.put("category", rs.getString("category"));
                    singleProduct.put("price", rs.getBigDecimal("price"));
                    singleProduct.put("stock_quantity", rs.getInt("stock_quantity"));
                    singleProduct.put("image_url", rs.getString("image_url"));
                }
                rs.close();
                stmt.close();
            }

        } else if ("orders".equals(action)) {
            // Load all orders
            String sql = "SELECT o.*, u.username FROM orders o JOIN users u ON o.user_id = u.id ORDER BY o.order_date DESC";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> order = new HashMap<>();
                order.put("id", rs.getInt("id"));
                order.put("username", rs.getString("username"));
                order.put("total_amount", rs.getBigDecimal("total_amount"));
                order.put("status", rs.getString("status"));
                order.put("order_date", rs.getTimestamp("order_date"));
                orders.add(order);
            }
            rs.close();
            stmt.close();

        } else if ("order-details".equals(action)) {
            String orderId = request.getParameter("id");
            if (orderId != null && !orderId.isEmpty()) {
                // Load order details
                String orderSql = "SELECT o.*, u.username, u.email, u.full_name FROM orders o " +
                        "JOIN users u ON o.user_id = u.id WHERE o.id = ?";
                PreparedStatement orderStmt = conn.prepareStatement(orderSql);
                orderStmt.setInt(1, Integer.parseInt(orderId));
                ResultSet orderRs = orderStmt.executeQuery();

                if (orderRs.next()) {
                    singleOrder.put("id", orderRs.getInt("id"));
                    singleOrder.put("username", orderRs.getString("username"));
                    singleOrder.put("email", orderRs.getString("email"));
                    singleOrder.put("full_name", orderRs.getString("full_name"));
                    singleOrder.put("total_amount", orderRs.getBigDecimal("total_amount"));
                    singleOrder.put("status", orderRs.getString("status"));
                    singleOrder.put("order_date", orderRs.getTimestamp("order_date"));
                    singleOrder.put("shipping_address", orderRs.getString("shipping_address"));
                }
                orderRs.close();
                orderStmt.close();

                // Load order items
                String itemsSql = "SELECT oi.*, p.name, p.image_url FROM order_items oi " +
                        "JOIN products p ON oi.product_id = p.id WHERE oi.order_id = ?";
                PreparedStatement itemsStmt = conn.prepareStatement(itemsSql);
                itemsStmt.setInt(1, Integer.parseInt(orderId));
                ResultSet itemsRs = itemsStmt.executeQuery();

                while (itemsRs.next()) {
                    Map<String, Object> item = new HashMap<>();
                    item.put("product_id", itemsRs.getInt("product_id"));
                    item.put("name", itemsRs.getString("name"));
                    item.put("quantity", itemsRs.getInt("quantity"));
                    item.put("price", itemsRs.getBigDecimal("price"));
                    item.put("image_url", itemsRs.getString("image_url"));
                    orderItems.add(item);
                }
                itemsRs.close();
                itemsStmt.close();
            }

        } else if ("users".equals(action)) {
            // Load all users
            String sql = "SELECT id, username, email, full_name, role, phone, address, created_at FROM users ORDER BY created_at DESC";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> user = new HashMap<>();
                user.put("id", rs.getInt("id"));
                user.put("username", rs.getString("username"));
                user.put("email", rs.getString("email"));
                user.put("full_name", rs.getString("full_name"));
                user.put("role", rs.getString("role"));
                user.put("phone", rs.getString("phone"));
                user.put("address", rs.getString("address"));
                user.put("created_at", rs.getTimestamp("created_at"));
                users.add(user);
            }
            rs.close();
            stmt.close();

        } else if ("user-details".equals(action)) {
            String userId = request.getParameter("id");
            if (userId != null && !userId.isEmpty()) {
                // Load user details
                String userSql = "SELECT * FROM users WHERE id = ?";
                PreparedStatement userStmt = conn.prepareStatement(userSql);
                userStmt.setInt(1, Integer.parseInt(userId));
                ResultSet userRs = userStmt.executeQuery();

                if (userRs.next()) {
                    singleUser.put("id", userRs.getInt("id"));
                    singleUser.put("username", userRs.getString("username"));
                    singleUser.put("email", userRs.getString("email"));
                    singleUser.put("full_name", userRs.getString("full_name"));
                    singleUser.put("role", userRs.getString("role"));
                    singleUser.put("phone", userRs.getString("phone"));
                    singleUser.put("address", userRs.getString("address"));
                    singleUser.put("created_at", userRs.getTimestamp("created_at"));
                }
                userRs.close();
                userStmt.close();
            }

        } else if ("messages".equals(action)) {
            // Load contact messages
            String sql = "SELECT * FROM contact_messages ORDER BY created_at DESC";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> message = new HashMap<>();
                message.put("id", rs.getInt("id"));
                message.put("name", rs.getString("name"));
                message.put("email", rs.getString("email"));
                message.put("subject", rs.getString("subject"));
                message.put("message", rs.getString("message"));
                message.put("created_at", rs.getTimestamp("created_at"));
                message.put("status", rs.getString("status"));
                messages.add(message);
            }
            rs.close();
            stmt.close();
        }

    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Database error: " + e.getMessage());
    } finally {
        if (conn != null) {
            try { conn.close(); } catch (SQLException e) {}
        }
    }

    // Check if form was submitted
    if ("POST".equals(request.getMethod())) {
        String postAction = request.getParameter("action");

        try {
            Connection postConn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            if ("add-product".equals(postAction) || "update-product".equals(postAction)) {
                String id = request.getParameter("id");
                String name = request.getParameter("name");
                String description = request.getParameter("description");
                String price = request.getParameter("price");
                String category = request.getParameter("category");
                String stock = request.getParameter("stock_quantity");
                String imageUrl = request.getParameter("image_url");

                if ("add-product".equals(postAction)) {
                    String sql = "INSERT INTO products (name, description, price, category, stock_quantity, image_url) " +
                            "VALUES (?, ?, ?, ?, ?, ?)";
                    PreparedStatement stmt = postConn.prepareStatement(sql);
                    stmt.setString(1, name);
                    stmt.setString(2, description);
                    stmt.setBigDecimal(3, new java.math.BigDecimal(price));
                    stmt.setString(4, category);
                    stmt.setInt(5, Integer.parseInt(stock));
                    stmt.setString(6, imageUrl);
                    stmt.executeUpdate();
                    stmt.close();

                    response.sendRedirect("admin.jsp?action=products&success=Product added successfully");

                } else if ("update-product".equals(postAction)) {
                    String sql = "UPDATE products SET name=?, description=?, price=?, category=?, " +
                            "stock_quantity=?, image_url=? WHERE id=?";
                    PreparedStatement stmt = postConn.prepareStatement(sql);
                    stmt.setString(1, name);
                    stmt.setString(2, description);
                    stmt.setBigDecimal(3, new java.math.BigDecimal(price));
                    stmt.setString(4, category);
                    stmt.setInt(5, Integer.parseInt(stock));
                    stmt.setString(6, imageUrl);
                    stmt.setInt(7, Integer.parseInt(id));
                    stmt.executeUpdate();
                    stmt.close();

                    response.sendRedirect("admin.jsp?action=products&success=Product updated successfully");
                }
            }

            postConn.close();
            return; // Stop further processing after redirect

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Operation failed: " + e.getMessage());
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/jqgrid/4.6.0/css/ui.jqgrid.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jqgrid/4.6.0/js/i18n/grid.locale-en.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jqgrid/4.6.0/js/jquery.jqGrid.min.js"></script>
    <style>
        :root {
            --primary: #7a5d91;
            --secondary: #5c7aa3;
            --gradient: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            --gradient-dark: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            --gradient-light: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
            --success: #48bb78;
            --danger: #f56565;
            --warning: #ed8936;
            --info: #4299e1;
            --light: #f8fafc;
            --dark: #2d3748;
            --gray: #718096;
            --gray-light: #e2e8f0;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
        }

        .admin-container {
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 280px;
            background: var(--gradient-dark);
            color: white;
            padding: 1.5rem 0;
            position: fixed;
            height: 100vh;
            overflow-y: auto;
            box-shadow: 4px 0 20px rgba(0,0,0,0.1);
            z-index: 1000;
        }

        .sidebar-header {
            padding: 0 1.5rem 1.5rem;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            margin-bottom: 1.5rem;
        }

        .sidebar-header h2 {
            font-size: 1.5rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .sidebar-header h2 i {
            background: rgba(255,255,255,0.2);
            padding: 0.5rem;
            border-radius: 10px;
        }

        .sidebar-menu {
            list-style: none;
        }

        .sidebar-menu li {
            margin-bottom: 0.25rem;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 1rem 1.5rem;
            color: rgba(255,255,255,0.9);
            text-decoration: none;
            transition: all 0.3s;
            border-left: 4px solid transparent;
        }

        .sidebar-menu a:hover {
            background: rgba(255,255,255,0.1);
            color: white;
            border-left: 4px solid white;
        }

        .sidebar-menu a.active {
            background: rgba(255,255,255,0.15);
            color: white;
            border-left: 4px solid white;
            font-weight: 600;
        }

        .sidebar-menu a i {
            width: 20px;
            text-align: center;
        }

        .main-content {
            flex: 1;
            margin-left: 280px;
            padding: 2rem;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding: 1.5rem;
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }

        .header h1 {
            font-size: 1.8rem;
            color: var(--dark);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .header h1 i {
            color: var(--primary);
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 1.5rem;
        }

        .user-info span {
            font-weight: 500;
            color: var(--dark);
            padding: 0.5rem 1rem;
            background: var(--light);
            border-radius: 8px;
        }

        .logout-btn {
            background: var(--danger);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s;
        }

        .logout-btn:hover {
            background: #e53e3e;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(245, 101, 101, 0.3);
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: white;
            padding: 1.5rem;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            display: flex;
            align-items: center;
            gap: 1.5rem;
            transition: all 0.3s;
            border: 1px solid var(--gray-light);
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--gradient-light);
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(190, 147, 197, 0.15);
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            background: var(--gradient);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.8rem;
        }

        .stat-info h3 {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 0.25rem;
        }

        .stat-info p {
            color: var(--gray);
            font-size: 0.9rem;
            font-weight: 500;
        }

        .recent-orders {
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            margin-top: 2rem;
            position: relative;
            overflow: hidden;
        }

        .recent-orders::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--gradient-light);
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
        }

        .section-header h2 {
            font-size: 1.5rem;
            color: var(--dark);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
        }

        th {
            background: var(--light);
            padding: 1rem;
            text-align: left;
            font-weight: 600;
            color: var(--dark);
            border-bottom: 2px solid var(--gray-light);
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        td {
            padding: 1rem;
            border-bottom: 1px solid var(--gray-light);
            color: var(--gray);
        }

        tr:hover td {
            background: #f8fafc;
        }

        .status {
            padding: 0.4rem 1rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            display: inline-block;
        }

        .status.pending {
            background: #fef3c7;
            color: #92400e;
        }
        .status.confirmed {
            background: #d1fae5;
            color: #065f46;
        }
        .status.shipped {
            background: #dbeafe;
            color: #1e40af;
        }
        .status.delivered {
            background: #dcfce7;
            color: #166534;
        }
        .status.cancelled {
            background: #fee2e2;
            color: #991b1b;
        }

        .btn {
            padding: 0.6rem 1.2rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 500;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s;
            font-size: 0.9rem;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        .btn-primary {
            background: var(--primary);
            color: white;
        }
        .btn-primary:hover {
            background: #6b4d81;
        }

        .btn-success {
            background: var(--success);
            color: white;
        }
        .btn-success:hover {
            background: #38a169;
        }

        .btn-danger {
            background: var(--danger);
            color: white;
        }
        .btn-danger:hover {
            background: #e53e3e;
        }

        .btn-warning {
            background: var(--warning);
            color: white;
        }
        .btn-warning:hover {
            background: #dd6b20;
        }

        .btn-info {
            background: var(--info);
            color: white;
        }
        .btn-info:hover {
            background: #3182ce;
        }

        .btn-sm {
            padding: 0.4rem 0.8rem;
            font-size: 0.8rem;
        }

        .action-buttons {
            display: flex;
            gap: 0.5rem;
        }

        .jqgrid-container {
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            margin-top: 2rem;
        }

        .ui-jqgrid {
            border: none !important;
        }

        .ui-jqgrid .ui-jqgrid-titlebar {
            background: var(--gradient-dark) !important;
            color: white !important;
            border: none !important;
            border-radius: 10px 10px 0 0 !important;
            padding: 1rem !important;
            font-size: 1.1rem !important;
        }

        .form-container {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            max-width: 800px;
            margin: 0 auto;
            position: relative;
            overflow: hidden;
        }

        .form-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--gradient-light);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: var(--dark);
            font-size: 0.9rem;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 0.75rem;
            border: 2px solid var(--gray-light);
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(122, 93, 145, 0.1);
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        .alert {
            padding: 1rem 1.5rem;
            border-radius: 10px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            animation: slideIn 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .alert::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: var(--gradient-light);
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .alert-success {
            background: #d1fae5;
            color: #065f46;
            border: 1px solid #a7f3d0;
        }

        .alert-error {
            background: #fee2e2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }

        .alert-info {
            background: #dbeafe;
            color: #1e40af;
            border: 1px solid #bfdbfe;
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: var(--gray);
        }

        .empty-state i {
            font-size: 3rem;
            margin-bottom: 1rem;
            color: var(--primary);
            opacity: 0.5;
        }

        .empty-state h3 {
            font-size: 1.2rem;
            margin-bottom: 0.5rem;
            color: var(--dark);
        }

        .card {
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            margin-bottom: 1.5rem;
            position: relative;
            overflow: hidden;
        }

        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--gradient-light);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid var(--gray-light);
        }

        .card-header h3 {
            font-size: 1.3rem;
            color: var(--dark);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .sidebar {
                width: 250px;
            }
            .main-content {
                margin-left: 250px;
            }
        }

        @media (max-width: 768px) {
            .admin-container {
                flex-direction: column;
            }
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }
            .main-content {
                margin-left: 0;
            }
            .form-row {
                grid-template-columns: 1fr;
            }
            .stats-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<div class="admin-container">
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="sidebar-header">
            <h2><i class="fas fa-cogs"></i> Admin Panel</h2>
            <p style="color: rgba(255,255,255,0.7); font-size: 0.9rem; margin-top: 0.5rem;">
                <%= session.getAttribute("username") %>
            </p>
        </div>
        <ul class="sidebar-menu">
            <li><a href="admin.jsp?action=dashboard" class="<%= "dashboard".equals(action) ? "active" : "" %>">
                <i class="fas fa-tachometer-alt"></i> Dashboard
            </a></li>
            <li><a href="admin.jsp?action=products" class="<%= "products".equals(action) ? "active" : "" %>">
                <i class="fas fa-box"></i> Products
            </a></li>
            <li><a href="admin.jsp?action=orders" class="<%= "orders".equals(action) ? "active" : "" %>">
                <i class="fas fa-shopping-cart"></i> Orders
            </a></li>
            <li><a href="admin.jsp?action=users" class="<%= "users".equals(action) ? "active" : "" %>">
                <i class="fas fa-users"></i> Users
            </a></li>
            <li><a href="admin.jsp?action=messages" class="<%= "messages".equals(action) ? "active" : "" %>">
                <i class="fas fa-envelope"></i> Messages
            </a></li>
        </ul>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="header">
            <h1>
                <i class="fas fa-<%=
                    "dashboard".equals(action) ? "tachometer-alt" :
                    "products".equals(action) ? "box" :
                    "orders".equals(action) ? "shopping-cart" :
                    "users".equals(action) ? "users" :
                    "messages".equals(action) ? "envelope" :
                    "product-form".equals(action) ? "edit" :
                    "order-details".equals(action) ? "receipt" :
                    "user-details".equals(action) ? "user" : "cog"
                %>"></i>
                <%=
                "dashboard".equals(action) ? "Dashboard" :
                        "products".equals(action) ? "Product Management" :
                                "orders".equals(action) ? "Order Management" :
                                        "users".equals(action) ? "User Management" :
                                                "messages".equals(action) ? "Customer Messages" :
                                                        "product-form".equals(action) ? (singleProduct.containsKey("id") ? "Edit Product" : "Add New Product") :
                                                                "order-details".equals(action) ? "Order Details" :
                                                                        "user-details".equals(action) ? "User Details" : "Admin Panel"
                %>
            </h1>
            <div class="user-info">
                <span><i class="fas fa-user-circle"></i> <%= session.getAttribute("username") %></span>
                <a href="<%= contextPath %>/user?action=logout" class="logout-btn">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>

        <%
            String success = request.getParameter("success");
            String error = request.getParameter("error");

            if (success != null) {
        %>
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> <%= success %>
        </div>
        <% } %>

        <% if (error != null) { %>
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i> <%= error %>
        </div>
        <% } %>

        <% if ("dashboard".equals(action)) { %>
        <!-- Dashboard Content -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-box"></i>
                </div>
                <div class="stat-info">
                    <h3><%= stats.getOrDefault("totalProducts", 0) %></h3>
                    <p>Total Products</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <div class="stat-info">
                    <h3><%= stats.getOrDefault("totalOrders", 0) %></h3>
                    <p>Total Orders</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-users"></i>
                </div>
                <div class="stat-info">
                    <h3><%= stats.getOrDefault("totalUsers", 0) %></h3>
                    <p>Total Users</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-dollar-sign"></i>
                </div>
                <div class="stat-info">
                    <h3>$<%= stats.getOrDefault("totalRevenue", 0) %></h3>
                    <p>Total Revenue</p>
                </div>
            </div>
        </div>

        <div class="recent-orders">
            <div class="section-header">
                <h2><i class="fas fa-history"></i> Recent Orders</h2>
                <a href="admin.jsp?action=orders" class="btn btn-primary">
                    <i class="fas fa-eye"></i> View All Orders
                </a>
            </div>

            <% if (recentOrders.isEmpty()) { %>
            <div class="empty-state">
                <i class="fas fa-shopping-cart"></i>
                <h3>No orders yet</h3>
                <p>When customers place orders, they will appear here.</p>
            </div>
            <% } else { %>
            <table>
                <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Customer</th>
                    <th>Amount</th>
                    <th>Status</th>
                    <th>Date</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <% for (Map<String, Object> order : recentOrders) {
                    java.sql.Timestamp timestamp = (java.sql.Timestamp) order.get("order_date");
                    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MMM dd, yyyy HH:mm");
                %>
                <tr>
                    <td><strong>#<%= order.get("id") %></strong></td>
                    <td><%= order.get("username") %></td>
                    <td><strong>$<%= order.get("total_amount") %></strong></td>
                    <td><span class="status <%= order.get("status") %>"><%= order.get("status") %></span></td>
                    <td><%= sdf.format(timestamp) %></td>
                    <td>
                        <a href="admin.jsp?action=order-details&id=<%= order.get("id") %>" class="btn btn-sm btn-primary">
                            <i class="fas fa-eye"></i> View
                        </a>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
            <% } %>
        </div>

        <% } else if ("products".equals(action)) { %>
        <!-- Products Management -->
        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-box"></i> Product List</h3>
                <a href="admin.jsp?action=product-form" class="btn btn-success">
                    <i class="fas fa-plus"></i> Add New Product
                </a>
            </div>

            <% if (products.isEmpty()) { %>
            <div class="empty-state">
                <i class="fas fa-box-open"></i>
                <h3>No products found</h3>
                <p>Add your first product to get started.</p>
                <a href="admin.jsp?action=product-form" class="btn btn-success" style="margin-top: 1rem;">
                    <i class="fas fa-plus"></i> Add First Product
                </a>
            </div>
            <% } else { %>
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Product</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Stock</th>
                    <th>Created</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <% for (Map<String, Object> product : products) {
                    java.sql.Timestamp timestamp = (java.sql.Timestamp) product.get("created_at");
                    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MMM dd, yyyy");
                %>
                <tr>
                    <td><strong>#<%= product.get("id") %></strong></td>
                    <td>
                        <strong><%= product.get("name") %></strong><br>
                        <small style="color: var(--gray);"><%= ((String)product.get("description")).length() > 50 ?
                                ((String)product.get("description")).substring(0, 50) + "..." : product.get("description") %></small>
                    </td>
                    <td><span class="status" style="background: #e0e7ff; color: #3730a3;"><%= product.get("category") %></span></td>
                    <td><strong>$<%= product.get("price") %></strong></td>
                    <td>
                        <span class="status <%= (Integer)product.get("stock_quantity") > 10 ? "confirmed" : "pending" %>">
                            <%= product.get("stock_quantity") %>
                        </span>
                    </td>
                    <td><%= sdf.format(timestamp) %></td>
                    <td>
                        <div class="action-buttons">
                            <a href="admin.jsp?action=product-form&id=<%= product.get("id") %>" class="btn btn-sm btn-warning" title="Edit">
                                <i class="fas fa-edit"></i>
                            </a>
                            <button onclick="deleteProduct(<%= product.get("id") %>)" class="btn btn-sm btn-danger" title="Delete">
                                <i class="fas fa-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
            <% } %>
        </div>

        <script>
            function deleteProduct(productId) {
                if (confirm('Are you sure you want to delete this product? This action cannot be undone.')) {
                    $.post('<%= contextPath %>/admin', {
                        action: 'delete-product',
                        id: productId
                    }, function(response) {
                        window.location.href = 'admin.jsp?action=products&success=Product deleted successfully';
                    }).fail(function() {
                        alert('Error deleting product. Please try again.');
                    });
                }
            }
        </script>

        <% } else if ("product-form".equals(action)) {
            boolean isEdit = singleProduct.containsKey("id");
        %>
        <!-- Product Form -->
        <div class="form-container">
            <div class="card-header" style="border: none; padding: 0; margin-bottom: 2rem;">
                <h3><i class="fas fa-<%= isEdit ? "edit" : "plus" %>"></i> <%= isEdit ? "Edit Product" : "Add New Product" %></h3>
                <a href="admin.jsp?action=products" class="btn btn-primary">
                    <i class="fas fa-arrow-left"></i> Back to Products
                </a>
            </div>

            <form action="admin.jsp" method="post">
                <input type="hidden" name="action" value="<%= isEdit ? "update-product" : "add-product" %>">
                <% if (isEdit) { %>
                <input type="hidden" name="id" value="<%= singleProduct.get("id") %>">
                <% } %>

                <div class="form-row">
                    <div class="form-group">
                        <label for="name">Product Name *</label>
                        <input type="text" id="name" name="name"
                               value="<%= isEdit ? singleProduct.get("name") : "" %>"
                               placeholder="Enter product name" required>
                    </div>
                    <div class="form-group">
                        <label for="category">Category *</label>
                        <select id="category" name="category" required>
                            <option value="">Select Category</option>
                            <option value="Kitchen" <%= isEdit && "Kitchen".equals(singleProduct.get("category")) ? "selected" : "" %>>Kitchen Appliances</option>
                            <option value="Laundry" <%= isEdit && "Laundry".equals(singleProduct.get("category")) ? "selected" : "" %>>Laundry Appliances</option>
                            <option value="Cooling" <%= isEdit && "Cooling".equals(singleProduct.get("category")) ? "selected" : "" %>>Cooling & Heating</option>
                            <option value="Cleaning" <%= isEdit && "Cleaning".equals(singleProduct.get("category")) ? "selected" : "" %>>Cleaning Appliances</option>
                            <option value="Entertainment" <%= isEdit && "Entertainment".equals(singleProduct.get("category")) ? "selected" : "" %>>Home Entertainment</option>
                            <option value="Personal" <%= isEdit && "Personal".equals(singleProduct.get("category")) ? "selected" : "" %>>Personal Care</option>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="price">Price ($) *</label>
                        <input type="number" id="price" name="price" step="0.01" min="0"
                               value="<%= isEdit ? singleProduct.get("price") : "" %>"
                               placeholder="0.00" required>
                    </div>
                    <div class="form-group">
                        <label for="stock_quantity">Stock Quantity *</label>
                        <input type="number" id="stock_quantity" name="stock_quantity" min="0"
                               value="<%= isEdit ? singleProduct.get("stock_quantity") : "0" %>" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" rows="4"
                              placeholder="Enter product description..."><%= isEdit ? singleProduct.get("description") : "" %></textarea>
                </div>

                <div class="form-group">
                    <label for="image_url">Image URL</label>
                    <input type="url" id="image_url" name="image_url"
                           value="<%= isEdit ? singleProduct.get("image_url") : "" %>"
                           placeholder="https://example.com/product-image.jpg">
                    <% if (isEdit && singleProduct.get("image_url") != null && !((String)singleProduct.get("image_url")).isEmpty()) { %>
                    <div style="margin-top: 0.5rem;">
                        <img src="<%= singleProduct.get("image_url") %>" alt="Product Image" style="max-width: 200px; border-radius: 8px;">
                    </div>
                    <% } %>
                </div>

                <button type="submit" class="btn btn-success" style="width: 100%; padding: 1rem; font-size: 1.1rem;">
                    <i class="fas fa-save"></i> <%= isEdit ? "Update Product" : "Add Product" %>
                </button>
            </form>
        </div>

        <% } else if ("orders".equals(action)) { %>
        <!-- Orders Management -->
        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-shopping-cart"></i> All Orders</h3>
            </div>

            <% if (orders.isEmpty()) { %>
            <div class="empty-state">
                <i class="fas fa-shopping-cart"></i>
                <h3>No orders found</h3>
                <p>When customers place orders, they will appear here.</p>
            </div>
            <% } else { %>
            <table>
                <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Customer</th>
                    <th>Amount</th>
                    <th>Status</th>
                    <th>Date</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <% for (Map<String, Object> order : orders) {
                    java.sql.Timestamp timestamp = (java.sql.Timestamp) order.get("order_date");
                    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MMM dd, yyyy HH:mm");
                %>
                <tr>
                    <td><strong>#<%= order.get("id") %></strong></td>
                    <td><%= order.get("username") %></td>
                    <td><strong>$<%= order.get("total_amount") %></strong></td>
                    <td>
                        <span class="status <%= order.get("status") %>">
                            <%= order.get("status") %>
                        </span>
                    </td>
                    <td><%= sdf.format(timestamp) %></td>
                    <td>
                        <div class="action-buttons">
                            <a href="admin.jsp?action=order-details&id=<%= order.get("id") %>" class="btn btn-sm btn-primary" title="View">
                                <i class="fas fa-eye"></i>
                            </a>
                            <button onclick="updateOrderStatus(<%= order.get("id") %>)" class="btn btn-sm btn-warning" title="Update Status">
                                <i class="fas fa-sync"></i>
                            </button>
                        </div>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
            <% } %>
        </div>

        <script>
            function updateOrderStatus(orderId) {
                var newStatus = prompt('Enter new status (pending/confirmed/shipped/delivered/cancelled):');
                if (newStatus && ['pending', 'confirmed', 'shipped', 'delivered', 'cancelled'].includes(newStatus.toLowerCase())) {
                    $.post('<%= contextPath %>/admin', {
                        action: 'update-order-status',
                        id: orderId,
                        status: newStatus.toLowerCase()
                    }, function() {
                        window.location.href = 'admin.jsp?action=orders&success=Order status updated';
                    }).fail(function() {
                        alert('Error updating order status. Please try again.');
                    });
                } else if (newStatus) {
                    alert('Invalid status. Please enter: pending, confirmed, shipped, delivered, or cancelled.');
                }
            }
        </script>

        <% } else if ("order-details".equals(action)) { %>
        <!-- Order Details -->
        <div class="form-container">
            <div class="card-header" style="border: none; padding: 0; margin-bottom: 2rem;">
                <h3><i class="fas fa-receipt"></i> Order Details #<%= request.getParameter("id") %></h3>
                <a href="admin.jsp?action=orders" class="btn btn-primary">
                    <i class="fas fa-arrow-left"></i> Back to Orders
                </a>
            </div>

            <% if (singleOrder.isEmpty()) { %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> Order not found.
            </div>
            <% } else {
                java.sql.Timestamp timestamp = (java.sql.Timestamp) singleOrder.get("order_date");
                java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MMMM dd, yyyy HH:mm:ss");
            %>
            <div class="card" style="margin-bottom: 2rem;">
                <div class="card-header">
                    <h3><i class="fas fa-info-circle"></i> Order Information</h3>
                    <span class="status <%= singleOrder.get("status") %>" style="font-size: 1rem;">
                        <%= singleOrder.get("status") %>
                    </span>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem;">
                    <div>
                        <p><strong>Order ID:</strong> #<%= singleOrder.get("id") %></p>
                        <p><strong>Customer:</strong> <%= singleOrder.get("username") %></p>
                        <p><strong>Email:</strong> <%= singleOrder.get("email") %></p>
                        <p><strong>Full Name:</strong> <%= singleOrder.get("full_name") %></p>
                    </div>
                    <div>
                        <p><strong>Order Date:</strong> <%= sdf.format(timestamp) %></p>
                        <p><strong>Total Amount:</strong> $<%= singleOrder.get("total_amount") %></p>
                        <% if (singleOrder.get("shipping_address") != null) { %>
                        <p><strong>Shipping Address:</strong> <%= singleOrder.get("shipping_address") %></p>
                        <% } %>
                    </div>
                </div>
            </div>

            <% if (!orderItems.isEmpty()) { %>
            <div class="card">
                <div class="card-header">
                    <h3><i class="fas fa-list"></i> Order Items</h3>
                </div>
                <table>
                    <thead>
                    <tr>
                        <th>Product</th>
                        <th>Quantity</th>
                        <th>Price</th>
                        <th>Subtotal</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        double total = 0;
                        for (Map<String, Object> item : orderItems) {
                            double price = ((java.math.BigDecimal) item.get("price")).doubleValue();
                            int quantity = (Integer) item.get("quantity");
                            double subtotal = price * quantity;
                            total += subtotal;
                    %>
                    <tr>
                        <td>
                            <strong><%= item.get("name") %></strong><br>
                            <% if (item.get("image_url") != null && !((String)item.get("image_url")).isEmpty()) { %>
                            <img src="<%= item.get("image_url") %>" alt="Product" style="width: 50px; height: 50px; object-fit: cover; border-radius: 5px; margin-top: 0.5rem;">
                            <% } %>
                        </td>
                        <td><%= quantity %></td>
                        <td>$<%= String.format("%.2f", price) %></td>
                        <td><strong>$<%= String.format("%.2f", subtotal) %></strong></td>
                    </tr>
                    <% } %>
                    <tr style="background: var(--light);">
                        <td colspan="3" style="text-align: right; font-weight: bold;">Total:</td>
                        <td style="font-weight: bold; font-size: 1.1rem;">$<%= String.format("%.2f", total) %></td>
                    </tr>
                    </tbody>
                </table>
            </div>
            <% } %>

            <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                <button onclick="updateOrderStatus(<%= singleOrder.get("id") %>)" class="btn btn-warning">
                    <i class="fas fa-sync"></i> Update Status
                </button>
                <a href="admin.jsp?action=orders" class="btn btn-primary">
                    <i class="fas fa-arrow-left"></i> Back to Orders
                </a>
            </div>
            <% } %>
        </div>

        <% } else if ("users".equals(action)) { %>
        <!-- Users Management -->
        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-users"></i> All Users</h3>
            </div>

            <% if (users.isEmpty()) { %>
            <div class="empty-state">
                <i class="fas fa-users"></i>
                <h3>No users found</h3>
                <p>Registered users will appear here.</p>
            </div>
            <% } else { %>
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Username</th>
                    <th>Email</th>
                    <th>Full Name</th>
                    <th>Role</th>
                    <th>Joined</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <% for (Map<String, Object> user : users) {
                    java.sql.Timestamp timestamp = (java.sql.Timestamp) user.get("created_at");
                    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MMM dd, yyyy");
                %>
                <tr>
                    <td><strong>#<%= user.get("id") %></strong></td>
                    <td><strong><%= user.get("username") %></strong></td>
                    <td><%= user.get("email") %></td>
                    <td><%= user.get("full_name") %></td>
                    <td>
                        <span class="status <%= "admin".equals(user.get("role")) ? "confirmed" : "pending" %>">
                            <%= user.get("role") %>
                        </span>
                    </td>
                    <td><%= sdf.format(timestamp) %></td>
                    <td>
                        <div class="action-buttons">
                            <a href="admin.jsp?action=user-details&id=<%= user.get("id") %>" class="btn btn-sm btn-primary" title="View">
                                <i class="fas fa-eye"></i>
                            </a>
                            <% if (!"admin".equals(user.get("role"))) { %>
                            <button onclick="deleteUser(<%= user.get("id") %>)" class="btn btn-sm btn-danger" title="Delete">
                                <i class="fas fa-trash"></i>
                            </button>
                            <% } %>
                        </div>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
            <% } %>
        </div>

        <script>
            function deleteUser(userId) {
                if (confirm('Are you sure you want to delete this user? This action cannot be undone.')) {
                    $.post('<%= contextPath %>/admin', {
                        action: 'delete-user',
                        id: userId
                    }, function() {
                        window.location.href = 'admin.jsp?action=users&success=User deleted successfully';
                    }).fail(function() {
                        alert('Error deleting user. Please try again.');
                    });
                }
            }
        </script>

        <% } else if ("user-details".equals(action)) { %>
        <!-- User Details -->
        <div class="form-container">
            <div class="card-header" style="border: none; padding: 0; margin-bottom: 2rem;">
                <h3><i class="fas fa-user"></i> User Details</h3>
                <a href="admin.jsp?action=users" class="btn btn-primary">
                    <i class="fas fa-arrow-left"></i> Back to Users
                </a>
            </div>

            <% if (singleUser.isEmpty()) { %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> User not found.
            </div>
            <% } else {
                java.sql.Timestamp timestamp = (java.sql.Timestamp) singleUser.get("created_at");
                java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MMMM dd, yyyy HH:mm:ss");
            %>
            <div class="card" style="margin-bottom: 2rem;">
                <div class="card-header">
                    <h3><i class="fas fa-user-circle"></i> <%= singleUser.get("username") %></h3>
                    <span class="status <%= "admin".equals(singleUser.get("role")) ? "confirmed" : "pending" %>" style="font-size: 1rem;">
                        <%= singleUser.get("role") %>
                    </span>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem;">
                    <div>
                        <p><strong>User ID:</strong> #<%= singleUser.get("id") %></p>
                        <p><strong>Username:</strong> <%= singleUser.get("username") %></p>
                        <p><strong>Email:</strong> <%= singleUser.get("email") %></p>
                        <p><strong>Full Name:</strong> <%= singleUser.get("full_name") %></p>
                    </div>
                    <div>
                        <p><strong>Role:</strong> <%= singleUser.get("role") %></p>
                        <% if (singleUser.get("phone") != null) { %>
                        <p><strong>Phone:</strong> <%= singleUser.get("phone") %></p>
                        <% } %>
                        <p><strong>Joined:</strong> <%= sdf.format(timestamp) %></p>
                    </div>
                </div>
                <% if (singleUser.get("address") != null) { %>
                <div style="margin-top: 1.5rem; padding-top: 1.5rem; border-top: 2px solid var(--gray-light);">
                    <p><strong>Address:</strong> <%= singleUser.get("address") %></p>
                </div>
                <% } %>
            </div>

            <div style="display: flex; gap: 1rem;">
                <% if (!"admin".equals(singleUser.get("role"))) { %>
                <button onclick="deleteUser(<%= singleUser.get("id") %>)" class="btn btn-danger">
                    <i class="fas fa-trash"></i> Delete User
                </button>
                <% } %>
                <a href="admin.jsp?action=users" class="btn btn-primary">
                    <i class="fas fa-arrow-left"></i> Back to Users
                </a>
            </div>
            <% } %>
        </div>

        <% } else if ("messages".equals(action)) { %>
        <!-- Messages Management -->
        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-envelope"></i> Customer Messages</h3>
            </div>

            <% if (messages.isEmpty()) { %>
            <div class="empty-state">
                <i class="fas fa-envelope-open"></i>
                <h3>No messages yet</h3>
                <p>Customer messages will appear here.</p>
            </div>
            <% } else { %>
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Subject</th>
                    <th>Message</th>
                    <th>Date</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <% for (Map<String, Object> message : messages) {
                    java.sql.Timestamp timestamp = (java.sql.Timestamp) message.get("created_at");
                    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MMM dd, yyyy");
                    String msgText = (String) message.get("message");
                %>
                <tr>
                    <td><strong>#<%= message.get("id") %></strong></td>
                    <td><strong><%= message.get("name") %></strong></td>
                    <td><%= message.get("email") %></td>
                    <td><%= message.get("subject") %></td>
                    <td><%= msgText.length() > 50 ? msgText.substring(0, 50) + "..." : msgText %></td>
                    <td><%= sdf.format(timestamp) %></td>
                    <td>
                        <span class="status <%= "read".equals(message.get("status")) ? "confirmed" : "pending" %>">
                            <%= message.get("status") %>
                        </span>
                    </td>
                    <td>
                        <button onclick="markAsRead(<%= message.get("id") %>)" class="btn btn-sm <%= "read".equals(message.get("status")) ? "btn-info" : "btn-success" %>"
                                title="<%= "read".equals(message.get("status")) ? "Already Read" : "Mark as Read" %>">
                            <i class="fas fa-check"></i>
                        </button>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
            <% } %>
        </div>

        <script>
            function markAsRead(messageId) {
                $.post('admin.jsp', {
                    action: 'mark-read',
                    id: messageId
                }, function() {
                    window.location.href = 'admin.jsp?action=messages&success=Message marked as read';
                }).fail(function() {
                    alert('Error updating message status. Please try again.');
                });
            }
        </script>

        <% } else { %>
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i> Invalid action specified.
        </div>
        <% } %>
    </div>
</div>

<script>
    // Add confirmation for delete actions
    document.addEventListener('DOMContentLoaded', function() {
        // Auto-dismiss alerts after 5 seconds
        setTimeout(function() {
            var alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                alert.style.transition = 'opacity 0.5s';
                alert.style.opacity = '0';
                setTimeout(function() {
                    alert.remove();
                }, 500);
            });
        }, 5000);

        // Add animation to stat cards on load
        var statCards = document.querySelectorAll('.stat-card');
        statCards.forEach(function(card, index) {
            card.style.animationDelay = (index * 0.1) + 's';
            card.style.animation = 'slideIn 0.5s ease forwards';
            card.style.opacity = '0';
        });
    });
</script>
</body>
</html>