# Ra7ala – Project Overview

| Document Information | Details |
|---|---|
| Project Name | Ra7ala |
| Document ID | QA-DOC-001 |
| Document Type | Project Overview |
| Version | 1.0 |
| Status | Draft |
| Prepared By | Nourhan Elnagar|
| Last Updated |  December 2026 |

---

## 1. Project Description

Ra7ala is a Transportation Management and Bus Booking Platform that connects passengers with transportation companies.

The platform allows passengers to search for available bus trips, select seats, make reservations, complete payments, and track their trips.

It also provides transportation companies with management capabilities to organize their buses, drivers, routes, stations, and trips.

Additionally, the platform owner can manage registered companies and monitor the overall platform.

## 2. Project Objectives

The main objectives of Ra7ala are:

- Provide passengers with an easy and convenient bus booking experience.
- Allow transportation companies to manage their transportation operations.
- Enable passengers to search for trips and book available seats.
- Support secure online payments.
- Provide real-time bus tracking.
- Allow passengers to submit ratings and feedback.
- Provide centralized platform management for the Platform Owner.

## 3. User Roles

The system identifies the following user roles:

| Role | Description |
|---|---|
| Owner | Responsible for managing the entire platform and transportation companies. |
| SuperAdmin | Represents the company owner and manages a specific transportation company. |
| Admin | Manages operational activities within an associated transportation company. |
| Passenger | Searches for trips, books seats, makes payments, and submits feedback. |
| Driver | Views assigned trips and verifies passenger tickets using PIN codes. |
| Guest | Unauthenticated visitor who can access public pages and company registration. |

**Note:** Guest is identified as a frontend access state. Its backend role representation requires further verification.

## 4. Main System Modules

Based on the available project documentation and initial business requirements, the main modules include:

| Module ID | Module Name | Description |
|---|---|---|
| MOD-01 | Authentication & Authorization | User registration, login, and role-based access control. |
| MOD-02 | Company Management | Company registration, approval, rejection, and management. |
| MOD-03 | User Management | Management of company administrators and drivers. |
| MOD-04 | Bus Management | Bus registration and management of bus facilities. |
| MOD-05 | Route Management | Creation and management of transportation routes. |
| MOD-06 | Station Management | Management of cities and stations. |
| MOD-07 | Trip Management | Scheduling trips and managing trip assignments and statuses. |
| MOD-08 | Trip Search | Searching and filtering available trips. |
| MOD-09 | Booking Management | Seat selection, booking creation, and cancellation. |
| MOD-10 | Payment Management | Online payment processing and refunds through Stripe. |
| MOD-11 | Ticket & PIN Verification | Ticket generation and passenger PIN verification. |
| MOD-12 | Live Tracking | Tracking bus locations during trips. |
| MOD-13 | Ratings & Feedback | Collecting trip and company ratings and feedback. |
| MOD-14 | Notifications | Sending notifications to users. |
| MOD-15 | Dashboard & Analytics | Displaying platform and company statistics. |
| MOD-16 | AI Chatbot | Providing an AI-powered assistant for passenger inquiries. |

**Note:** The module list is an initial inventory. Each module will be validated against the actual implementation and detailed requirements.

## 5. Technology Stack

### 5.1 Backend

| Technology | Purpose |
|---|---|
| ASP.NET Core Web API (.NET 9) | Backend application development. |
| Entity Framework Core 9 | Object-relational mapping and database operations. |
| SQL Server | Relational database management. |
| ASP.NET Core Identity | User and identity management. |
| JWT Bearer | Authentication and authorization. |
| Stripe .NET SDK | Payment processing. |
| Google Gemini | AI chatbot integration. |
| MailKit / SMTP | Email communication. |
| Swagger / OpenAPI | API documentation and exploration. |

### 5.2 Frontend

| Technology | Purpose |
|---|---|
| Angular 19 | Frontend application development. |
| PrimeNG 19 | UI component library. |
| Bootstrap 5.3 | Responsive UI styling. |
| RxJS 7.8 | Reactive programming and state management. |
| Angular HttpClient | Communication with backend APIs. |
| JWT Interceptors | Attaching authentication tokens to requests. |
| ngx-toastr | Displaying notification messages. |
| Stripe.js | Frontend payment integration. |

## 6. Application Architecture

### Backend Architecture

The backend follows Clean Architecture with separate layers:

- **Domain:** Contains entities, enums, and repository interfaces.
- **Application:** Contains business logic, services, and DTOs.
- **Infrastructure:** Handles database operations, repositories, and external services.
- **Presentation:** Contains API controllers, application configuration, and entry points.

### Frontend Architecture

The frontend follows Angular Standalone Components architecture.

Main application sections include:

- Core
- Features
- Layout
- Shared

The frontend also uses role-based route guards and HTTP interceptors.

## 7. Main Repositories

| Component | Repository |
|---|---|
| Backend API | https://github.com/Ra7alaa/Ra7ala-api |
| Frontend Application | https://github.com/Ra7alaa/Ra7ala-angular |

## 8. High-Level QA Scope

The QA activities will cover the following areas:

- Functional Testing
- UI Testing
- Positive Testing
- Negative Testing
- Boundary Value Testing
- API Testing
- Database Testing
- Authentication & Authorization Testing
- Integration Testing
- Regression Testing
- Smoke Testing
- Security-related validation
- Compatibility Testing

The final testing scope will be defined after reviewing the detailed requirements and application implementation.

## 9. Initial Testing Considerations

The following areas require particular attention during the testing process:

- Company approval and registration workflows.
- Role-based permissions and company data isolation.
- Route and station creation and management.
- Trip scheduling and station timings.
- Seat availability and booking concurrency.
- Payment processing, cancellation, and refunds.
- Ticket generation and PIN verification.
- Live bus tracking.
- Ratings and feedback.
- Notifications and email delivery.
- Dashboard statistics and data accuracy.

## 10. Related QA Documents

The following documents will be prepared as part of the QA documentation:

1. Requirements Analysis
2. User Roles & Permissions Matrix
3. Business Rules
4. Test Plan
5. Test Scenarios
6. Test Cases
7. Requirements Traceability Matrix (RTM)
8. Test Execution Report
9. Bug Reports
10. API Testing Documentation
11. Test Summary Report

## 11. Document References

- Backend Repository README
- Frontend Repository README
- Ra7ala Business Requirements

