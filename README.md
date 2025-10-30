# System Health and Metrics Monitor

A comprehensive monitoring system for Java applications that tracks JVM metrics, health status, and performance in real-time. Features both CLI and GUI interfaces for flexible deployment.

## Features

- **JVM Monitoring** - Memory usage, thread count, garbage collection metrics
- **Health Checking** - HTTP endpoint monitoring for external services
- **Report Generation** - Export metrics in JSON, HTML, and CSV formats
- **Real-time GUI** - Interactive Swing-based interface with dashboards
- **Historical Tracking** - Statistical analysis of metrics over time
- **Configurable Alerts** - Memory and CPU threshold notifications

## Quick Start

### Prerequisites

- Java 11 or later
- Maven 3.6+

### Installation

```bash
git clone <repository-url>
cd health-monitor
mvn clean package
```

### Run CLI Version

```bash
# Single metrics collection
java -jar target/java-health-monitor-1.0.0-shaded.jar --once

# Continuous monitoring
java -jar target/java-health-monitor-1.0.0-shaded.jar --continuous

# Generate report
java -jar target/java-health-monitor-1.0.0-shaded.jar --report output.json
```

### Run GUI Version

**Windows:**
```bash
.\scripts\run-gui.bat
```

**Linux/Mac:**
```bash
./scripts/run-gui.sh
```

## Configuration

### Monitoring Services

Create a `services.txt` file with endpoints to monitor:
```
MyAPI,https://api.example.com/health,200
Database,https://db.example.com/status,200
```

### GUI Configuration

Access via `Tools → Configuration` (Ctrl+,):
- Monitoring interval (default: 30 seconds)
- Alert thresholds (memory %, CPU %)
- Export settings and themes

## Project Structure

```
health-monitor/
├── src/main/java/com/healthmonitor/
│   ├── monitor/         # Core monitoring logic
│   ├── gui/             # Swing GUI components
│   └── utils/           # Report generators
├── scripts/             # Launcher scripts
├── pom.xml              # Maven configuration
└── README.md
```

## Usage Examples

### Programmatic Usage

```java
import com.healthmonitor.monitor.JVMMonitor;
import com.healthmonitor.monitor.MetricsCollector;

// Basic JVM monitoring
JVMMonitor monitor = new JVMMonitor();
Map<String, Object> metrics = monitor.collectMetrics();
System.out.println("Heap Usage: " + metrics.get("heap_usage_percentage") + "%");

// Full metrics collection with service health checks
MetricsCollector collector = new MetricsCollector(30, 100);
collector.addServiceToMonitor("API", "https://api.example.com/health");
collector.startContinuousMonitoring();
```

## Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

For issues and questions:
- Open an issue on GitHub
- Check existing documentation
- Review code examples in the source

## Acknowledgments

Built with Java Management Extensions (JMX) for JVM monitoring and Apache HttpComponents for health checking.
