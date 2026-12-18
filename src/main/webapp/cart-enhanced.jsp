<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.util.*" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer userId = (Integer) session.getAttribute("userId");

    // Get cart from session
    @SuppressWarnings("unchecked")
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");

    // Calculate cart count
    int cartCount = 0;
    if (cart != null) {
        for (Integer qty : cart.values()) {
            cartCount += qty;
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart - HomeAppliances</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        /* ADDITIONAL STYLES FOR YOUR THEME - Don't change anything else */
        body {
            background: #ffffff !important;
        }

        header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%) !important;
        }

        .logo {
            color: white !important;
        }

        .nav-links a {
            color: rgba(255,255,255,0.9) !important;
        }

        .nav-links a:hover {
            color: white !important;
            background: rgba(255,255,255,0.15) !important;
        }

        .btn-primary {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important;
            color: white !important;
        }

        .btn-secondary {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%) !important;
            color: white !important;
        }

        .cart-header {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important;
            color: white !important;
        }

        .cart-items-header {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%) !important;
            border-bottom: 2px solid #7a5d91 !important;
        }

        .items-count {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important;
            color: white !important;
        }

        .cart-item {
            border-bottom: 1px solid rgba(122, 93, 145, 0.2) !important;
        }

        .cart-item:hover {
            background: linear-gradient(135deg, rgba(190, 147, 197, 0.05) 0%, rgba(154, 171, 198, 0.05) 30%, rgba(123, 198, 204, 0.05) 100%) !important;
        }

        .item-category {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important;
            color: white !important;
        }

        .item-price {
            color: #7a5d91 !important;
        }

        .qty-btn {
            border: 2px solid #7a5d91 !important;
            color: #7a5d91 !important;
            background: white !important;
        }

        .qty-btn:hover {
            background: #7a5d91 !important;
            color: white !important;
        }

        .quantity-input {
            border: 2px solid #7a5d91 !important;
            background: #f8fafc !important;
        }

        .subtotal-amount {
            color: #7bc6cc !important;
        }

        .btn-remove {
            background: #be93c5 !important;
            color: white !important;
        }

        .btn-remove:hover {
            background: #a87bb0 !important;
        }

        .cart-summary {
            border: 2px solid #7a5d91 !important;
        }

        .summary-row.total {
            background: linear-gradient(135deg, rgba(190, 147, 197, 0.1) 0%, rgba(154, 171, 198, 0.1) 30%, rgba(123, 198, 204, 0.1) 100%) !important;
        }

        .total-amount {
            color: #7bc6cc !important;
        }

        .free-shipping {
            color: #7bc6cc !important;
        }

        .free-shipping-notice {
            background: linear-gradient(135deg, rgba(123, 198, 204, 0.1) 0%, rgba(190, 147, 197, 0.1) 100%) !important;
            border-left: 4px solid #7bc6cc !important;
        }

        .btn-checkout {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%) !important;
            color: white !important;
        }

        .trust-badges {
            border: 2px solid #9aabc6 !important;
        }

        .trust-item:hover {
            background: linear-gradient(135deg, rgba(190, 147, 197, 0.1) 0%, rgba(154, 171, 198, 0.1) 100%) !important;
        }

        .empty-cart {
            background: white !important;
            border: 2px dashed #be93c5 !important;
        }

        .empty-cart-icon {
            color: #be93c5 !important;
        }

        footer {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%) !important;
            color: white !important;
        }

        .footer-links a {
            color: rgba(255,255,255,0.8) !important;
        }

        .footer-links a:hover {
            color: #be93c5 !important;
        }
    </style>
</head>
<body>
<!-- ALL YOUR ORIGINAL HTML CODE STAYS EXACTLY THE SAME -->
<header>
    <nav>
        <a href="index.jsp" class="logo">🏠 HomeAppliances</a>
        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="products.jsp">Products</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp">Contact</a></li>
            <li><a href="cart.jsp" class="active">🛒 Cart (<span id="cart-count"><%=cartCount%></span>)</a></li>
            <li><a href="orders.jsp">Orders</a></li>
            <li><a href="user?action=logout">Logout (<%=session.getAttribute("username")%>)</a></li>
        </ul>
    </nav>
