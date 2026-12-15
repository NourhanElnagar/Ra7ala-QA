# User Roles and Permissions Matrix

## 1. Document Information

| Field | Details |
|---|---|
| Project Name | Ra7ala |
| Document ID | QA-DOC-003 |
| Document Type | User Roles and Permissions Matrix |
| Version | 1.0 |
| Status | For Review |
| Prepared By | Nourhan Elnagar |
| Last Updated | December 2026 |

---

## 2. Introduction

### 2.1 Purpose

This document identifies the different user roles within the Ra7ala platform and defines their expected responsibilities and access permissions.

It provides a reference for understanding role-based access control and supports the design of authentication and authorization test scenarios.

### 2.2 Scope

This document covers the following user roles:

- Platform Owner
- Company SuperAdmin
- Company Admin
- Passenger
- Driver
- Guest

The permissions described below are based on the provided project requirements. Any permissions that require further confirmation are explicitly identified for review.

---

## 3. User Roles Overview

### 3.1 Platform Owner

The Platform Owner is responsible for managing and monitoring the overall Ra7ala platform.

Main responsibilities:

- Review company registration requests.
- Approve or reject company applications.
- View registered companies and their information.
- Monitor company ratings and feedback.
- Disable companies when required.
- Manage platform stations.
- Monitor platform-wide dashboards and analytics.
- View live locations of buses across all companies.
- Send platform-wide notifications.

### 3.2 Company SuperAdmin

The Company SuperAdmin represents the main administrative account of a bus company.

According to the requirements, this account is created by the system after the Platform Owner approves the company's registration request.

Main responsibilities:

- Access and manage company-related administrative functions.
- Oversee the company's routes, trips, and operational activities.
- Manage company administrators.
- Monitor company performance and dashboard metrics.
- Monitor company feedback and ratings.
- View live locations of the company's buses.
- Manage company-related notifications.


### 3.3 Company Admin

A Company Admin is an employee authorized to manage operational activities within a specific bus company.

Main responsibilities:

- Create and manage routes.
- Select existing stations or create route-specific stations.
- Create trips based on available routes.
- Define station schedules and timings.
- Manage ticket-based packages.
- Add new company administrators, where authorized.
- Monitor company dashboard information.
- Monitor trip and driver feedback.
- View live bus locations within the assigned company.
- Send notifications to the company's passengers and drivers.

**Note:** The scope of administrative permissions and the ability to create additional administrators require confirmation.

### 3.4 Passenger

A Passenger is a user who searches for and books bus trips through the platform.

Main responsibilities:

- Search for available trips.
- Select departure and arrival stations.
- Filter trips by bus company.
- Select available seats.
- Confirm reservations and complete payments.
- Access booked ticket information and its unique PIN.
- Track eligible trips through the map after the trip starts.
- Submit ratings and feedback after completing a trip.
- Receive booking, payment, trip, and reminder notifications.

### 3.5 Driver

A Driver is associated with a specific bus company and is responsible for carrying out assigned trips.

Main responsibilities:

- View assigned trips.
- View route stations and scheduled timings.
- Verify passengers' ticket PINs before boarding at the selected station.
- Receive notifications about new assignments.
- Receive route and schedule updates.
- Receive company-related system alerts and announcements.

### 3.6 Guest

A Guest is a visitor who accesses the platform without logging in.
Submit a company registration request through the company registration form.

---

## 4. User Roles and Permissions Matrix

The following matrix summarizes the expected access permissions for each role.

| Feature / Permission | Platform Owner | Company SuperAdmin | Company Admin | Passenger | Driver | Guest |
|---|---|---|---|---|---|---|
| View public platform content | Yes | Yes | Yes | Yes | Yes | Yes |
| Submit company registration | No | No | No | No | No | Yes |
| Approve / Reject company registration | Yes | No | No | No | No | No |
| View all companies | Yes | No | No | No | No | No |
| Manage company administrators | No | Yes| TBD | No | No | No |
| Manage company routes | No | Yes | Yes | No | No | No |
| Manage company trips | No | Yes | Yes | No | No | No |
| Manage stations | Yes | No | Route-specific creation* | No | No | No |
| Manage ticket packages | No | Yes | Yes | No | No | No |
| Search for trips | TBD | TBD | TBD | Yes | No | TBD |
| Filter trips by company | TBD | TBD | TBD | Yes | No | TBD |
| Book tickets | No | No | No | Yes | No | No |
| Complete ticket payment | No | No | No | Yes | No | No |
| View booked ticket and PIN | No | No | No | Yes | No | No |
| Verify passenger PIN | No | No | No | No | Yes | No |
| View assigned trips | No | No | No | No | Yes | No |
| View company dashboard | No | Yes | Yes | No | No | No |
| View platform dashboard | Yes | No | No | No | No | No |
| View all companies' live bus locations | Yes | No | No | No | No | No |
| View own company's live bus locations | Yes | Yes | Yes | No | No | No |
| Submit trip feedback | No | No | No | Yes | No | No |
| Monitor company feedback | Yes | Yes | Yes | No | No | No |
| Send platform-wide notifications | Yes | No | No | No | No | No |
| Send company-related notifications | No | Yes | Yes | No | No | No |
| Receive trip notifications | No | No | No | Yes | Yes | No |

