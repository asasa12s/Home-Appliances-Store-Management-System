package com.appliances.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import org.json.*;

@WebServlet("/api/messages")
public class MessagesApiServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        PrintWriter out = response.getWriter();
        JSONArray jsonArray = new JSONArray();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

            String sql = "SELECT * FROM messages ORDER BY created_at DESC";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                JSONObject json = new JSONObject();
                json.put("id", rs.getInt("id"));
                json.put("name", rs.getString("name"));
                json.put("email", rs.getString("email"));
                json.put("subject", rs.getString("subject"));
                json.put("message", rs.getString("message"));
                json.put("status", rs.getString("status"));
                json.put("created_at", rs.getTimestamp("created_at").toString());
                jsonArray.put(json);
            }

            // Format for jqGrid
            JSONObject result = new JSONObject();
            result.put("page", 1);
            result.put("total", 1);
            result.put("records", jsonArray.length());
            result.put("rows", jsonArray);

            out.print(result.toString());

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\":\"Failed to load messages\"}");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("mark-read".equals(action)) {
            markAsRead(request, response);
        } else {
            saveMessage(request, response);
        }
    }

    private void markAsRead(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            int messageId = Integer.parseInt(request.getParameter("id"));

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

            String sql = "UPDATE messages SET status = 'read' WHERE id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, messageId);
            stmt.executeUpdate();

            conn.close();

            response.setContentType("application/json");
            response.getWriter().write("{\"success\":true}");

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"Failed to update message\"}");
        }
    }

    private void saveMessage(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String subject = request.getParameter("subject");
            String message = request.getParameter("message");

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

            String sql = "INSERT INTO messages (name, email, subject, message) VALUES (?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, subject);
            stmt.setString(4, message);
            stmt.executeUpdate();

            conn.close();

            response.setContentType("application/json");
            response.getWriter().write("{\"success\":true,\"message\":\"Message sent successfully\"}");

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"Failed to save message\"}");
        }
    }
}