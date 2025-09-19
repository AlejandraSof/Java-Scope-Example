# Usage Examples

## Basic Compilation and Execution

### Using Make
```bash
# Simple compilation and run
make run

# Compile only
make compile

# Show project structure
make show-structure
```

### Manual Java Commands
```bash
# Compile all source files
javac -d bin -cp src src/main/Main.java src/util/*.java

# Run the main program
java -cp bin main.Main

# Run with debug output
java -cp bin -verbose:class main.Main
```

## Demonstrating OOP Concepts

### Access Modifier Examples
```bash
# Show how access modifiers work
make demo-access

# This will demonstrate:
# - Which methods are accessible from different packages
# - How inheritance affects access
# - Package-private vs protected differences
```

### JavaDoc Generation
```bash
# Generate complete documentation
make javadoc

# View generated documentation
open docs/javadoc/index.html  # macOS
xdg-open docs/javadoc/index.html  # Linux
```

## Creating JAR Files

```bash
# Create executable JAR
make jar

# Run from JAR
make run-jar

# Or manually:
java -jar JavaScopeExample.jar
```

## Advanced Usage

### Custom JVM Settings
```bash
# Run with custom memory settings
java -cp bin -Xms32m -Xmx64m main.Main

# Run with debug information
java -cp bin -Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=n,address=5005 main.Main
```

### IDE Integration
```bash
# Import into Eclipse
# File -> Import -> Existing Projects into Workspace
# Select this directory

# Import into IntelliJ IDEA  
# File -> Open -> Select this directory
# IntelliJ will automatically detect the Java project structure
```
