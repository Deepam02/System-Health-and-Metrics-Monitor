#!/bin/bash
# System Health and Metrics Monitor - GUI Launcher (Linux/Mac)

echo "================================================"
echo "System Health and Metrics Monitor - GUI"
echo "================================================"

# Check if Java is available
if ! command -v java &> /dev/null; then
    echo "ERROR: Java not found. Please install Java 11 or later."
    exit 1
fi

# Navigate to project root
cd "$(dirname "$0")/.." || exit 1

# Check if Maven is available
if ! command -v mvn &> /dev/null; then
    echo "ERROR: Maven not found. Please install Maven 3.6+"
    exit 1
fi

echo ""
echo "Building project with Maven..."
echo "--------------------------------"

# Build with Maven
mvn clean package -DskipTests
if [ $? -ne 0 ]; then
    echo "ERROR: Build failed"
    exit 1
fi

echo ""
echo "Build successful!"
echo "--------------------------------"

# Launch the GUI application
echo ""
echo "Starting System Health and Metrics Monitor..."
echo ""
java -cp target/classes com.healthmonitor.gui.HealthMonitorGUI

echo ""
echo "Application closed."

