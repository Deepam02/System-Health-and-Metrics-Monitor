@echo off
REM System Health and Metrics Monitor - GUI Launcher
REM This script builds and runs the GUI version

echo ================================================
echo System Health and Metrics Monitor - GUI
echo ================================================

REM Check if Java is available
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java not found. Please install Java 11 or later.
    echo Download from: https://adoptium.net/
    pause
    exit /b 1
)

REM Navigate to project root
cd /d "%~dp0\.."

REM Check if Maven is available
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Maven not found. Please install Maven 3.6+
    pause
    exit /b 1
)

echo.
echo Building project with Maven...
echo --------------------------------

REM Build with Maven
call mvn clean package -DskipTests
if %errorlevel% neq 0 (
    echo ERROR: Build failed
    pause
    exit /b 1
)

echo.
echo Build successful!
echo --------------------------------

REM Launch the GUI application
echo.
echo Starting System Health and Metrics Monitor...
echo.
java -cp target\classes com.healthmonitor.gui.HealthMonitorGUI

echo.
echo Application closed.
pause