</header>

<main>
    <!-- Breadcrumb -->
    <div class="breadcrumb">
        <a href="index.jsp">Home</a> > <span>Shopping Cart</span>
    </div>

    <!-- Cart Header -->
    <div class="cart-header">
        <h1>🛒 Your Shopping Cart</h1>
        <p>Review your items and proceed to checkout</p>
    </div>

    <div class="cart-container">
        <%
            BigDecimal total = BigDecimal.ZERO;
            boolean hasItems = false;

            if (cart != null && !cart.isEmpty()) {
                hasItems = true;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/home_appliances_db", "root", "121999");
        %>

        <!-- Cart Items Section -->
        <div class="cart-items-section">
            <div class="cart-items-header">
                <h2>Cart Items</h2>
                <span class="items-count" id="items-count"><%=cart.size()%> item(s)</span>
            </div>

            <div class="cart-items-list">
                <%
                    for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                        int productId = entry.getKey();
                        int quantity = entry.getValue();

                        String sql = "SELECT * FROM products WHERE id = ?";
                        PreparedStatement stmt = conn.prepareStatement(sql);
                        stmt.setInt(1, productId);
                        ResultSet rs = stmt.executeQuery();

                        if (rs.next()) {
                            BigDecimal itemPrice = rs.getBigDecimal("price");
                            BigDecimal subtotal = itemPrice.multiply(new BigDecimal(quantity));
                            total = total.add(subtotal);
                %>
                <div class="cart-item" data-product-id="<%= productId %>">
                    <div class="item-image">
                        <img src="<%= rs.getString("image_url") != null ? rs.getString("image_url") : "https://via.placeholder.com/120x120/f8f9fa/495057?text=" + rs.getString("name").replaceAll(" ", "+") %>"
                             alt="<%= rs.getString("name") %>">
                    </div>

                    <div class="item-details">
                        <div class="item-category"><%= rs.getString("category") %></div>
                        <h3 class="item-name"><%= rs.getString("name") %></h3>
                        <div class="item-price">$<%= itemPrice %> each</div>
                        <div class="item-availability">✅ In Stock</div>
                    </div>

                    <div class="item-quantity">
                        <label>Quantity:</label>
                        <div class="quantity-controls">
                            <button class="qty-btn decrease" onclick="updateQuantity(<%= productId %>, -1)">-</button>
                            <input type="number" class="quantity-input" id="qty-<%= productId %>" value="<%= quantity %>" min="1" max="10" readonly>
                            <button class="qty-btn increase" onclick="updateQuantity(<%= productId %>, 1)">+</button>
                        </div>
                    </div>

                    <div class="item-subtotal">
                        <div class="subtotal-label">Subtotal:</div>
                        <div class="subtotal-amount">$<%= subtotal.setScale(2, BigDecimal.ROUND_HALF_UP) %></div>
                    </div>

                    <div class="item-actions">
                        <button class="btn-remove" onclick="removeItem(<%= productId %>)">
                            🗑️ Remove
                        </button>
                    </div>
                </div>
                <%
                        }
                        rs.close();
                        stmt.close();
                    }
                    conn.close();
                %>
            </div>
        </div>

        <!-- Cart Summary Section -->
        <div class="cart-summary-section">
            <div class="cart-summary">
                <h2>Order Summary</h2>

                <div class="summary-row">
                    <span>Subtotal:</span>
                    <span class="amount">$<span id="cart-subtotal"><%= total.setScale(2, BigDecimal.ROUND_HALF_UP) %></span></span>
                </div>

                <div class="summary-row">
                    <span>Shipping:</span>
                    <span class="amount shipping-amount">
                            <% if (total.compareTo(new BigDecimal("500")) >= 0) { %>
                                <span class="free-shipping">FREE</span>
                            <% } else { %>
                                $25.00
                            <% } %>
                        </span>
                </div>

                <div class="summary-row">
                    <span>Tax (10%):</span>
                    <span class="amount">$<span id="cart-tax"><%= total.multiply(new BigDecimal("0.10")).setScale(2, BigDecimal.ROUND_HALF_UP) %></span></span>
                </div>

                <div class="summary-divider"></div>

                <div class="summary-row total-row">
                    <span>Total:</span>
                    <span class="amount total-amount">$<span id="cart-total">
                            <%
                                BigDecimal shipping = total.compareTo(new BigDecimal("500")) >= 0 ? BigDecimal.ZERO : new BigDecimal("25.00");
                                BigDecimal tax = total.multiply(new BigDecimal("0.10"));
                                BigDecimal finalTotal = total.add(shipping).add(tax);
                            %>
                            <%= finalTotal.setScale(2, BigDecimal.ROUND_HALF_UP) %>
                        </span></span>
                </div>

                <div class="free-shipping-notice">
                    <% if (total.compareTo(new BigDecimal("500")) < 0) { %>
                    <p>💡 Add $<%= new BigDecimal("500").subtract(total).setScale(2, BigDecimal.ROUND_HALF_UP) %> more for FREE shipping!</p>
                    <% } else { %>
                    <p>🎉 You qualify for FREE shipping!</p>
                    <% } %>
                </div>

                <div class="checkout-actions">
                    <a href="checkout.jsp" class="btn btn-primary btn-checkout">
                        🚀 Proceed to Checkout
                    </a>
                    <a href="products.jsp" class="btn btn-secondary">
                        🛍️ Continue Shopping
                    </a>
                </div>
            </div>

            <!-- Trust Badges -->
            <div class="trust-badges">
                <div class="trust-item">
                    <span>🔒</span>
                    <span>Secure Payment</span>
                </div>
                <div class="trust-item">
                    <span>🚚</span>
                    <span>Fast Delivery</span>
                </div>
                <div class="trust-item">
                    <span>↩️</span>
                    <span>Easy Returns</span>
                </div>
            </div>
        </div>

        <%
        } catch (Exception e) {
        %>
        <div class="error-message">
            <h2>Error Loading Cart</h2>
            <p>Error: <%= e.getMessage() %></p>
            <a href="products.jsp" class="btn btn-primary">Continue Shopping</a>
        </div>
        <%
            }
        } else {
        %>
        <!-- Empty Cart -->
        <div class="empty-cart">
            <div class="empty-cart-icon">🛒</div>
            <h2>Your cart is empty</h2>
            <p>Looks like you haven't added any items to your cart yet.</p>
            <a href="products.jsp" class="btn btn-primary">Start Shopping</a>
        </div>
        <%
            }
        %>
    </div>
