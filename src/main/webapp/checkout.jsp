<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            line-height: 1.6;
            color: #2d3748;
            background: #ffffff !important; /* WHITE BACKGROUND */
        }

        /* HEADER - Updated with your theme */
        .header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%) !important;
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
        }
        .nav {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
        }
        .logo {
            font-size: 1.8rem;
            font-weight: 700;
            color: white !important;
            text-decoration: none;
        }

        /* MAIN CONTENT */
        .main { padding: 6rem 2rem 2rem; }
        .container { max-width: 1000px; margin: 0 auto; }
        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 2rem;
            color: #2d3748;
            text-align: center;
        }

        /* CHECKOUT CONTAINER */
        .checkout-container { display: grid; grid-template-columns: 1fr 400px; gap: 2rem; }

        /* CHECKOUT FORM - Updated borders */
        .checkout-form {
            background: white;
            padding: 2rem;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            border: 1px solid rgba(122, 93, 145, 0.2); /* Your purple */
        }

        /* ORDER SUMMARY - Updated borders and colors */
        .order-summary {
            background: white;
            padding: 2rem;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            height: fit-content;
            border: 1px solid rgba(122, 93, 145, 0.2); /* Your purple */
        }

        /* STEP TITLE - Updated with your theme */
        .step { margin-bottom: 2rem; }
        .step-title {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 1rem;
            color: #2d3748;
            border-bottom: 2px solid #7a5d91; /* Your purple */
            padding-bottom: 0.5rem;
        }

        /* FORM STYLES */
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-bottom: 1rem; }
        .form-group { margin-bottom: 1rem; }
        .form-group.full { grid-column: 1 / -1; }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: #2d3748;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid rgba(122, 93, 145, 0.3); /* Your purple */
            border-radius: 6px;
            font-size: 1rem;
            background: #f8fafc;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #7a5d91; /* Your purple */
            box-shadow: 0 0 0 3px rgba(122, 93, 145, 0.1); /* Your purple */
        }

        /* ORDER ITEMS - Updated colors */
        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 0;
            border-bottom: 1px solid rgba(122, 93, 145, 0.2); /* Your purple */
        }
        .order-item:last-child { border-bottom: none; }
        .item-details { flex: 1; }
        .item-name { font-weight: 600; margin-bottom: 0.25rem; color: #2d3748; }
        .item-quantity { color: #718096; font-size: 0.9rem; }
        .item-price { font-weight: 600; color: #7a5d91 !important; /* Your purple */ }

        /* SUMMARY ROWS - Updated colors */
        .summary-row { display: flex; justify-content: space-between; margin-bottom: 0.5rem; }
        .summary-row.total {
            font-size: 1.2rem;
            font-weight: 700;
            border-top: 1px solid rgba(122, 93, 145, 0.2); /* Your purple */
            padding-top: 1rem;
            margin-top: 1rem;
            color: #2d3748;
        }
        .summary-row.total span:last-child {
            color: #7bc6cc !important; /* Your light blue */
        }

        /* PLACE ORDER BUTTON - Updated with your gradient */
        .place-order-btn {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important; /* Your gradient */
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 2rem;
            transition: all 0.3s;
        }
        .place-order-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(190, 147, 197, 0.3);
        }
        .place-order-btn:disabled {
            background: #94a3b8;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .checkout-container { grid-template-columns: 1fr; }
            .form-row { grid-template-columns: 1fr; }
        }

        /* Shipping info */
        .summary-row span:last-child {
            color: #7a5d91; /* Your purple */
            font-weight: 600;
        }

        .free-shipping {
            color: #7bc6cc !important; /* Your light blue */
        }
    </style>
</head>
<body>
<%
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    @SuppressWarnings("unchecked")
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");

    if (cart == null || cart.isEmpty()) {
        response.sendRedirect("cart.jsp");
        return;
    }
%>

<header class="header">
    <nav class="nav">
        <a href="index.jsp" class="logo">HomeAppliances</a>
    </nav>
</header>

<main class="main">
    <div class="container">
        <h1 class="page-title">Checkout</h1>

        <div class="checkout-container">
            <div class="checkout-form">
                <form id="checkoutForm" method="post" action="order">
                    <div class="step">
                        <h2 class="step-title">1. Shipping Information</h2>
                        <div class="form-row">
                            <div class="form-group">
                                <label for="firstName">First Name</label>
                                <input type="text" id="firstName" name="firstName" required>
                            </div>
                            <div class="form-group">
                                <label for="lastName">Last Name</label>
                                <input type="text" id="lastName" name="lastName" required>
                            </div>
                        </div>
                        <div class="form-group full">
                            <label for="address">Address</label>
                            <input type="text" id="address" name="address" required>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label for="city">City</label>
                                <input type="text" id="city" name="city" required>
                            </div>
                            <div class="form-group">
                                <label for="zip">ZIP Code</label>
                                <input type="text" id="zip" name="zip" pattern="[0-9]{5}" required>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="phone">Phone Number</label>
                            <input type="tel" id="phone" name="phone" required>
                        </div>
                    </div>

                    <div class="step">
                        <h2 class="step-title">2. Payment Information</h2>
                        <div class="form-group">
                            <label for="cardNumber">Card Number</label>
                            <input type="text" id="cardNumber" name="cardNumber" placeholder="1234 5678 9012 3456"
                                   pattern="[0-9\s]{13,19}" maxlength="19" required>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label for="expiryDate">Expiry Date</label>
                                <input type="text" id="expiryDate" name="expiryDate" placeholder="MM/YY"
                                       pattern="[0-9]{2}/[0-9]{2}" maxlength="5" required>
                            </div>
                            <div class="form-group">
                                <label for="cvv">CVV</label>
                                <input type="text" id="cvv" name="cvv" pattern="[0-9]{3,4}" maxlength="4" required>
                            </div>
                        </div>
                    </div>

                    <button type="submit" class="place-order-btn" id="placeOrderBtn">Place Order</button>
                </form>
            </div>

            <div class="order-summary">
                <h2 class="step-title">Order Summary</h2>
                <%
                    Connection conn = null;
                    PreparedStatement stmt = null;
                    ResultSet rs = null;
                    double total = 0;

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                            int productId = entry.getKey();
                            int quantity = entry.getValue();

                            String sql = "SELECT * FROM products WHERE id = ?";
                            stmt = conn.prepareStatement(sql);
                            stmt.setInt(1, productId);
                            rs = stmt.executeQuery();

                            if (rs.next()) {
                                String name = rs.getString("name");
                                double price = rs.getDouble("price");
                                double itemTotal = price * quantity;
                                total += itemTotal;
                %>
                <div class="order-item">
                    <div class="item-details">
                        <div class="item-name"><%=name%></div>
                        <div class="item-quantity">Quantity: <%=quantity%></div>
                    </div>
                    <div class="item-price">$<%=String.format("%.2f", itemTotal)%></div>
                </div>
                <%
                            }
                        }
                    } catch (Exception e) {
                        out.println("<p>Error loading order summary</p>");
                    } finally {
                        if (rs != null) try { rs.close(); } catch (Exception e) {}
                        if (stmt != null) try { stmt.close(); } catch (Exception e) {}
                        if (conn != null) try { conn.close(); } catch (Exception e) {}
                    }

                    double shipping = total >= 500 ? 0 : 25;
                    double finalTotal = total + shipping;
                %>

                <div class="summary-row">
                    <span>Subtotal:</span>
                    <span>$<%=String.format("%.2f", total)%></span>
                </div>
                <div class="summary-row">
                    <span>Shipping:</span>
                    <span>
                            <% if (shipping == 0) { %>
                                <span class="free-shipping">Free</span>
                            <% } else { %>
                                $<%=String.format("%.2f", shipping)%>
                            <% } %>
                        </span>
                </div>
                <div class="summary-row total">
                    <span>Total:</span>
                    <span>$<%=String.format("%.2f", finalTotal)%></span>
                </div>
            </div>
        </div>
    </div>
</main>

<script>
    // Format card number input
    $('#cardNumber').on('input', function() {
        let value = this.value.replace(/\s+/g, '').replace(/[^0-9]/gi, '');
        let formattedValue = value.match(/.{1,4}/g)?.join(' ') || value;
        this.value = formattedValue;
    });

    // Format expiry date input
    $('#expiryDate').on('input', function() {
        let value = this.value.replace(/\D/g, '');
        if (value.length >= 2) {
            value = value.substring(0, 2) + '/' + value.substring(2, 4);
        }
        this.value = value;
    });

    // CVV input validation
    $('#cvv').on('input', function() {
        this.value = this.value.replace(/\D/g, '');
    });

    // Form submission
    $('#checkoutForm').on('submit', function(e) {
        e.preventDefault();

        $('#placeOrderBtn').prop('disabled', true).text('Processing Order...');

        // Simulate processing delay
        setTimeout(() => {
            this.submit();
        }, 1000);
    });
</script>
</body>
</html>