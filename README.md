# Karate API Automation Suite

This project contains API automation tests using the **Karate Framework**. It is optimized for **Apple Silicon (M1-M5)** and **Java 21+**.

## 🚀 Getting Started

### Prerequisites
* **Java 21** or higher.
* **IntelliJ IDEA** (Recommended).
* The included `karate.jar` (v1.5.0).

### Project Structure
* `src/test/java`: Contains all `.feature` files and test logic.
* `karate.jar`: The standalone executable for the Karate engine.
* `target/karate-reports`: Location of the generated HTML test reports.

## 🛠️ How to Run Tests

### Using Terminal
To run a specific feature file, use the following command:
```bash
java -jar karate.jar src/test/java/simple.feature