</main>

<footer>
    <div class="footer-content">
        <div class="footer-links">
            <a href="about.jsp">About Us</a>
            <a href="contact.jsp">Contact</a>
            <a href="#">Privacy Policy</a>
            <a href="#">Terms of Service</a>
        </div>
        <p>&copy; 2026 HomeAppliances. All rights reserved.</p>
    </div>
</footer>

<script>
    function updateQuantity(productId, change) {
        const input = document.getElementById('qty-' + productId);
        let newQuantity = parseInt(input.value) + change;

        if (newQuantity >= 1 && newQuantity <= 10) {
            $.ajax({
                url: 'cart',
                method: 'POST',
                data: {
                    action: 'update',
                    productId: productId,
                    quantity: newQuantity
                },
                dataType: 'json',
                success: function(response) {
                    if (response.success) {
                        document.getElementById('cart-count').textContent = response.cartCount;
                        location.reload();
                    }
                },
                error: function(xhr, status, error) {
                    alert('Error updating quantity: ' + error);
                }
            });
        }
    }

    function removeItem(productId) {
        if (confirm('Remove this item from cart?')) {
            $.ajax({
                url: 'cart',
                method: 'POST',
                data: {
                    action: 'remove',
                    productId: productId
                },
                dataType: 'json',
                success: function(response) {
                    if (response.success) {
                        document.getElementById('cart-count').textContent = response.cartCount;
                        location.reload();
                    }
                },
                error: function(xhr, status, error) {
                    alert('Error removing item: ' + error);
                }
            });
        }
    }

    $(document).ready(function() {
        const itemCount = $('.cart-item').length;
        $('#items-count').text(itemCount + ' item' + (itemCount !== 1 ? 's' : ''));
    });
</script>
</body>
</html>