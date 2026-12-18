package com.appliances.servlets;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class CheckoutServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/home_appliances_db";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "121999";
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("process".equals(action)) {
            processOrder(request, response, userId);
        }
    }
    
    private void processOrder(HttpServletRequest request, HttpServletResponse response, int userId) 
            throws IOException {
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String zip = request.getParameter("zip");
        String phone = request.getParameter("phone");
        String cardNumber = request.getParameter("cardNumber");
        String expiryDate = request.getParameter("expiryDate");
        String cvv = request.getParameter("cvv");
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            conn.setAutoCommit(false);
            
            // Calculate total from cart
            String cartSql = "SELECT c.quantity, p.price FROM cart c JOIN products p ON c.product_id = p.id WHERE c.user_id = ?";
            PreparedStatement cartStmt = conn.prepareStatement(cartSql);
            cartStmt.setInt(1, userId);
            ResultSet cartRs = cartStmt.executeQuery();
            
            BigDecimal total = BigDecimal.ZERO;
            while (cartRs.next()) {
                BigDecimal price = cartRs.getBigDecimal("price");
                int quantity = cartRs.getInt("quantity");
                total = total.add(price.multiply(new BigDecimal(quantity)));
            }
            
            // Create order
            String orderSql = "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, 'confirmed')";
            PreparedStatement orderStmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            orderStmt.setInt(1, userId);
            orderStmt.setBigDecimal(2, total);
            orderStmt.executeUpdate();
            
            ResultSet orderKeys = orderStmt.getGeneratedKeys();
            int orderId = 0;
            if (orderKeys.next()) {
                orderId = orderKeys.getInt(1);
            }
            
            // Move cart items to order_items
            String itemsSql = "INSERT INTO order_items (order_id, product_id, quantity, price) " +
                             "SELECT ?, c.product_id, c.quantity, p.price FROM cart c " +
                             "JOIN products p ON c.product_id = p.id WHERE c.user_id = ?";
            PreparedStatement itemsStmt = conn.prepareStatement(itemsSql);
            itemsStmt.setInt(1, orderId);
            itemsStmt.setInt(2, userId);
            itemsStmt.executeUpdate();
            
            // Clear cart
            String clearCartSql = "DELETE FROM cart WHERE user_id = ?";
            PreparedStatement clearStmt = conn.prepareStatement(clearCartSql);
            clearStmt.setInt(1, userId);
            clearStmt.executeUpdate();
            
            conn.commit();
            conn.close();
            
            response.sendRedirect("order-confirmation.jsp?orderId=" + orderId);
            
        } catch (Exception e) {
            response.sendRedirect("checkout.jsp?error=Order processing failed: " + e.getMessage());
        }
    }
}
