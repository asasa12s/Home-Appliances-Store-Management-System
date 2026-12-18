<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - HomeAppliances</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            line-height: 1.6;
            color: #2d3748;
            background: #ffffff;
        }

        /* HEADER - Updated with your theme */
        .header {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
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
            color: white;
            text-decoration: none;
        }
        .nav-menu {
            display: flex;
            list-style: none;
            gap: 2rem;
        }
        .nav-menu a {
            text-decoration: none;
            color: rgba(255,255,255,0.9);
            font-weight: 500;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            transition: all 0.3s;
        }
        .nav-menu a:hover, .nav-menu a.active {
            color: white;
            background: rgba(255,255,255,0.15);
        }
        .nav-actions {
            display: flex;
            gap: 1rem;
            align-items: center;
        }
        .btn {
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
        }

        /* IMPORTANT: KEEP BUTTON COLORS AS IN ORIGINAL */
        /* Login button: transparent outline */
        .btn-outline {
            border: 2px solid white;
            color: white;
            background: transparent;
        }
        .btn-outline:hover {
            background: rgba(255,255,255,0.1);
        }

        /* Register button: WHITE background with PURPLE text */
        .btn-primary {
            background: white;
            color: #7a5d91; /* Your theme purple color */
        }
        .btn-primary:hover {
            background: #f0f0f0;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        /* HERO SECTION - Updated with your gradient */
        .hero {
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 30%, #7bc6cc 100%);
            color: white;
            padding: 8rem 2rem 4rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><radialGradient id="grad1" cx="50%" cy="50%" r="50%"><stop offset="0%" style="stop-color:rgba(255,255,255,0.1);stop-opacity:1" /><stop offset="100%" style="stop-color:rgba(255,255,255,0);stop-opacity:1" /></radialGradient></defs><circle cx="20" cy="20" r="2" fill="url(%23grad1)"/><circle cx="80" cy="40" r="3" fill="url(%23grad1)"/><circle cx="40" cy="80" r="2" fill="url(%23grad1)"/></svg>');
            animation: float 20s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(180deg); }
        }

        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 800px;
            margin: 0 auto;
        }

        .hero h1 {
            font-size: clamp(2.5rem, 5vw, 4rem);
            font-weight: 800;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, #ffffff 0%, #f0f9ff 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero p {
            font-size: 1.25rem;
            margin-bottom: 2rem;
            opacity: 0.9;
        }

        /* MAIN CONTENT */
        .container { max-width: 1200px; margin: 0 auto; padding: 0 2rem; }
        .section { padding: 4rem 0; background: #ffffff; }

        /* STORY SECTION */
        .story-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4rem;
            align-items: center;
        }

        .story-text h2 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            color: #2d3748;
        }

        .story-text p {
            color: #718096;
            font-size: 1.1rem;
            margin-bottom: 1.5rem;
            line-height: 1.8;
        }

        .story-image {
            position: relative;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .story-image img {
            width: 100%;
            height: 400px;
            object-fit: cover;
        }

        /* STATS SECTION */
        .stats {
            background: #f8fafc;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 2rem;
        }

        .stat-card {
            background: white;
            padding: 2.5rem 2rem;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
        }

        .stat-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(190, 147, 197, 0.2);
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 800;
            color: #7a5d91;
            margin-bottom: 0.5rem;
            display: block;
        }

        .stat-label {
            font-size: 1.1rem;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.5rem;
        }

        .stat-description {
            color: #718096;
            font-size: 0.9rem;
        }

        /* VALUES SECTION */
        .section-title {
            text-align: center;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 3rem;
            color: #2d3748;
        }

        .values-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .value-card {
            background: #ffffff;
            padding: 2.5rem;
            border-radius: 20px;
            text-align: center;
            border: 1px solid #e2e8f0;
            transition: all 0.3s;
            position: relative;
        }

        .value-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(190, 147, 197, 0.15);
            border-color: #be93c5;
        }

        .value-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            color: white;
            font-size: 2rem;
            box-shadow: 0 10px 25px rgba(190, 147, 197, 0.3);
        }

        .value-card h3 {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #2d3748;
        }

        .value-card p {
            color: #718096;
            line-height: 1.7;
        }

        /* TEAM SECTION */
        .team {
            background: #f8fafc;
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
        }

        .team-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }

        .team-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(190, 147, 197, 0.2);
        }

        .team-image {
            width: 100%;
            height: 250px;
            background: linear-gradient(135deg, #be93c5 0%, #9aabc6 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 4rem;
        }

        .team-info {
            padding: 2rem;
            text-align: center;
        }

        .team-name {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: #2d3748;
        }

        .team-role {
            color: #7a5d91;
            font-weight: 600;
            margin-bottom: 1rem;
        }

        .team-description {
            color: #718096;
            line-height: 1.6;
        }

        /* CTA SECTION */
        .cta {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .cta::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="20" cy="20" r="2" fill="rgba(255,255,255,0.1)"/><circle cx="80" cy="40" r="3" fill="rgba(255,255,255,0.1)"/><circle cx="40" cy="80" r="2" fill="rgba(255,255,255,0.1)"/></svg>');
            animation: float 15s ease-in-out infinite;
        }

        .cta-content {
            position: relative;
            z-index: 2;
        }

        .cta h2 {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 1rem;
        }

        .cta p {
            font-size: 1.2rem;
            margin-bottom: 2rem;
            opacity: 0.9;
        }

        .cta-btn {
            background: white;
            color: #7a5d91;
            padding: 1rem 2rem;
            font-size: 1.1rem;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        .cta-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
        }

        /* FOOTER */
        .footer {
            background: linear-gradient(135deg, #7a5d91 0%, #5c7aa3 100%);
            color: white;
            padding: 2rem 0;
            text-align: center;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-menu { display: none; }
            .story-content { grid-template-columns: 1fr; gap: 2rem; }
            .stats-grid { grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); }
            .values-grid { grid-template-columns: 1fr; }
            .team-grid { grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); }
        }
    </style>
