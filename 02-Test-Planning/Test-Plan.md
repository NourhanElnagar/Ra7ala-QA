# Test Plan

**Document ID:** QA-DOC-005  
**Project Name:** Ra7ala  
**Version:** 1.0  
**Status:** Draft  
**Prepared By:** Nourhan Elnagar
**Last Updated:** December 2026

---

## 1. Introduction

### 1.1 Purpose

This Test Plan defines the overall testing approach, scope, objectives, resources, and activities required to test the Ra7ala platform.

It provides a structured approach for validating the application's functionality, usability, security, and reliability against the confirmed project requirements.

### 1.2 Project Overview

Ra7ala is a bus transportation platform that connects passengers with transportation companies and provides features for managing companies, routes, stations, trips, bookings, payments, and live tracking.

The platform includes multiple user roles, each with different responsibilities and access permissions.

### 1.3 Testing Objectives

The main testing objectives are to:

- Verify that the implemented features meet the confirmed requirements.
- Validate the main business workflows for all user roles.
- Verify authentication and authorization behavior.
- Identify functional defects and unexpected system behavior.
- Validate data integrity and business rules.
- Verify booking, seat selection, and payment workflows.
- Check the accuracy of trip schedules and station information.
- Validate the handling of invalid inputs and unexpected conditions.
- Provide clear test evidence and defect reports.

---

## 2. Test Scope

### 2.1 In Scope

The following areas are included in the initial testing scope:

| Module | Testing Coverage |
|---|---|
| Authentication and Authorization | Login, logout, authentication, and role-based access |
| Company Registration | Company registration form and submission |
| Company Approval | Approving and rejecting company registration requests |
| User Management | Creating and managing company Admin accounts |
| Route Management | Creating and managing routes |
| Station Management | Creating, viewing, and editing stations |
| Trip Management | Creating trips and managing schedules |
| Passenger Trip Search | Searching and filtering available trips |
| Seat Selection | Selecting and reserving seats |
| Ticket Booking | Booking confirmation and ticket information |
| Payment | Payment processing and payment status |
| Ticket PIN | PIN generation and verification |
| Live Tracking | Displaying bus locations and trip tracking |
| Feedback and Ratings | Submitting and viewing feedback |
| Notifications | Sending and receiving notifications |
| Dashboards | Displaying relevant statistics and information |

**Note:** The module list represents the initial testing scope. Final coverage will be confirmed after reviewing the detailed requirements and actual application implementation.

### 2.2 Out of Scope

The following areas are not included in the initial testing scope unless they are confirmed as project responsibilities:

- Testing external payment gateway internal systems.
- Testing third-party email service infrastructure.
- Testing physical GPS hardware independently from the application.
- Testing external map provider infrastructure.
- Production infrastructure and deployment testing unless access and requirements are provided.

The integration between Ra7ala and these external services remains within scope where applicable.

---

## 3. Test Types

The following testing types are planned based on the available requirements and application architecture.

| Test Type | Description |
|---|---|
| Functional Testing | Verifying that application features work according to requirements. |
| Integration Testing | Verifying communication between application components and external services. |
| UI Testing | Checking interface elements, navigation, and user interactions. |
| API Testing | Validating API endpoints, request/response behavior, and status codes. |
| Database Testing | Checking data integrity, relationships, and stored information. |
| Negative Testing | Verifying system behavior when invalid data or unexpected actions are provided. |
| Security Testing | Checking authentication, authorization, and access restrictions. |
| Regression Testing | Ensuring that existing functionality still works after changes. |
| Compatibility Testing | Checking application behavior across supported browsers and devices. |
| Usability Testing | Evaluating how easily users can navigate and use the application. |

**Note:** Performance, load, and stress testing may be considered after defining performance expectations and available testing resources.

---

## 4. Test Approach

Testing will follow a structured approach based on requirements analysis and risk assessment.

### 4.1 Requirements Analysis

- Review project documentation and available requirements.
- Identify functional requirements and business rules.
- Identify unclear requirements and open questions.
- Map requirements to relevant application modules.

### 4.2 Test Design

- Identify test scenarios for each module.
- Prepare positive and negative test cases.
- Include boundary and edge cases where applicable.
- Define expected results based on confirmed requirements.
- Prepare test data.

### 4.3 Test Execution

- Execute test cases against the available application environment.
- Compare actual results with expected results.
- Record test execution status.
- Capture screenshots or other evidence when needed.

### 4.4 Defect Reporting

- Report identified defects with clear reproduction steps.
- Include expected and actual results.
- Assign severity and priority based on impact and urgency.
- Track defect status until resolution.

### 4.5 Regression Testing

- Re-test fixed defects.
- Execute relevant test cases after application changes.
- Verify that existing functionality has not been negatively affected.

---

## 5. Test Environment

The testing environment and configuration will be confirmed before test execution.

| Component | Initial Information |
|---|---|
| Frontend | Angular 19 |
| Backend | ASP.NET Core Web API (.NET 9) |
| Database | SQL Server |
| API Testing Tool | Postman / Swagger |
| Browser | Google Chrome |
| Operating System | Windows 11 (Test Machine) |
| Test Environment | Local Development Environment (To Be Confirmed) |
| Payment Gateway | Stripe integration; test configuration to be confirmed |
| Test Accounts | To Be Prepared |
| Test Data | To Be Prepared |

