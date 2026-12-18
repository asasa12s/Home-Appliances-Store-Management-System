package com.appliances.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.google.gson.Gson;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/home_appliances_db";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "121999";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().write("{\"error\":\"Please login first\"}");
            return;
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addToCart(request, response, session);
        } else if ("update".equals(action)) {
            updateCart(request, response, session);
        } else if ("remove".equals(action)) {
            removeFromCart(request, response, session);
        } else if ("clear".equals(action)) {
            clearCart(request, response, session);
        }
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

        if ("count".equals(action)) {
            getCartCount(request, response, session);
        } else {
            // Default: show cart page
            request.getRequestDispatcher("cart.jsp").forward(request, response);
        }
    }

    @SuppressWarnings("unchecked")
    private void addToCart(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            // Get cart from session
            Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
            if (cart == null) {
                cart = new HashMap<>();
            }

            // Add or update quantity
            cart.put(productId, cart.getOrDefault(productId, 0) + quantity);
            session.setAttribute("cart", cart);

            response.setContentType("application/json");
            response.getWriter().write("{\"success\":true,\"cartCount\":" + getTotalItems(cart) + "}");

        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\":\"Invalid request\"}");
        }
    }

    @SuppressWarnings("unchecked")
    private void updateCart(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
            if (cart != null) {
                if (quantity > 0) {
                    cart.put(productId, quantity);
                } else {
                    cart.remove(productId);
                }
                session.setAttribute("cart", cart);
            }

            response.setContentType("application/json");
            response.getWriter().write("{\"success\":true,\"cartCount\":" + getTotalItems(cart) + "}");

        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\":\"Invalid request\"}");
        }
    }

    @SuppressWarnings("unchecked")
    private void removeFromCart(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        try {
            int productId = Integer.parseInt(request.getParameter("productId"));

            Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
            if (cart != null) {
                cart.remove(productId);
                session.setAttribute("cart", cart);
            }

            response.setContentType("application/json");
            response.getWriter().write("{\"success\":true,\"cartCount\":" + getTotalItems(cart) + "}");

        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\":\"Invalid request\"}");
        }
    }

    private void clearCart(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        session.removeAttribute("cart");

        response.setContentType("application/json");
        response.getWriter().write("{\"success\":true,\"cartCount\":0}");
    }

    @SuppressWarnings("unchecked")
    private void getCartCount(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        int count = getTotalItems(cart);

        response.setContentType("application/json");
        response.getWriter().write("{\"cartCount\":" + count + "}");
    }

    private int getTotalItems(Map<Integer, Integer> cart) {
        if (cart == null) return 0;
        return cart.values().stream().mapToInt(Integer::intValue).sum();
    }
}