</head>
<body>
<header class="header">
    <nav class="nav">
        <a href="index.jsp" class="logo">
            <i class="fas fa-home"></i> HomeAppliances
        </a>
        <ul class="nav-menu">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="products.jsp">Products</a></li>
            <li><a href="about.jsp" class="active">About</a></li>
            <li><a href="contact.jsp">Contact</a></li>
        </ul>
        <div class="nav-actions">
            <%
                HttpSession userSession = request.getSession(false);
                if (userSession != null && userSession.getAttribute("userId") != null) {
                    String username = (String) userSession.getAttribute("username");
                    String role = (String) userSession.getAttribute("role");
            %>
            <span style="color: rgba(255,255,255,0.9);">Welcome, <%=username%></span>

            <% if ("admin".equals(role)) { %>
            <a href="admin?action=dashboard" class="btn btn-outline" style="background: rgba(255,107,107,0.2); color: white;">
                <i class="fas fa-cogs"></i> Admin Panel
            </a>
            <% } %>

            <a href="user?action=logout" class="btn btn-primary">Logout</a>
            <%
            } else {
            %>
            <!-- LOGIN BUTTON: White outline -->
            <a href="login.jsp" class="btn btn-outline">
                <i class="fas fa-sign-in-alt"></i> Login
            </a>

            <!-- REGISTER BUTTON: White background with purple text -->
            <a href="register.jsp" class="btn btn-primary">
                <i class="fas fa-user-plus"></i> Register
            </a>
            <%
                }
            %>
        </div>
    </nav>
</header>

<section class="hero">
    <div class="hero-content">
        <h1>About HomeAppliances</h1>
        <p>Transforming homes with premium appliances since 2020. Discover our story, values, and commitment to excellence.</p>
    </div>
</section>

<section class="section story">
    <div class="container">
        <div class="story-content">
            <div class="story-text">
                <h2>Our Story</h2>
                <p>Founded in 2020, HomeAppliances began with a simple mission: to make premium home appliances accessible to everyone. What started as a small family business has grown into a trusted name in the industry.</p>
                <p>We believe that the right appliances can transform not just your home, but your entire lifestyle. That's why we carefully curate every product in our collection, ensuring it meets our high standards for quality, innovation, and design.</p>
                <p>Today, we're proud to serve thousands of satisfied customers across the country, helping them create the homes of their dreams with our premium appliance solutions.</p>
            </div>
            <div class="story-image">
                <img src="https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=600&h=400&fit=crop" alt="Modern Kitchen">
            </div>
        </div>
    </div>
</section>

<section class="section stats">
    <div class="container">
        <div class="stats-grid">
            <div class="stat-card">
                <span class="stat-number" data-count="5000">0</span>
                <div class="stat-label">Happy Customers</div>
                <div class="stat-description">Satisfied customers nationwide</div>
            </div>
            <div class="stat-card">
                <span class="stat-number" data-count="15">0</span>
                <div class="stat-label">Premium Products</div>
                <div class="stat-description">Carefully curated appliances</div>
            </div>
            <div class="stat-card">
                <span class="stat-number" data-count="5">0</span>
                <div class="stat-label">Categories</div>
                <div class="stat-description">Complete home solutions</div>
            </div>
            <div class="stat-card">
                <span class="stat-number" data-count="99">0</span>
                <div class="stat-label">Satisfaction Rate</div>
                <div class="stat-description">Customer satisfaction %</div>
            </div>
        </div>
    </div>
