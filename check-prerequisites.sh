#!/bin/bash

echo "🔍 CHECKING ALL PREREQUISITES FOR HOME APPLIANCES PROJECT"
echo "=========================================================="

# Check 1: Java
echo "1. Checking Java..."
if java -version 2>&1 | grep -q "version"; then
    echo "✅ Java is installed:"
    java -version 2>&1 | head -1
else
    echo "❌ Java NOT installed"
    echo "   Install: sudo apt install openjdk-11-jdk"
fi

# Check 2: Maven
echo -e "\n2. Checking Maven..."
if mvn -version 2>&1 | grep -q "Apache Maven"; then
    echo "✅ Maven is installed:"
    mvn -version 2>&1 | head -1
else
    echo "❌ Maven NOT installed"
    echo "   Install: sudo apt install maven"
fi

# Check 3: MySQL
echo -e "\n3. Checking MySQL..."
if systemctl is-active --quiet mysql; then
    echo "✅ MySQL is running"
    mysql --version 2>/dev/null || echo "   MySQL client available"
else
    echo "❌ MySQL NOT running"
    echo "   Install: sudo apt install mysql-server"
    echo "   Start: sudo systemctl start mysql"
fi

# Check 4: Tomcat
echo -e "\n4. Checking Tomcat..."
if systemctl is-active --quiet tomcat9; then
    echo "✅ Tomcat9 is running"
elif systemctl is-active --quiet tomcat; then
    echo "✅ Tomcat is running"
elif [ -d "/opt/tomcat" ]; then
    echo "⚠️  Tomcat installed but not running"
    echo "   Start: /opt/tomcat/bin/startup.sh"
else
    echo "❌ Tomcat NOT installed"
    echo "   Install: sudo apt install tomcat9"
fi

# Check 5: Network connectivity
echo -e "\n5. Checking Network..."
if ping -c 1 localhost >/dev/null 2>&1; then
    echo "✅ localhost connectivity works"
else
    echo "❌ localhost NOT working"
    echo "   Check /etc/hosts file"
fi

# Check 6: Ports
echo -e "\n6. Checking Ports..."
if ss -tlnp | grep -q ":8080"; then
    echo "✅ Port 8080 is in use:"
    ss -tlnp | grep ":8080"
else
    echo "⚠️  Port 8080 is free (Tomcat not running)"
fi

# Check 7: Project files
echo -e "\n7. Checking Project Files..."
if [ -f "pom.xml" ]; then
    echo "✅ pom.xml found"
else
    echo "❌ pom.xml NOT found - wrong directory?"
fi

if [ -f "database/schema.sql" ]; then
    echo "✅ database/schema.sql found"
else
    echo "❌ database/schema.sql NOT found"
fi

# Check 8: Build
echo -e "\n8. Checking Build..."
if [ -f "target/home-appliances-ecommerce.war" ]; then
    echo "✅ WAR file exists"
else
    echo "❌ WAR file NOT found"
    echo "   Build: mvn clean package"
fi

echo -e "\n" 
echo "🚀 QUICK FIX COMMANDS:"
echo "====================="
echo "Install all: sudo apt update && sudo apt install openjdk-11-jdk maven mysql-server tomcat9"
echo "Start services: sudo systemctl start mysql tomcat9"
echo "Build project: mvn clean package"
echo "Deploy: sudo cp target/home-appliances-ecommerce.war /var/lib/tomcat9/webapps/"
echo "Access: http://localhost:8080/home-appliances-ecommerce"
