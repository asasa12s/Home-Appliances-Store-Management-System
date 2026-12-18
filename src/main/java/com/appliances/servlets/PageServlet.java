package com.appliances.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * PageServlet handles clean URL routing
 * Maps clean URLs like /products to products.jsp
 */
public class PageServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String path = request.getServletPath();
        String jspPage = null;
        
        // Map clean URLs to JSP pages
        switch (path) {
            case "/products":
                jspPage = "/products.jsp";
                break;
            case "/contact":
                jspPage = "/contact.jsp";
                break;
            case "/about":
                jspPage = "/about.jsp";
                break;
            case "/login":
                jspPage = "/login.jsp";
                break;
            case "/register":
                jspPage = "/register.jsp";
                break;
            case "/orders":
                jspPage = "/orders.jsp";
                break;
            case "/product-details":
                jspPage = "/product-details.jsp";
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
        }
        
        // Forward to the JSP page
        request.getRequestDispatcher(jspPage).forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
