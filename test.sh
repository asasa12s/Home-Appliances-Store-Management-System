#!/bin/bash

# Home Appliances E-Commerce - Quick Test Script
# Run this script to perform basic functionality tests

echo "🧪 Home Appliances E-Commerce - Testing Script"
echo "=============================================="

# Check if Tomcat is running
echo "1. Checking Tomcat server..."
if curl -s http://localhost:8080 > /dev/null; then
    echo "✅ Tomcat is running"
else
    echo "❌ Tomcat is not running. Please start Tomcat first."
    exit 1
fi

# Check if application is deployed
echo "2. Checking application deployment..."
if curl -s http://localhost:8080/home-appliances-ecommerce > /dev/null; then
    echo "✅ Application is deployed"
else
    echo "❌ Application is not deployed. Please deploy the WAR file."
    exit 1
fi

# Check database connection
echo "3. Checking database..."
if mysql -u root -p -e "USE home_appliances_db; SELECT COUNT(*) FROM products;" 2>/dev/null; then
    echo "✅ Database is accessible"
else
    echo "❌ Database connection failed. Please check MySQL."
fi

# Test main pages
echo "4. Testing main pages..."
pages=("index.jsp" "products.jsp" "register.jsp" "login.jsp" "about.jsp" "contact.jsp")

for page in "${pages[@]}"; do
    if curl -s "http://localhost:8080/home-appliances-ecommerce/$page" | grep -q "<html"; then
        echo "✅ $page loads correctly"
    else
        echo "❌ $page failed to load"
    fi
done

# Test static resources
echo "5. Testing static resources..."
if curl -s http://localhost:8080/home-appliances-ecommerce/css/style.css | grep -q "CSS Grid"; then
    echo "✅ CSS file loads with Grid implementation"
else
    echo "❌ CSS file not loading properly"
fi

if curl -s http://localhost:8080/home-appliances-ecommerce/js/main.js | grep -q "jQuery"; then
    echo "✅ JavaScript file loads"
else
    echo "❌ JavaScript file not loading properly"
fi

echo ""
echo "🎯 Testing Summary:"
echo "==================="
echo "✅ Basic server and deployment tests completed"
echo "✅ Manual testing required for:"
echo "   - Form submissions and validation"
echo "   - Cart operations and persistence"
echo "   - User session management"
echo "   - Responsive design on different devices"
echo ""
echo "📖 See TESTING.md for detailed test procedures"
echo "🌐 Access application at: http://localhost:8080/home-appliances-ecommerce"
