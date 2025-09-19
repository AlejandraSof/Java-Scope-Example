# Java Scope Example Makefile
# Author: Generated for Java-Scope-Example project

# Java compiler and runtime
JAVAC = javac
JAVA = java
JAR = jar

# Directories
SRC_DIR = src
BIN_DIR = bin
DOCS_DIR = docs
EXAMPLES_DIR = examples

# Main class
MAIN_CLASS = main.Main

# Source files
JAVA_FILES = $(shell find $(SRC_DIR) -name "*.java")
CLASS_FILES = $(JAVA_FILES:$(SRC_DIR)/%.java=$(BIN_DIR)/%.class)

# Default target
all: compile
	@echo "Java Scope Example project built successfully!"
	@echo "Use 'make run' to execute the program."

# Create bin directory if it doesn't exist
$(BIN_DIR):
	@mkdir -p $(BIN_DIR)

# Compile Java sources
compile: $(BIN_DIR) $(CLASS_FILES)
	@echo "Java compilation completed successfully!"

# Pattern rule for compiling Java files
$(BIN_DIR)/%.class: $(SRC_DIR)/%.java | $(BIN_DIR)
	@echo "Compiling $<..."
	$(JAVAC) -d $(BIN_DIR) -cp $(SRC_DIR) $<

# Run the main program
run: compile
	@echo "Running Java Scope Example..."
	@echo "==============================="
	$(JAVA) -cp $(BIN_DIR) $(MAIN_CLASS)

# Run with verbose output showing class loading
run-verbose: compile
	@echo "Running with verbose class loading..."
	$(JAVA) -verbose:class -cp $(BIN_DIR) $(MAIN_CLASS)

# Generate JavaDoc documentation
javadoc:
	@echo "Generating JavaDoc documentation..."
	@mkdir -p $(DOCS_DIR)/javadoc
	javadoc -d $(DOCS_DIR)/javadoc -cp $(SRC_DIR) -sourcepath $(SRC_DIR) \
		-subpackages main:util -windowtitle "Java Scope Example" \
		-doctitle "Java Scope Example - OOP Concepts"
	@echo "JavaDoc generated in $(DOCS_DIR)/javadoc/"

# Create executable JAR
jar: compile
	@echo "Creating JAR file..."
	echo "Main-Class: $(MAIN_CLASS)" > manifest.txt
	$(JAR) cfm JavaScopeExample.jar manifest.txt -C $(BIN_DIR) .
	@rm manifest.txt
	@echo "JAR created: JavaScopeExample.jar"

# Run from JAR
run-jar: jar
	@echo "Running from JAR file..."
	$(JAVA) -jar JavaScopeExample.jar

# Test compilation of individual classes
test-person: $(BIN_DIR)
	@echo "Testing Person class compilation..."
	$(JAVAC) -d $(BIN_DIR) -cp $(SRC_DIR) $(SRC_DIR)/util/Person.java
	@echo "Person class compiled successfully!"

test-student: $(BIN_DIR)
	@echo "Testing Student class compilation..."
	$(JAVAC) -d $(BIN_DIR) -cp $(SRC_DIR) $(SRC_DIR)/util/Person.java $(SRC_DIR)/util/Student.java
	@echo "Student class compiled successfully!"

# Demonstrate different access levels
demo-access: compile
	@echo "Demonstrating Java access modifiers..."
	@echo "======================================"
	@echo "Running Test class to show package access:"
	$(JAVA) -cp $(BIN_DIR) util.Test

# Check Java version and classpath
check-env:
	@echo "Java Environment Information:"
	@echo "============================"
	@echo "Java Version:"
	$(JAVA) -version
	@echo ""
	@echo "Java Compiler Version:"
	$(JAVAC) -version
	@echo ""
	@echo "Current CLASSPATH:"
	@echo "$(CLASSPATH)"

# Clean compiled files
clean:
	@echo "Cleaning compiled files..."
	rm -rf $(BIN_DIR)
	rm -f *.jar
	rm -f manifest.txt
	@echo "Clean completed."

# Clean documentation
clean-docs:
	@echo "Cleaning documentation..."
	rm -rf $(DOCS_DIR)/javadoc
	@echo "Documentation cleaned."

# Complete clean
clean-all: clean clean-docs
	@echo "Complete cleanup finished."

# Show class structure
show-structure:
	@echo "Project Structure:"
	@echo "=================="
	find $(SRC_DIR) -name "*.java" -exec echo "📄 {}" \;
	@echo ""
	@echo "Compiled Classes:"
	@if [ -d "$(BIN_DIR)" ]; then \
		find $(BIN_DIR) -name "*.class" -exec echo "⚙️  {}" \; 2>/dev/null || echo "No compiled classes found."; \
	else \
		echo "No compiled classes found. Run 'make compile' first."; \
	fi

# Help target
help:
	@echo "Java Scope Example Makefile"
	@echo "============================"
	@echo "Available targets:"
	@echo ""
	@echo "BUILD TARGETS:"
	@echo "  all              - Compile all Java sources (default)"
	@echo "  compile          - Compile Java source files"
	@echo "  jar              - Create executable JAR file"
	@echo ""
	@echo "EXECUTION TARGETS:"
	@echo "  run              - Run the main program"
	@echo "  run-verbose      - Run with verbose class loading"
	@echo "  run-jar          - Run from JAR file"
	@echo "  demo-access      - Demonstrate access modifier concepts"
	@echo ""
	@echo "TESTING TARGETS:"
	@echo "  test-person      - Test Person class compilation"
	@echo "  test-student     - Test Student class compilation"
	@echo ""
	@echo "DOCUMENTATION:"
	@echo "  javadoc          - Generate JavaDoc documentation"
	@echo ""
	@echo "UTILITY TARGETS:"
	@echo "  check-env        - Show Java environment information"
	@echo "  show-structure   - Display project structure"
	@echo "  clean            - Remove compiled files"
	@echo "  clean-all        - Remove all generated files"
	@echo "  help             - Show this help message"
	@echo ""
	@echo "USAGE EXAMPLES:"
	@echo "  make             # Compile the project"
	@echo "  make run         # Compile and run"
	@echo "  make javadoc     # Generate documentation"
	@echo "  make demo-access # Show access modifier demo"
	@echo ""
	@echo "OOP CONCEPTS DEMONSTRATED:"
	@echo "  • Inheritance (Student extends Person)"
	@echo "  • Encapsulation (private/protected/public access)"
	@echo "  • Method Overriding (toString() methods)"
	@echo "  • Constructor Overloading (Person constructors)"
	@echo "  • Inner Classes (Grade class in Student)"
	@echo "  • Package Organization (main/util packages)"

# Phony targets
.PHONY: all compile run run-verbose run-jar javadoc jar test-person test-student demo-access check-env clean clean-docs clean-all show-structure help
