# 🚀 ReqRes API Automation - Karate Framework - Submission QA Engineer in MIFX

**Name:** Raihan Naiwan  
**Target API:** [ReqRes.in](https://reqres.in/)

## Automate Result
Automate Result Video can be found on this link https://drive.google.com/file/d/15HHer6rILtXsI1H3aQPQBsDMwlflN1YG/view?usp=sharing
## Overview
This project is automated API testing for QA Engineer position at MIFX
The framework is built using Karate DSL, since i have experience using it at Traveloka

## Technology Stack
* **Testing Framework:** Karate DSL (v1.4.1) & JUnit 5 & Java 17

## Framework Architecture
This project is designed to test maintainablity and reusibility since im using API calls are separated from the actual test assertions, allowing endpoints to be reused across multiple test scenarios without duplicating code.

## Execution Guide (Running via Terminal)
1. Clone this repository and navigate to the project root directory.
2. Ensure your terminal is utilizing Java 17
3. Execute the test suite using Maven with command "mvn clean test"

## Test Reporting
1. Once the tests complete, you can navigate to: target/karate-reports/ to see the report

## Assessment Portfolio
This repository is part of a 3-part submission for the MIFX QA Engineer role. You can view the other projects here:
* [UI Automation (Playwright) ↗](https://github.com/raihanrnw/raihan-mifx-ui-automation)
* [API Automation (Karate) ↗](https://github.com/raihanrnw/raihan-mifx-api-automation)
* [API Data Extraction Utility (Pyhton) ↗](https://github.com/raihanrnw/raihan-mifx-data-extraction)
  
```Directory
src/test/java/
├── test/
│   ├── UsersTest.java                 # Maven JUnit test runner engine
│   ├── user.feature                   # Main test scenarios & assertions
│   └── karate-config.js               # Global configuration 
└── steps/
    └── get-users-endpoint.feature     # Reusable API request configurations