**Legend:**

- **Yes:** Permission explicitly supported by the provided requirements.
- **No:** Permission is not assigned to this role based on the documented requirements.
- **TBD:** Permission requires confirmation before finalizing the access-control model.

---

## 5. Company Data Access Boundaries

Company-related access must respect the separation between different bus companies.

The following expected boundaries should be validated:

1. A Company Admin should manage operational data belonging to their assigned company.
2. A Company SuperAdmin should have administrative access limited to their own company.
3. Company dashboards should display metrics related to the relevant company.
4. Company-specific feedback should not be accessible to unrelated companies.
5. Company live bus locations should be restricted to authorized users within that company.
6. Drivers should only access their assigned trip information and related operational details.

The Platform Owner has platform-wide visibility according to the provided requirements.

---

## 6. Authentication and Authorization Considerations

The following areas should be considered during QA validation:

### 6.1 Authentication

- Verify that users can log in using valid credentials.
- Verify that invalid credentials are rejected.
- Verify that unauthenticated users cannot access protected resources.
- Verify that authentication tokens are handled correctly.
- Verify that expired or invalid tokens are rejected.

### 6.2 Authorization

- Verify that each role can access only its authorized features.
- Verify that unauthorized actions are rejected.
- Verify that users cannot access restricted pages by directly entering their URLs.
- Verify that API endpoints enforce authorization independently of frontend restrictions.
- Verify that company-level data access is properly isolated.

### 6.3 Role Management

- Verify that each user is assigned the correct role.
- Verify that company administrators are associated with the correct company.
- Verify that drivers are associated with the appropriate company.
- Verify that role changes, if supported, correctly update user permissions.

---

## 7. Open Points Requiring Confirmation

The following points should be clarified with the relevant stakeholders before finalizing the permissions matrix.

| ID | Open Point | Reason for Clarification |
|---|---|---|
| OQ-001 | What is the exact difference between Company SuperAdmin and Company Admin? | To define administrative responsibilities and permissions accurately. |
| OQ-002 | Can Company SuperAdmin perform all Company Admin actions? | To establish the administrative permission hierarchy. |
| OQ-003 | Can Company Admin create additional administrators, or is this restricted to Company SuperAdmin? | To define user management permissions. |
| OQ-004 | Can Guest users search for trips and view available routes without logging in? | Guest access is not explicitly defined. |
| OQ-005 | Can the Platform Owner manage or modify company operational data, or is access limited to monitoring and platform management? | To clarify platform-wide administrative boundaries. |
| OQ-006 | Can Company SuperAdmin and Company Admin access financial reports and revenue details? | To clarify dashboard and financial permissions. |
| OQ-007 | Which roles can create, update, or deactivate company-related users? | To define user lifecycle management. |
| OQ-008 | Can a Passenger access live tracking only for trips with a confirmed booking and an eligible boarding station? | To confirm tracking authorization rules. |
| OQ-009 | Which roles can view and manage ratings and feedback, and are any moderation permissions restricted to the Platform Owner? | To clarify feedback management access. |

---

## 8. QA Validation Scope

This document will be used as a reference for preparing and executing role-based access control tests.

The main testing areas include:

- Role-based access validation.
- Positive authorization testing.
- Negative authorization testing.
- Direct URL access testing.
- API authorization testing.
- Cross-company data isolation testing.
- Authentication and token validation.
- Role assignment and user association validation.

The permissions matrix should be updated whenever requirements are clarified or implementation behavior is verified.

---