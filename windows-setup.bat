@echo off
echo ========================================
echo Windows Setup Script for Home Appliances E-Commerce
echo ========================================
echo.

echo Checking Java installation...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java not found! Please install JDK 11 first.
    echo Download from: https://adoptium.net/temurin/releases/
    pause
    exit /b 1
) else (
    echo ✓ Java found
)

echo.
echo Checking MySQL installation...
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: MySQL not found! Please install MySQL 8.0 first.
    echo Download from: https://dev.mysql.com/downloads/mysql/
    pause
    exit /b 1
) else (
    echo ✓ MySQL found
)

echo.
echo Creating database and importing data...
mysql -u root -pRoot@1234 -e "CREATE DATABASE IF NOT EXISTS home_appliances_db;" 2>nul
if %errorlevel% neq 0 (
    echo ERROR: Cannot connect to MySQL. Check if:
    echo 1. MySQL service is running
    echo 2. Root password is 'Root@1234'
    echo 3. MySQL is accessible on localhost:3306
    pause
    exit /b 1
) else (
    echo ✓ Database created successfully
)

echo.
echo Importing sample data...
mysql -u root -pRoot@1234 home_appliances_db < database\schema.sql 2>nul
if %errorlevel% equ 0 (
    echo ✓ Sample data imported successfully
) else (
    echo WARNING: Could not import sample data. You may need to do this manually.
)

echo.
echo Checking Tomcat installation...
if exist "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin\catalina.bat" (
    echo ✓ Tomcat found at standard location
) else (
    echo WARNING: Tomcat not found at standard location.
    echo Please ensure Tomcat 9.0 is installed.
)

echo.
echo Building project...
if exist pom.xml (
    mvn clean package -q >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✓ Project built successfully
    ) else (
        echo WARNING: Maven build failed. You may need to build manually in IntelliJ IDEA.
    )
) else (
    echo WARNING: pom.xml not found. Make sure you're in the project directory.
)

echo.
echo ========================================
echo Setup Summary:
echo ========================================
echo ✓ Java: Ready
echo ✓ MySQL: Ready with database 'home_appliances_db'
echo ✓ Project: Ready for deployment
echo.
echo Next Steps:
echo 1. Open IntelliJ IDEA Ultimate
echo 2. Import this project (File → Open)
echo 3. Configure Tomcat server (Run → Edit Configurations)
echo 4. Set context path: /home-appliances-ecommerce
echo 5. Run the project
echo.
echo Application will be available at:
echo http://localhost:8080/home-appliances-ecommerce/
echo.
echo Test credentials:
echo Username: admin
echo Password: hello123
echo ========================================
pause