---

## 6. Test Data Requirements

Initial test data categories include:

- Platform Owner account.
- Company SuperAdmin accounts.
- Company Admin accounts.
- Passenger accounts.
- Driver accounts.
- Guest access where applicable.
- Company registration requests.
- Approved and rejected companies.
- Routes and stations.
- Trips and schedules.
- Available and reserved seats.
- Bookings and tickets.
- Valid and invalid ticket PINs.
- Successful and unsuccessful payment scenarios.
- Feedback and ratings.

Test data include valid, invalid, incomplete, Duplicate Data, and boundary-value inputs where applicable.

---

## 7. Entry Criteria

Testing activities can begin when the following conditions are met:

- The application is available in a testable environment.
- Required application components are running.
- The necessary test accounts and permissions are available.
- Relevant requirements are documented and reviewed.
- Test scenarios and test cases are prepared.
- Required test data is available.
- External integrations have suitable test configurations where needed.

---

## 8. Exit Criteria

A testing cycle may be considered complete when:

- All planned test cases have been executed or their status documented.
- Critical and high-severity defects have been reported and addressed or formally accepted.
- Failed test cases have been analyzed.
- Relevant regression testing has been completed.
- Test evidence has been collected where applicable.
- A Test Summary Report has been prepared.
- Remaining issues and known limitations have been documented.

---

## 9. Defect Management

All identified defects should be documented and tracked using a consistent defect reporting process.

Each defect report should include:

- Defect ID.
- Short description.
- Affected module.
- Environment.
- Preconditions.
- Steps to reproduce.
- Expected result.
- Actual result.
- Severity.
- Priority.
- Screenshots or supporting evidence.
- Current status.

### 9.1 Defect Severity

| Severity | Description |
|---|---|
| Critical | A major failure that prevents essential system functionality or causes severe impact. |
| High | A major feature is not working correctly, with significant impact on users. |
| Medium | A feature has a functional issue, but a workaround may be available. |
| Low | A minor issue with limited functional impact or a cosmetic problem. |

### 9.2 Defect Priority

| Priority | Description |
|---|---|
| P1 - High | Requires urgent attention. |
| P2 - Medium | Should be addressed in the planned development cycle. |
| P3 - Low | Can be addressed later based on project priorities. |

---

## 10. Risks and Assumptions

### 10.1 Initial Risks

| Risk ID | Risk | Potential Impact |
|---|---|---|
| R-001 | Incomplete or unclear requirements | Incorrect test expectations or incomplete test coverage. |
| R-002 | Limited access to the test environment | Delays in test execution. |
| R-003 | External service configuration issues | Inability to complete integration testing. |
| R-004 | Missing or insufficient test data | Limited testing coverage. |
| R-005 | Unclear role permissions | Incorrect authorization expectations. |
| R-006 | Changes to application functionality | Rework in test scenarios and test cases. |

### 10.2 Assumptions

- The tester is expected to have access to the application and relevant repositories required for testing.
- Project stakeholders will provide clarification for unclear requirements.
- A suitable test environment will be made available.
- External services will provide test configurations where required.
- Test accounts and data will be prepared before the relevant test activities.

These assumptions must be reviewed and confirmed.

---

## 11. Test Deliverables

The planned QA deliverables include:

| Deliverable | Description |
|---|---|
| Project Overview | High-level description of the Ra7ala platform. |
| Requirements Analysis | Documented functional and non-functional requirements. |
| User Roles and Permissions | User roles and their documented permissions. |
| Business Rules | Rules governing application workflows and operations. |
| Test Plan | Overall testing strategy and scope. |
| Risk Analysis | Identification and assessment of testing risks. |
| Test Scenarios | High-level conditions and situations to be tested. |
| Test Cases | Detailed test steps and expected results. |
| RTM | Mapping requirements to test scenarios and test cases. |
| Bug Reports | Documentation of identified defects. |
| API Test Collection | API requests and test scripts. |
| Test Summary Report | Summary of testing activities and results. |

---
## 12. Test Schedule

The testing activities will be performed in phases according to the project requirements, application readiness, and availability of the test environment.

The following schedule represents the planned testing activities. Actual dates and durations will be confirmed based on project progress and resource availability.

| Testing Activity | Description | Planned Timeline |
|---|---|---|
| Requirements Analysis | Review requirements, business rules, user roles, and identify open questions. | 3 days |
| Test Planning | Define testing scope, approach, resources, and testing activities. | 2 days |
| Test Scenario Design | Identify test scenarios for the application modules and user workflows. | To Be Confirmed |
| Test Case Design | Prepare detailed test cases, including test steps and expected results. | To Be Confirmed |
| Test Environment Setup | Configure and verify the application, database, tools, and required test accounts. | To Be Confirmed |
| Test Execution | Execute planned test cases and document actual results. | To Be Confirmed |
| Bug Reporting and Retesting | Report identified defects, verify fixes, and update defect statuses. | To Be Confirmed |
| Regression Testing | Re-test relevant application functionality after fixes or changes. | To Be Confirmed |
| Test Summary Report | Prepare a summary of testing activities, results, defects, and remaining issues. | To Be Confirmed |

---
