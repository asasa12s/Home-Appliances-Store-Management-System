package com.appliances.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/home_appliances_db";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "121999";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        processOrder(request, response, session, cart);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("history".equals(action)) {
            request.getRequestDispatcher("order-history.jsp").forward(request, response);
        } else if ("details".equals(action)) {
            request.getRequestDispatcher("order-details.jsp").forward(request, response);
        }
    }

    @SuppressWarnings("unchecked")
    private void processOrder(HttpServletRequest request, HttpServletResponse response,
                              HttpSession session, Map<Integer, Integer> cart)
            throws ServletException, IOException {

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            conn.setAutoCommit(false);

            int userId = (Integer) session.getAttribute("userId");

            // Get shipping information
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String address = request.getParameter("address");
            String city = request.getParameter("city");
            String zip = request.getParameter("zip");
            String phone = request.getParameter("phone");

            String fullName = firstName + " " + lastName;

            // Calculate total
            double total = 0;
            for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                int productId = entry.getKey();
                int quantity = entry.getValue();

                String sql = "SELECT price FROM products WHERE id = ?";
                stmt = conn.prepareStatement(sql);
                stmt.setInt(1, productId);
                rs = stmt.executeQuery();

                if (rs.next()) {
                    double price = rs.getDouble("price");
                    total += price * quantity;
                }
            }

            // Add shipping cost
            if (total < 500) {
                total += 25;
            }

            // Insert order
            String orderSql = "INSERT INTO orders (user_id, total_amount, shipping_name, shipping_address, " +
                    "shipping_city, shipping_zip, shipping_phone, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            stmt.setInt(1, userId);
            stmt.setDouble(2, total);
            stmt.setString(3, fullName);
            stmt.setString(4, address);
            stmt.setString(5, city);
            stmt.setString(6, zip);
            stmt.setString(7, phone);
            stmt.setString(8, "Processing"); // Add status field
            int result = stmt.executeUpdate();

            if (result > 0) {
                rs = stmt.getGeneratedKeys();
                if (rs.next()) {
                    int orderId = rs.getInt(1);

                    // Insert order items
                    String itemSql = "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
                    PreparedStatement itemStmt = conn.prepareStatement(itemSql);

                    for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                        int productId = entry.getKey();
                        int quantity = entry.getValue();

                        // Get product price
                        String priceSql = "SELECT price FROM products WHERE id = ?";
                        PreparedStatement priceStmt = conn.prepareStatement(priceSql);
                        priceStmt.setInt(1, productId);
                        ResultSet priceRs = priceStmt.executeQuery();

                        if (priceRs.next()) {
                            double price = priceRs.getDouble("price");

                            itemStmt.setInt(1, orderId);
                            itemStmt.setInt(2, productId);
                            itemStmt.setInt(3, quantity);
                            itemStmt.setDouble(4, price);
                            itemStmt.executeUpdate();
                        }

                        priceRs.close();
                        priceStmt.close();
                    }

                    itemStmt.close();

                    // Clear cart from session
                    session.removeAttribute("cart");

                    // Commit transaction
                    conn.commit();

                    // Redirect to order confirmation with order ID
                    response.sendRedirect("order-confirmation.jsp?orderId=" + orderId);
                    return;
                }
            }

            conn.rollback();
            response.sendRedirect("checkout.jsp?error=Order processing failed");

        } catch (Exception e) {
            try {
                if (conn != null) conn.rollback();
            } catch (Exception ex) {}

            e.printStackTrace();
            response.sendRedirect("checkout.jsp?error=Order processing failed: " + e.getMessage());

        } finally {
            try {
                if (conn != null) conn.setAutoCommit(true);
            } catch (Exception e) {}

            if (rs != null) try { rs.close(); } catch (Exception e) {}
            if (stmt != null) try { stmt.close(); } catch (Exception e) {}
            if (conn != null) try { conn.close(); } catch (Exception e) {}
        }
    }
}