</section>

<section class="section values">
    <div class="container">
        <h2 class="section-title">Our Values</h2>
        <div class="values-grid">
            <div class="value-card">
                <div class="value-icon">
                    <i class="fas fa-star"></i>
                </div>
                <h3>Quality First</h3>
                <p>We never compromise on quality. Every product is rigorously tested and meets our strict standards before reaching our customers.</p>
            </div>
            <div class="value-card">
                <div class="value-icon">
                    <i class="fas fa-heart"></i>
                </div>
                <h3>Customer Focus</h3>
                <p>Our customers are at the heart of everything we do. We listen, understand, and deliver solutions that exceed expectations.</p>
            </div>
            <div class="value-card">
                <div class="value-icon">
                    <i class="fas fa-lightbulb"></i>
                </div>
                <h3>Innovation</h3>
                <p>We embrace the latest technologies and innovations to bring you the most advanced and efficient home appliances available.</p>
            </div>
        </div>
    </div>
</section>

<section class="section team">
    <div class="container">
        <h2 class="section-title">Meet Our Team</h2>
        <div class="team-grid">
            <div class="team-card">
                <div class="team-image">
                    <i class="fas fa-user"></i>
                </div>
                <div class="team-info">
                    <h3 class="team-name">Sarah Johnson</h3>
                    <div class="team-role">CEO & Founder</div>
                    <p class="team-description">Visionary leader with 15+ years in the appliance industry, passionate about bringing innovation to every home.</p>
                </div>
            </div>
            <div class="team-card">
                <div class="team-image">
                    <i class="fas fa-user"></i>
                </div>
                <div class="team-info">
                    <h3 class="team-name">Michael Chen</h3>
                    <div class="team-role">Head of Product</div>
                    <p class="team-description">Expert in product curation and quality assurance, ensuring every appliance meets our high standards.</p>
                </div>
            </div>
            <div class="team-card">
                <div class="team-image">
                    <i class="fas fa-user"></i>
                </div>
                <div class="team-info">
                    <h3 class="team-name">Emily Rodriguez</h3>
                    <div class="team-role">Customer Success</div>
                    <p class="team-description">Dedicated to ensuring every customer has an exceptional experience from purchase to delivery.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="section cta">
    <div class="container">
        <div class="cta-content">
            <h2>Ready to Transform Your Home?</h2>
            <p>Explore our premium collection and discover the perfect appliances for your lifestyle.</p>
            <a href="products.jsp" class="cta-btn">
                <span>Shop Now</span>
                <i class="fas fa-arrow-right"></i>
            </a>
        </div>
    </div>
</section>

<footer class="footer">
    <div class="container">
        <p>&copy; 2026 HomeAppliances. All rights reserved.</p>
    </div>
</footer>

<script>
    $(document).ready(function() {
        // Animate counters when they come into view
        let countersAnimated = false;

        $(window).scroll(function() {
            if (!countersAnimated && isElementInViewport($('.stats'))) {
                animateCounters();
                countersAnimated = true;
            }
        });

        // Check if element is in viewport
        function isElementInViewport(element) {
            const elementTop = element.offset().top;
            const elementBottom = elementTop + element.outerHeight();
            const viewportTop = $(window).scrollTop();
            const viewportBottom = viewportTop + $(window).height();

            return elementBottom > viewportTop && elementTop < viewportBottom;
        }

        // Animate counter numbers
        function animateCounters() {
            $('.stat-number').each(function() {
                const target = parseInt($(this).data('count'));
                const element = $(this);
                let current = 0;
                const increment = target / 60;

                const timer = setInterval(() => {
                    current += increment;
                    if (current >= target) {
                        current = target;
                        clearInterval(timer);
                    }

                    if (target === 99) {
                        element.text(Math.floor(current) + '%');
                    } else {
                        element.text(Math.floor(current).toLocaleString());
                    }
                }, 25);
            });
        }

        // Trigger animation on page load if stats are visible
        if (isElementInViewport($('.stats'))) {
            animateCounters();
            countersAnimated = true;
        }
    });
</script>
</body>
</html>