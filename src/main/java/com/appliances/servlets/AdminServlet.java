package com.appliances.servlets;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/home_appliances_db";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "121999";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (!isAdmin(session)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");

        try {
            // Store action as attribute for JSP
            request.setAttribute("action", action);

            if ("dashboard".equals(action) || action == null) {
                showDashboard(request, response);
            } else if ("products".equals(action)) {
                loadProducts(request, response);
            } else if ("orders".equals(action)) {
                loadOrders(request, response);
            } else if ("users".equals(action)) {
                loadUsers(request, response);
            } else if ("messages".equals(action)) {
                loadMessages(request, response);
            } else if ("product-form".equals(action)) {
                loadProductForm(request, response);
            } else if ("order-details".equals(action)) {
                loadOrderDetails(request, response);
            } else if ("user-details".equals(action)) {
                loadUserDetails(request, response);
            } else {
                // Default to dashboard
                showDashboard(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Redirect to admin.jsp with error
            response.sendRedirect(request.getContextPath() + "/admin.jsp?error=" + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (!isAdmin(session)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("add-product".equals(action)) {
                addProduct(request, response);
            } else if ("update-product".equals(action)) {
                updateProduct(request, response);
            } else if ("delete-product".equals(action)) {
                deleteProduct(request, response);
            } else if ("update-order-status".equals(action)) {
                updateOrderStatus(request, response);
            } else if ("delete-user".equals(action)) {
                deleteUser(request, response);
            } else if ("update-user".equals(action)) {
                updateUser(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin.jsp?error=" + e.getMessage());
        }
    }

    private boolean isAdmin(HttpSession session) {
        if (session == null) return false;
        String role = (String) session.getAttribute("role");
        return "admin".equals(role);
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

        // Get dashboard statistics
        Map<String, Integer> stats = new HashMap<>();

        // Total products
        String productSql = "SELECT COUNT(*) FROM products";
        PreparedStatement stmt = conn.prepareStatement(productSql);
        ResultSet rs = stmt.executeQuery();
        if (rs.next()) stats.put("totalProducts", rs.getInt(1));

        // Total orders
        String orderSql = "SELECT COUNT(*) FROM orders";
        stmt = conn.prepareStatement(orderSql);
        rs = stmt.executeQuery();
        if (rs.next()) stats.put("totalOrders", rs.getInt(1));

        // Total users
        String userSql = "SELECT COUNT(*) FROM users";
        stmt = conn.prepareStatement(userSql);
        rs = stmt.executeQuery();
        if (rs.next()) stats.put("totalUsers", rs.getInt(1));

        // Recent orders
        String recentOrdersSql = "SELECT o.*, u.username FROM orders o " +
                "JOIN users u ON o.user_id = u.id " +
                "ORDER BY o.order_date DESC LIMIT 5";
        stmt = conn.prepareStatement(recentOrdersSql);
        rs = stmt.executeQuery();
        List<Map<String, Object>> recentOrders = new ArrayList<>();
        while (rs.next()) {
            Map<String, Object> order = new HashMap<>();
            order.put("id", rs.getInt("id"));
            order.put("username", rs.getString("username"));
            order.put("total_amount", rs.getBigDecimal("total_amount"));
            order.put("status", rs.getString("status"));
            order.put("order_date", rs.getTimestamp("order_date"));
            recentOrders.add(order);
        }

        conn.close();

        // Store data in session to pass to admin.jsp
        HttpSession session = request.getSession();
        session.setAttribute("stats", stats);
        session.setAttribute("recentOrders", recentOrders);

        // Redirect to admin.jsp with data
        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=dashboard");
    }

    private void loadProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        String sql = "SELECT * FROM products ORDER BY id DESC";
        PreparedStatement stmt = conn.prepareStatement(sql);
        ResultSet rs = stmt.executeQuery();

        List<Map<String, Object>> products = new ArrayList<>();
        while (rs.next()) {
            Map<String, Object> product = new HashMap<>();
            product.put("id", rs.getInt("id"));
            product.put("name", rs.getString("name"));
            product.put("category", rs.getString("category"));
            product.put("price", rs.getBigDecimal("price"));
            product.put("stock_quantity", rs.getInt("stock_quantity"));
            product.put("created_at", rs.getTimestamp("created_at"));
            products.add(product);
        }

        conn.close();

        // Store in session
        request.getSession().setAttribute("products", products);
        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=products");
    }

    private void loadOrders(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        String sql = "SELECT o.*, u.username FROM orders o " +
                "JOIN users u ON o.user_id = u.id " +
                "ORDER BY o.order_date DESC";
        PreparedStatement stmt = conn.prepareStatement(sql);
        ResultSet rs = stmt.executeQuery();

        List<Map<String, Object>> orders = new ArrayList<>();
        while (rs.next()) {
            Map<String, Object> order = new HashMap<>();
            order.put("id", rs.getInt("id"));
            order.put("username", rs.getString("username"));
            order.put("total_amount", rs.getBigDecimal("total_amount"));
            order.put("status", rs.getString("status"));
            order.put("order_date", rs.getTimestamp("order_date"));
            orders.add(order);
        }

        conn.close();

        request.getSession().setAttribute("orders", orders);
        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=orders");
    }

    private void loadUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        String sql = "SELECT id, username, email, full_name, role, created_at FROM users ORDER BY id DESC";
        PreparedStatement stmt = conn.prepareStatement(sql);
        ResultSet rs = stmt.executeQuery();

        List<Map<String, Object>> users = new ArrayList<>();
        while (rs.next()) {
            Map<String, Object> user = new HashMap<>();
            user.put("id", rs.getInt("id"));
            user.put("username", rs.getString("username"));
            user.put("email", rs.getString("email"));
            user.put("full_name", rs.getString("full_name"));
            user.put("role", rs.getString("role"));
            user.put("created_at", rs.getTimestamp("created_at"));
            users.add(user);
        }

        conn.close();

        request.getSession().setAttribute("users", users);
        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=users");
    }

    private void loadMessages(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        String sql = "SELECT * FROM contact_messages ORDER BY created_at DESC";
        PreparedStatement stmt = conn.prepareStatement(sql);
        ResultSet rs = stmt.executeQuery();

        List<Map<String, Object>> messages = new ArrayList<>();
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

        conn.close();

        request.getSession().setAttribute("messages", messages);
        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=messages");
    }

    private void addProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException, SQLException {

        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String price = request.getParameter("price");
        String category = request.getParameter("category");
        String stock = request.getParameter("stock_quantity");
        String imageUrl = request.getParameter("image_url");

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        String sql = "INSERT INTO products (name, description, price, category, stock_quantity, image_url) " +
                "VALUES (?, ?, ?, ?, ?, ?)";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, name);
        stmt.setString(2, description);
        stmt.setBigDecimal(3, new java.math.BigDecimal(price));
        stmt.setString(4, category);
        stmt.setInt(5, Integer.parseInt(stock));
        stmt.setString(6, imageUrl);

        stmt.executeUpdate();
        conn.close();

        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=products&success=Product added successfully");
    }

    private void updateProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException, SQLException {

        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String price = request.getParameter("price");
        String category = request.getParameter("category");
        String stock = request.getParameter("stock_quantity");
        String imageUrl = request.getParameter("image_url");

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        String sql = "UPDATE products SET name=?, description=?, price=?, category=?, " +
                "stock_quantity=?, image_url=? WHERE id=?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, name);
        stmt.setString(2, description);
        stmt.setBigDecimal(3, new java.math.BigDecimal(price));
        stmt.setString(4, category);
        stmt.setInt(5, Integer.parseInt(stock));
        stmt.setString(6, imageUrl);
        stmt.setInt(7, Integer.parseInt(id));

        stmt.executeUpdate();
        conn.close();

        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=products&success=Product updated successfully");
    }

    private void deleteProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException, SQLException {

        String id = request.getParameter("id");

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        String sql = "DELETE FROM products WHERE id=?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, Integer.parseInt(id));

        stmt.executeUpdate();
        conn.close();

        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=products&success=Product deleted successfully");
    }

    private void loadProductForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {

        String id = request.getParameter("id");
        if (id != null) {
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            String sql = "SELECT * FROM products WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, Integer.parseInt(id));
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Map<String, Object> product = new HashMap<>();
                product.put("id", rs.getInt("id"));
                product.put("name", rs.getString("name"));
                product.put("description", rs.getString("description"));
                product.put("price", rs.getBigDecimal("price"));
                product.put("category", rs.getString("category"));
                product.put("stock_quantity", rs.getInt("stock_quantity"));
                product.put("image_url", rs.getString("image_url"));
                request.getSession().setAttribute("product", product);
            }
            conn.close();
        }

        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=product-form");
    }

    private void updateOrderStatus(HttpServletRequest request, HttpServletResponse response)
            throws IOException, SQLException {

        String id = request.getParameter("id");
        String status = request.getParameter("status");

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        String sql = "UPDATE orders SET status=? WHERE id=?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, status);
        stmt.setInt(2, Integer.parseInt(id));

        stmt.executeUpdate();
        conn.close();

        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=orders&success=Order status updated");
    }

    private void loadOrderDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {

        String orderId = request.getParameter("id");

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

        // Get order details
        String orderSql = "SELECT o.*, u.username, u.email, u.full_name FROM orders o " +
                "JOIN users u ON o.user_id = u.id WHERE o.id = ?";
        PreparedStatement stmt = conn.prepareStatement(orderSql);
        stmt.setInt(1, Integer.parseInt(orderId));
        ResultSet rs = stmt.executeQuery();

        Map<String, Object> orderDetails = new HashMap<>();
        if (rs.next()) {
            orderDetails.put("id", rs.getInt("id"));
            orderDetails.put("username", rs.getString("username"));
            orderDetails.put("email", rs.getString("email"));
            orderDetails.put("full_name", rs.getString("full_name"));
            orderDetails.put("total_amount", rs.getBigDecimal("total_amount"));
            orderDetails.put("status", rs.getString("status"));
            orderDetails.put("order_date", rs.getTimestamp("order_date"));
            orderDetails.put("shipping_address", rs.getString("shipping_address"));
        }

        // Get order items
        String itemsSql = "SELECT oi.*, p.name, p.image_url FROM order_items oi " +
                "JOIN products p ON oi.product_id = p.id " +
                "WHERE oi.order_id = ?";
        stmt = conn.prepareStatement(itemsSql);
        stmt.setInt(1, Integer.parseInt(orderId));
        rs = stmt.executeQuery();

        List<Map<String, Object>> orderItems = new ArrayList<>();
        while (rs.next()) {
            Map<String, Object> item = new HashMap<>();
            item.put("product_id", rs.getInt("product_id"));
            item.put("product_name", rs.getString("name"));
            item.put("quantity", rs.getInt("quantity"));
            item.put("price", rs.getBigDecimal("price"));
            item.put("image_url", rs.getString("image_url"));
            orderItems.add(item);
        }

        conn.close();

        HttpSession session = request.getSession();
        session.setAttribute("order", orderDetails);
        session.setAttribute("orderItems", orderItems);
        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=order-details&id=" + orderId);
    }

    private void loadUserDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {

        String userId = request.getParameter("id");

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

        // Get user details
        String userSql = "SELECT * FROM users WHERE id = ?";
        PreparedStatement stmt = conn.prepareStatement(userSql);
        stmt.setInt(1, Integer.parseInt(userId));
        ResultSet rs = stmt.executeQuery();

        Map<String, Object> userDetails = new HashMap<>();
        if (rs.next()) {
            userDetails.put("id", rs.getInt("id"));
            userDetails.put("username", rs.getString("username"));
            userDetails.put("email", rs.getString("email"));
            userDetails.put("full_name", rs.getString("full_name"));
            userDetails.put("role", rs.getString("role"));
            userDetails.put("phone", rs.getString("phone"));
            userDetails.put("address", rs.getString("address"));
            userDetails.put("created_at", rs.getTimestamp("created_at"));
        }

        // Get user's order count
        String orderCountSql = "SELECT COUNT(*) FROM orders WHERE user_id = ?";
        stmt = conn.prepareStatement(orderCountSql);
        stmt.setInt(1, Integer.parseInt(userId));
        rs = stmt.executeQuery();

        if (rs.next()) {
            userDetails.put("order_count", rs.getInt(1));
        }

        conn.close();

        request.getSession().setAttribute("user", userDetails);
        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=user-details&id=" + userId);
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws IOException, SQLException {

        String id = request.getParameter("id");

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

        // Check if user has orders before deleting
        String checkOrdersSql = "SELECT COUNT(*) FROM orders WHERE user_id = ?";
        PreparedStatement checkStmt = conn.prepareStatement(checkOrdersSql);
        checkStmt.setInt(1, Integer.parseInt(id));
        ResultSet rs = checkStmt.executeQuery();

        if (rs.next() && rs.getInt(1) > 0) {
            response.sendRedirect(request.getContextPath() + "/admin.jsp?action=users&error=Cannot delete user with existing orders");
            conn.close();
            return;
        }

        String sql = "DELETE FROM users WHERE id=?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, Integer.parseInt(id));

        stmt.executeUpdate();
        conn.close();

        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=users&success=User deleted successfully");
    }

    private void updateUser(HttpServletRequest request, HttpServletResponse response)
            throws IOException, SQLException {

        String id = request.getParameter("id");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String fullName = request.getParameter("full_name");
        String role = request.getParameter("role");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        String sql = "UPDATE users SET username=?, email=?, full_name=?, role=?, phone=?, address=? WHERE id=?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, username);
        stmt.setString(2, email);
        stmt.setString(3, fullName);
        stmt.setString(4, role);
        stmt.setString(5, phone);
        stmt.setString(6, address);
        stmt.setInt(7, Integer.parseInt(id));

        stmt.executeUpdate();
        conn.close();

        response.sendRedirect(request.getContextPath() + "/admin.jsp?action=users&success=User updated successfully");
    }
}