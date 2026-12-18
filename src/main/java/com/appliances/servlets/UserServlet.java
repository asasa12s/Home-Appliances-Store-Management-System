package com.appliances.servlets;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/user")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
        maxFileSize = 1024 * 1024 * 5,       // 5 MB
        maxRequestSize = 1024 * 1024 * 10    // 10 MB
)
public class UserServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/home_appliances_db";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "121999";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("logout".equals(action)) {
            handleLogout(request, response);
        } else if ("getProfilePicture".equals(action)) {
            getProfilePicture(request, response);
        } else {
            response.sendRedirect("index.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("register".equals(action)) {
            handleRegister(request, response);
        } else if ("login".equals(action)) {
            handleLogin(request, response);
        } else if ("logout".equals(action)) {
            handleLogout(request, response);
        } else if ("update-profile".equals(action)) {
            handleUpdateProfile(request, response);
        } else if ("uploadProfilePicture".equals(action)) {
            handleProfilePictureUpload(request, response);
        } else if ("change-password".equals(action)) {
            handleChangePassword(request, response);
        }
    }

    private void handleRegister(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Check for duplicate username/email
            String checkSql = "SELECT COUNT(*) FROM users WHERE username = ? OR email = ?";
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setString(1, username);
            checkStmt.setString(2, email);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next() && rs.getInt(1) > 0) {
                response.sendRedirect("register.jsp?error=Username or email already exists");
                return;
            }

            // Insert new user with PLAIN password
            String sql = "INSERT INTO users (username, email, password, full_name) VALUES (?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, email);
            stmt.setString(3, password);  // PLAIN PASSWORD - NO HASHING
            stmt.setString(4, fullname);

            int result = stmt.executeUpdate();

            if (result > 0) {
                response.sendRedirect("login.jsp?success=Registration successful! Please login.");
            } else {
                response.sendRedirect("register.jsp?error=Registration failed. Please try again.");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=Registration failed: " + e.getMessage());
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Use PLAIN password (no hashing)
            String sql = "SELECT id, username, email, full_name, role, created_at, phone, address, profile_picture FROM users WHERE (username = ? OR email = ?) AND password = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, username);
            stmt.setString(3, password);  // PLAIN PASSWORD - NO HASHING

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                // Login successful - create session
                HttpSession session = request.getSession();
                session.setAttribute("userId", rs.getInt("id"));
                session.setAttribute("username", rs.getString("username"));
                session.setAttribute("email", rs.getString("email"));
                session.setAttribute("fullName", rs.getString("full_name"));
                session.setAttribute("role", rs.getString("role"));
                session.setAttribute("created_at", rs.getTimestamp("created_at"));
                session.setAttribute("phone", rs.getString("phone"));
                session.setAttribute("address", rs.getString("address"));
                session.setAttribute("profilePicture", rs.getString("profile_picture"));
                session.setMaxInactiveInterval(30 * 60); // 30 minutes

                response.sendRedirect("index.jsp");
            } else {
                response.sendRedirect("login.jsp?error=Invalid username or password");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=Login failed: " + e.getMessage());
        }
    }

    private void handleLogout(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect("index.jsp");
    }

    private void handleUpdateProfile(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            String sql = "UPDATE users SET full_name=?, email=?, phone=?, address=? WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, fullname);
            stmt.setString(2, email);
            stmt.setString(3, phone);
            stmt.setString(4, address);
            stmt.setInt(5, userId);

            int result = stmt.executeUpdate();

            if (result > 0) {
                // Update session attributes
                session.setAttribute("fullName", fullname);
                session.setAttribute("email", email);
                session.setAttribute("phone", phone);
                session.setAttribute("address", address);

                response.sendRedirect("Profile.jsp?success=Profile updated successfully");
            } else {
                response.sendRedirect("Profile.jsp?error=Failed to update profile");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Profile.jsp?error=Update failed: " + e.getMessage());
        }
    }

    private void handleProfilePictureUpload(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"Please login first\"}");
            return;
        }

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        try {
            Part filePart = request.getPart("profilePicture");
            if (filePart != null && filePart.getSize() > 0) {
                // Validate file type
                String contentType = filePart.getContentType();
                if (!contentType.startsWith("image/")) {
                    out.write("{\"success\":false,\"message\":\"Only image files are allowed\"}");
                    return;
                }

                // Validate file size (max 5MB)
                if (filePart.getSize() > 5 * 1024 * 1024) {
                    out.write("{\"success\":false,\"message\":\"File size should not exceed 5MB\"}");
                    return;
                }

                // Generate unique filename
                int userId = (Integer) session.getAttribute("userId");
                String fileName = "profile_" + userId + "_" + System.currentTimeMillis() + "_" + getFileName(filePart);

                // Create uploads directory if it doesn't exist
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdir();
                }

                // Save file
                String filePath = uploadPath + File.separator + fileName;
                filePart.write(filePath);

                // Update database
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

                // First, check if user has existing profile picture and delete it
                String checkSql = "SELECT profile_picture FROM users WHERE id = ?";
                PreparedStatement checkStmt = conn.prepareStatement(checkSql);
                checkStmt.setInt(1, userId);
                ResultSet rs = checkStmt.executeQuery();

                if (rs.next()) {
                    String oldFileName = rs.getString("profile_picture");
                    if (oldFileName != null && !oldFileName.isEmpty()) {
                        // Delete old file
                        File oldFile = new File(uploadPath + File.separator + oldFileName);
                        if (oldFile.exists()) {
                            oldFile.delete();
                        }
                    }
                }

                // Update database with new filename
                String sql = "UPDATE users SET profile_picture = ? WHERE id = ?";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setString(1, fileName);
                stmt.setInt(2, userId);
                stmt.executeUpdate();

                // Update session
                session.setAttribute("profilePicture", fileName);

                conn.close();

                out.write("{\"success\":true,\"filename\":\"" + fileName + "\"}");
            } else {
                out.write("{\"success\":false,\"message\":\"No file uploaded\"}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.write("{\"success\":false,\"message\":\"Upload failed: " + e.getMessage() + "\"}");
        }
    }

    private void handleChangePassword(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");
        String currentPassword = request.getParameter("current_password");
        String newPassword = request.getParameter("new_password");
        String confirmPassword = request.getParameter("confirm_password");

        // Validate inputs
        if (newPassword == null || newPassword.length() < 6) {
            response.sendRedirect("Profile.jsp?error=Password must be at least 6 characters long");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            response.sendRedirect("Profile.jsp?error=New passwords do not match");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // First, verify current password
            String verifySql = "SELECT id FROM users WHERE id = ? AND password = ?";
            PreparedStatement verifyStmt = conn.prepareStatement(verifySql);
            verifyStmt.setInt(1, userId);
            verifyStmt.setString(2, currentPassword);
            ResultSet rs = verifyStmt.executeQuery();

            if (!rs.next()) {
                response.sendRedirect("Profile.jsp?error=Current password is incorrect");
                return;
            }

            // Update password
            String updateSql = "UPDATE users SET password = ? WHERE id = ?";
            PreparedStatement updateStmt = conn.prepareStatement(updateSql);
            updateStmt.setString(1, newPassword);
            updateStmt.setInt(2, userId);

            int result = updateStmt.executeUpdate();

            if (result > 0) {
                response.sendRedirect("Profile.jsp?success=Password changed successfully");
            } else {
                response.sendRedirect("Profile.jsp?error=Failed to change password");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Profile.jsp?error=Password change failed: " + e.getMessage());
        }
    }

    private void getProfilePicture(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        try {
            int userId = (Integer) session.getAttribute("userId");
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            String sql = "SELECT profile_picture FROM users WHERE id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            response.setContentType("application/json");
            PrintWriter out = response.getWriter();

            if (rs.next()) {
                String profilePicture = rs.getString("profile_picture");
                out.write("{\"profilePicture\":\"" + (profilePicture != null ? profilePicture : "") + "\"}");
            } else {
                out.write("{\"profilePicture\":\"\"}");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"error\":\"Failed to get profile picture\"}");
        }
    }

    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return "";
    }
}