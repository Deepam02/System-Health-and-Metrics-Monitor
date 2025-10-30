# Contributing to System Health and Metrics Monitor

Thank you for considering contributing to System Health and Metrics Monitor! This document provides guidelines for contributing to the project.

## How to Contribute

### Reporting Bugs

- **Check existing issues** before creating a new one
- Use the GitHub issue tracker
- Include:
  - JVM version and OS
  - Steps to reproduce
  - Expected vs actual behavior
  - Relevant logs or screenshots

### Suggesting Features

- Open an issue with the `enhancement` label
- Clearly describe the feature and use case
- Explain why it would benefit other users

### Pull Requests

1. **Fork the repository** and create a branch from `main`
2. **Follow the code style**:
   - Use meaningful variable and method names
   - Add JavaDoc comments for public methods
   - Keep methods focused and concise
3. **Write tests** if adding new functionality
4. **Update documentation** if changing behavior
5. **Ensure builds pass**: `mvn clean package`
6. **Commit with clear messages**:
   - Use present tense ("Add feature" not "Added feature")
   - Keep first line under 50 characters
   - Add detailed description if needed

### Code Style

- Follow standard Java conventions
- Use 4 spaces for indentation
- Maximum line length: 120 characters
- Place opening brace on same line
- Use descriptive names over comments

### Development Setup

```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/health-monitor.git
cd health-monitor

# Build the project
mvn clean package

# Run tests
mvn test

# Run the application
java -jar target/java-health-monitor-1.0.0-shaded.jar
```

### Project Structure

- `src/main/java/com/healthmonitor/monitor/` - Core monitoring logic
- `src/main/java/com/healthmonitor/gui/` - GUI components
- `src/main/java/com/healthmonitor/utils/` - Utility classes
- `scripts/` - Build and deployment scripts

### Testing

- Write unit tests for new features
- Ensure existing tests pass
- Test on multiple JVM versions if possible

## Code of Conduct

- Be respectful and constructive
- Welcome newcomers
- Focus on what is best for the community
- Show empathy towards other contributors

## Questions?

Open an issue with the `question` label or start a discussion.

Thank you for contributing!
