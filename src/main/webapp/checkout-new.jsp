<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.math.BigDecimal" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer userId = (Integer) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - HomeAppliances</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        /* New Professional Checkout Design - Updated Color Scheme */
        .checkout-page {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            min-height: 100vh;
            padding: 2rem 0;
        }

        .checkout-wrapper {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        .checkout-title {
            text-align: center;
            color: white;
            margin-bottom: 3rem;
        }

        .checkout-title h1 {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, #ffffff 0%, #f0f9ff 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .checkout-title p {
            color: rgba(255, 255, 255, 0.9);
            font-size: 1.1rem;
        }

        .checkout-layout {
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 3rem;
        }

        .checkout-form {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            position: relative;
            overflow: hidden;
        }

        .checkout-form::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .form-section {
            margin-bottom: 2rem;
        }

        .section-title {
            font-size: 1.3rem;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 1rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #e2e8f0;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin-bottom: 1rem;
        }

        .form-group {
            margin-bottom: 1rem;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.5rem;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 1rem;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #7a5d91;
            box-shadow: 0 0 0 3px rgba(122, 93, 145, 0.1);
        }

        .payment-methods {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 1rem;
            margin-bottom: 1rem;
        }

        .payment-method {
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            padding: 1rem;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .payment-method:hover,
        .payment-method.active {
            border-color: #7a5d91;
            background: #f7fafc;
        }

        .payment-method input {
            display: none;
        }

        .payment-icon {
            font-size: 2rem;
            margin-bottom: 0.5rem;
            color: #7a5d91;
        }

        .order-summary {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            height: fit-content;
            position: sticky;
            top: 2rem;
            position: relative;
            overflow: hidden;
        }

        .order-summary::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .summary-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 1.5rem;
            text-align: center;
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 0;
            border-bottom: 1px solid #e2e8f0;
        }

        .item-details {
            flex: 1;
        }

        .item-name {
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.2rem;
        }

        .item-qty {
            font-size: 0.9rem;
            color: #718096;
        }

        .item-price {
            font-weight: 600;
            color: #38a169;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            padding: 1rem 0;
            border-bottom: 1px solid #e2e8f0;
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            padding: 1.5rem 0;
            font-size: 1.3rem;
            font-weight: 700;
            color: #2d3748;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
            color: white;
            margin: 1rem -2rem;
            padding-left: 2rem;
            padding-right: 2rem;
            border-radius: 15px;
        }

        .summary-total span:first-child {
            opacity: 0.9;
        }

        .summary-total span:last-child {
            font-size: 1.4rem;
        }

        .place-order-btn {
            width: 100%;
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            border: none;
            padding: 1.2rem;
            border-radius: 15px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 1rem;
            position: relative;
            overflow: hidden;
        }

        .place-order-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .place-order-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(122, 93, 145, 0.3);
        }

        .place-order-btn:hover::before {
            opacity: 1;
        }

        .place-order-btn span {
            position: relative;
            z-index: 1;
        }

        .security-info {
            background: linear-gradient(135deg, #f8fafc, #edf2f7);
            border: 1px solid #be93c5;
            border-radius: 10px;
            padding: 1rem;
            margin-top: 1rem;
            text-align: center;
        }

        .security-info p {
            margin: 0;
            color: #7a5d91;
            font-size: 0.9rem;
            font-weight: 600;
        }

        /* Navbar styling to match theme */
        header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }

        .logo {
            color: white !important;
            font-weight: 700;
        }

        .nav-links a {
            color: rgba(255,255,255,0.9) !important;
        }

        .nav-links a:hover {
            color: white !important;
            background: rgba(255,255,255,0.1);
        }

        @media (max-width: 768px) {
            .checkout-layout {
                grid-template-columns: 1fr;
                gap: 2rem;
            }

            .form-row {
                grid-template-columns: 1fr;
            }

            .checkout-title h1 {
                font-size: 2rem;
            }

            .payment-methods {
                grid-template-columns: 1fr;
            }

            .order-summary {
                position: relative;
                top: 0;
            }
        }
    </style>
</head>
<body>
<header>
    <nav>
        <a href="index" class="logo">🏠 HomeAppliances</a>
        <ul class="nav-links">
            <li><a href="index">Home</a></li>
            <li><a href="products">Products</a></li>
            <li><a href="cart">🛒 Cart</a></li>
            <li><a href="orders">Orders</a></li>
            <li><a href="user?action=logout">Logout (<%=session.getAttribute("user")%>)</a></li>
        </ul>
    </nav>
</header>

