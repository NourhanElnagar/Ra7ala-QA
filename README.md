# Ra7ala – Software Quality Assurance Project

<p align="center">
  **Manual Testing | API Testing | Database Testing | Bug Tracking**
</p>

## 📌 Project Overview

Ra7ala is a bus booking platform that allows passengers to search for trips, book tickets, and manage their bookings. It also provides company management features for transportation companies and administrative users.

This repository documents the Quality Assurance activities performed to evaluate the functionality, reliability, and security of the Ra7ala application.

The project focuses on identifying defects, validating application behavior, verifying API responses, and checking database consistency.

## 🎯 Project Objectives

- Understand and analyze application requirements.
- Design and execute manual test cases.
- Validate functional and negative scenarios.
- Perform API testing and response validation.
- Verify database records and data consistency using SQL queries.
- Identify, document, and track software defects.
- Prepare test execution and summary reports.

## 🧪 Testing Scope

The testing activities covered the following modules:

| Module | Testing Coverage |
|---|---|
| Authentication | Login, invalid credentials, password reset |
| Company Management | Company registration, approval, rejection, soft deletion |
| User Management | Account creation, role assignment, authorization |
| Routes & Stations | Route creation and station assignment |
| Trips Management | Trip creation, date validation, trip availability |
| Trip Search | Search with valid and invalid criteria |
| Booking | Ticket booking and seat availability |
| Payment | Payment configuration and payment data validation |
| Feedback & Ratings | Rating information and feedback availability |
| Security | Authentication, authorization, and data isolation |

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Jira | Bug reporting and defect tracking |
| Postman | API requests and response validation |
| Swagger / OpenAPI | API exploration and documentation |
| Microsoft SQL Server | Database validation |
| SQL Server Management Studio (SSMS) | Executing SQL queries and inspecting database records |
| Google Sheets | Test case management and execution tracking |
| Microsoft Excel | Test execution reports and test documentation |
| Git & GitHub | Version control and project documentation |

## 📋 Testing Activities

### 1. Requirement Analysis
- Reviewed application requirements and expected system behavior.
- Identified the main application modules and testing scenarios.
- Defined test conditions and expected results.

### 2. Test Planning & Test Case Design
- Prepared test scenarios and test cases.
- Designed positive and negative test scenarios.
- Covered functional, validation, authentication, and authorization scenarios.

### 3. Test Execution
- Executed test cases against the application.
- Compared actual results with expected results.
- Recorded execution status and supporting evidence.
- Classified test cases as Passed, Failed, Blocked, or Not Executed.

### 4. API Testing
- Tested backend endpoints using Postman.
- Validated HTTP response status codes and response data.
- Tested authentication and authorization behavior.
- Investigated API-related defects.

### 5. Database Testing
- Executed SQL queries to inspect database records.
- Verified user account creation and role assignment.
- Checked company soft deletion.
- Inspected company rating information.
- Validated booking and payment-related data.

### 6. Bug Reporting & Tracking
- Reported identified defects using Jira.
- Documented reproduction steps, expected results, and actual results.
- Attached supporting evidence.
- Linked defects to their related test cases.

## 📊 Test Execution Summary

A total of **60 test cases** were included in the recorded execution cycle.

| Execution Status | Count |
|---|---:|
| Passed | 20 |
| Failed | 9 |
| Blocked | 18 |
| Not Executed | 13 |
| **Total** | **60** |

**Pass Rate:** 68.97%

The pass rate is calculated using executed test cases with definitive outcomes (Passed and Failed).

## 🐞 Defect Tracking

Identified defects were documented and tracked using Jira.

The execution records reference the following internal defect IDs:

- BUG-001
- BUG-002
- BUG-003
- BUG-004
- BUG-005
- BUG-006
- BUG-007
- BUG-008

Each defect is associated with its relevant test case and supporting evidence.

**Jira Project:** [https://nourhanelnagar.atlassian.net/?continue=https%3A%2F%2Fnourhanelnagar.atlassian.net%2Fwelcome%2Fsoftware%3FprojectId%3D10003&atlOrigin=eyJpIjoiMDgwMzY3ZjFkZTIyNGU0ZGIzNTJmOTRmNWVkOGI2OGEiLCJwIjoiamlyYS1zb2Z0d2FyZSJ9]

## 📑 Test Documentation

The complete test documentation and execution sheets are available through Google Sheets:

**Google Sheets – Ra7ala QA Documentation**

[https://docs.google.com/spreadsheets/d/1GoSp70r6FImhQjf566gdYcsZyUInpolmtbzp63PY73c/edit?usp=sharing]

The spreadsheet includes the documented test cases and their execution results.
