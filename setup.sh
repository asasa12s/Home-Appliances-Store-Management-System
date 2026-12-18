#!/bin/bash

echo "🚀 Setting up Home Appliances E-Commerce Project"
echo "================================================"

# Check if we're in the right directory
if [ ! -f "pom.xml" ]; then
    echo "❌ Please run this script from the project root directory"
    exit 1
fi

# Step 1: Install required packages
echo "📦 Installing required packages..."
sudo apt update
sudo apt install -y openjdk-11-jdk maven mysql-server

# Step 2: Setup MySQL
echo "🗄️ Setting up MySQL database..."
sudo systemctl start mysql
sudo systemctl enable mysql

# Create database (you'll need to enter MySQL root password)
echo "Creating database..."
mysql -u root -p << EOF
CREATE DATABASE IF NOT EXISTS home_appliances_db;
USE home_appliances_db;
source database/schema.sql;
EOF

# Step 3: Install Tomcat
echo "🐱 Installing Tomcat..."
sudo apt install -y tomcat9 tomcat9-admin

# Step 4: Build the project
echo "🔨 Building project..."
mvn clean package

# Step 5: Deploy to Tomcat
echo "🚀 Deploying to Tomcat..."
sudo cp target/home-appliances-ecommerce.war /var/lib/tomcat9/webapps/

# Step 6: Start Tomcat
echo "▶️ Starting Tomcat..."
sudo systemctl start tomcat9
sudo systemctl enable tomcat9

# Step 7: Wait for deployment
echo "⏳ Waiting for deployment..."
sleep 10

# Step 8: Check if it's running
echo "🔍 Checking if application is running..."
if curl -s http://localhost:8080/home-appliances-ecommerce > /dev/null; then
    echo "✅ SUCCESS! Application is running at:"
    echo "🌐 http://localhost:8080/home-appliances-ecommerce"
else
    echo "❌ Application not responding. Checking logs..."
    sudo tail -20 /var/log/tomcat9/catalina.out
fi

echo ""
echo "📋 Quick Commands:"
echo "View logs: sudo tail -f /var/log/tomcat9/catalina.out"
echo "Restart Tomcat: sudo systemctl restart tomcat9"
echo "Stop Tomcat: sudo systemctl stop tomcat9"
echo ""
echo "🌐 Access your application at: http://localhost:8080/home-appliances-ecommerce"