<div class="checkout-page">
    <div class="checkout-wrapper">
        <div class="checkout-title">
            <h1>🚀 Secure Checkout</h1>
            <p>Complete your order safely and securely</p>
        </div>

        <div class="checkout-layout">
            <div class="checkout-form">
                <form action="checkout" method="post" id="checkoutForm">
                    <!-- Shipping Information -->
                    <div class="form-section">
                        <h3 class="section-title">📦 Shipping Information</h3>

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

                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="email" required>
                        </div>

                        <div class="form-group">
                            <label for="phone">Phone Number</label>
                            <input type="tel" id="phone" name="phone" required>
                        </div>

                        <div class="form-group">
                            <label for="address">Street Address</label>
                            <input type="text" id="address" name="address" required>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="city">City</label>
                                <input type="text" id="city" name="city" required>
                            </div>
                            <div class="form-group">
                                <label for="zipCode">ZIP Code</label>
                                <input type="text" id="zipCode" name="zipCode" required>
                            </div>
                        </div>
                    </div>

                    <!-- Payment Information -->
                    <div class="form-section">
                        <h3 class="section-title">💳 Payment Information</h3>

                        <div class="payment-methods">
                            <label class="payment-method active">
                                <input type="radio" name="paymentMethod" value="card" checked>
                                <div class="payment-icon">💳</div>
                                <div>Credit Card</div>
                            </label>
                            <label class="payment-method">
                                <input type="radio" name="paymentMethod" value="upi">
                                <div class="payment-icon">📱</div>
                                <div>UPI</div>
                            </label>
                            <label class="payment-method">
                                <input type="radio" name="paymentMethod" value="wallet">
                                <div class="payment-icon">👛</div>
                                <div>Wallet</div>
                            </label>
                        </div>

                        <div id="cardDetails">
                            <div class="form-group">
                                <label for="cardNumber">Card Number</label>
                                <input type="text" id="cardNumber" name="cardNumber" placeholder="1234 5678 9012 3456" maxlength="19">
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="expiryDate">Expiry Date</label>
                                    <input type="text" id="expiryDate" name="expiryDate" placeholder="MM/YY" maxlength="5">
                                </div>
                                <div class="form-group">
                                    <label for="cvv">CVV</label>
                                    <input type="text" id="cvv" name="cvv" placeholder="123" maxlength="3">
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="cardName">Name on Card</label>
                                <input type="text" id="cardName" name="cardName">
                            </div>
                        </div>
                    </div>
                </form>
            </div>

            <!-- Order Summary -->
            <div class="order-summary">
                <h3 class="summary-title">Order Summary</h3>

                <%
                    BigDecimal total = BigDecimal.ZERO;
                    int itemCount = 0;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection conn = DriverManager.getConnection(
                                "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");

                        String sql = "SELECT c.*, p.name, p.price FROM cart c " +
                                "JOIN products p ON c.product_id = p.id WHERE c.user_id = ?";
                        PreparedStatement stmt = conn.prepareStatement(sql);
                        stmt.setInt(1, userId);
                        ResultSet rs = stmt.executeQuery();

                        while (rs.next()) {
                            BigDecimal itemPrice = rs.getBigDecimal("price");
                            int quantity = rs.getInt("quantity");
                            BigDecimal subtotal = itemPrice.multiply(new BigDecimal(quantity));
                            total = total.add(subtotal);
                            itemCount++;
                %>
                <div class="order-item">
                    <div class="item-details">
                        <div class="item-name"><%= rs.getString("name") %></div>
                        <div class="item-qty">Qty: <%= quantity %></div>
                    </div>
                    <div class="item-price">₹<%= subtotal %></div>
                </div>
                <%
                        }
                        conn.close();
                    } catch (Exception e) {
                        out.println("<p>Error loading cart: " + e.getMessage() + "</p>");
                    }
                %>

                <div class="summary-row">
                    <span>Subtotal (<%= itemCount %> items):</span>
                    <span>₹<%= total %></span>
                </div>

                <div class="summary-row">
                    <span>Shipping:</span>
                    <span>
                            <% if (total.compareTo(new BigDecimal("10000")) >= 0) { %>
                                <span style="color: #38a169; font-weight: 600;">FREE</span>
                            <% } else { %>
                                ₹500
                            <% } %>
                        </span>
                </div>

                <div class="summary-row">
                    <span>Tax (GST 18%):</span>
                    <span>₹<%= total.multiply(new BigDecimal("0.18")).setScale(2, BigDecimal.ROUND_HALF_UP) %></span>
                </div>

                <div class="summary-total">
                    <span>Total:</span>
                    <span>₹<%
                        BigDecimal shipping = total.compareTo(new BigDecimal("10000")) >= 0 ? BigDecimal.ZERO : new BigDecimal("500");
                        BigDecimal tax = total.multiply(new BigDecimal("0.18"));
                        BigDecimal finalTotal = total.add(shipping).add(tax);
                        out.print(finalTotal.setScale(2, BigDecimal.ROUND_HALF_UP));
                    %></span>
                </div>

                <button type="submit" form="checkoutForm" class="place-order-btn">
                    <span>🔒 Place Order Securely</span>
                </button>

                <div class="security-info">
                    <p>🔒 Your payment information is encrypted and secure</p>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Payment method selection
    $('.payment-method').click(function() {
        $('.payment-method').removeClass('active');
        $(this).addClass('active');
        $(this).find('input').prop('checked', true);
    });

    // Card number formatting
    $('#cardNumber').on('input', function() {
        let value = this.value.replace(/\s+/g, '').replace(/[^0-9]/gi, '');
        let formattedValue = value.match(/.{1,4}/g)?.join(' ') || value;
        this.value = formattedValue;
    });

    // Expiry date formatting
    $('#expiryDate').on('input', function() {
        let value = this.value.replace(/\D/g, '');
        if (value.length >= 2) {
            value = value.substring(0, 2) + '/' + value.substring(2, 4);
        }
        this.value = value;
    });

    // CVV validation
    $('#cvv').on('input', function() {
        this.value = this.value.replace(/\D/g, '');
    });

    // Form validation
    $('#checkoutForm').submit(function(e) {
        const paymentMethod = $('input[name="paymentMethod"]:checked').val();

        if (paymentMethod === 'card') {
            const cardNumber = $('#cardNumber').val().replace(/\s/g, '');
            const expiryDate = $('#expiryDate').val();
            const cvv = $('#cvv').val();

            if (cardNumber.length !== 16) {
                alert('Please enter a valid 16-digit card number');
                e.preventDefault();
                return;
            }

            if (!/^\d{2}\/\d{2}$/.test(expiryDate)) {
                alert('Please enter expiry date in MM/YY format');
                e.preventDefault();
                return;
            }

            if (cvv.length !== 3) {
                alert('Please enter a valid 3-digit CVV');
                e.preventDefault();
                return;
            }
        }
    });
</script>
</body>
</html>