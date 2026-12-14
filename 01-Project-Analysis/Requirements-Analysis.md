# Requirements Analysis

## 1. Document Information

| Field | Details |
|---|---|
| Project Name | Ra7ala |
| Document ID | QA-DOC-002 |
| Document Type | Requirements Analysis |
| Version | 1.0 |
| Status | Draft |
| Prepared By | Nourhan Elnagar |
| Last Updated | December 2026 |

---

## 2. Introduction

### 2.1 Purpose

The purpose of this document is to analyze and organize the functional and non-functional requirements of the Ra7ala platform.

It provides a clear understanding of the system's expected behavior, business rules, user roles, and acceptance criteria.

This document will serve as a foundation for creating test scenarios, test cases, and other QA documentation.

### 2.2 Project Overview

Ra7ala is a bus transportation and ticket booking platform that connects bus companies with passengers and provides tools for managing routes, stations, trips, bookings, payments, and transportation operations.

The platform includes different user roles with specific permissions and responsibilities.

### 2.3 Requirements Sources

The requirements in this document are based on:

- Provided project requirements.
- Backend and frontend repositories.
- Further clarification from the project stakeholders, when needed.

**Note:** Requirements obtained from the provided project description are not necessarily implemented. They must be validated against the actual application implementation.

---

## 3. User Roles

The system is expected to support the following roles:

| Role | Description |
|---|---|
| Platform Owner | Manages and monitors the platform and registered bus companies. |
| Company SuperAdmin | Represents the company owner and manages company-level operations. |
| Company Admin | Manages the company's routes, trips, users, and other assigned operations. |
| Passenger | Searches for trips, books tickets, makes payments, and provides feedback. |
| Driver | Views assigned trips and verifies passenger tickets before boarding. |

**Note:** The distinction between Company SuperAdmin and Company Admin must be confirmed because the provided requirements use different role names and descriptions.

---

## 4. Functional Requirements

Functional requirements describe what the system should do.

### 4.1 Platform Owner Requirements

#### REQ-OWN-001: Company Registration Approval

**Description:**

The Platform Owner should be able to review company registration requests submitted through the website and approve or reject them.

**Acceptance Criteria:**

- The Platform Owner can view submitted company registration requests.
- The Platform Owner can approve a pending company request.
- The Platform Owner can reject a pending company request.
- An approved company becomes available on the platform.
- A rejected company must not become available as an approved company.

**Priority:** High

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-OWN-002: Default Company Admin Creation

**Description:**

After approving a company, the system should create a default administrator account for that company and send the login credentials to the submitted email address.

**Acceptance Criteria:**

- A default admin account is created after company approval.
- The account is associated with the approved company.
- The credentials are sent to the submitted email address.
- The account can be used to access the company administration area.

**Priority:** High

**Source:** Provided Requirements

**Status:**  Implemented

#### REQ-OWN-003: View Company Information

**Description:**

The Platform Owner should have read-only access to registered company information and its associated administrators.

**Acceptance Criteria:**

- The Platform Owner can view company details.
- The Platform Owner can view associated administrator information.
- The displayed information includes names and contact details.
- The Platform Owner cannot directly modify company information through this read-only view.

**Priority:** Medium

**Source:** Provided Requirements

**Status:**  Implemented

#### REQ-OWN-004: Company Feedback and Ratings

**Description:**

The Platform Owner should be able to view company ratings and feedback submitted by passengers.

**Acceptance Criteria:**

- The Platform Owner can view company ratings.
- The Platform Owner can view submitted feedback.
- The displayed feedback belongs to the relevant company.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-OWN-005: Disable Company

**Description:**

The Platform Owner should be able to disable a company using a soft-delete approach.

**Acceptance Criteria:**

- The Platform Owner can disable a company.
- A disabled company is not treated as an active company.
- The company's existing data is retained rather than permanently deleted.

**Priority:** High

**Source:** Provided Requirements

**Status:** Pending Validation

#### REQ-OWN-006: Platform Dashboard

**Description:**

The Platform Owner should have access to a dashboard displaying platform-wide statistics.

**Expected Dashboard Information:**

- Total revenue across all vendors.
- Total active administrators.
- Most booked routes across vendors.
- Most booked stations across vendors.

**Acceptance Criteria:**

- The dashboard displays the required platform-wide statistics.
- The statistics reflect data from the relevant companies.
- Disabled company administrators are excluded from active administrator counts, according to the provided requirements.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-OWN-007: Live Bus Map Radar

**Description:**

The Platform Owner should be able to view the live locations of buses belonging to all companies on a map.

**Acceptance Criteria:**

- The map displays bus locations across vendors.
- Each displayed bus can be associated with its relevant company.
- Location information is updated while tracking is active.

**Priority:** High

**Source:** Provided Requirements

**Status:** Pending Validation

#### REQ-OWN-008: Station Management

**Description:**

The Platform Owner should be able to create, view, and edit stations.

**Acceptance Criteria:**

- The Platform Owner can view existing stations.
- The Platform Owner can create a station.
- The Platform Owner can edit station information.
- Each station has a name and location coordinates.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-OWN-009: Platform-wide Notifications

**Description:**

The Platform Owner should be able to send notifications to all administrators and users across the platform.

**Acceptance Criteria:**

- The Platform Owner can create and send a platform-wide notification.
- The notification is intended for all specified administrators and users.
- The notification content is delivered to its intended recipients.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Pending Validation

---

### 4.2 Company SuperAdmin and Admin Requirements

#### REQ-ADM-001: Company Registration

**Description:**

A company should be able to submit its registration information through a form on the website for Platform Owner approval.

**Acceptance Criteria:**

- The company can access the registration form.
- The company can enter the required registration information.
- The company can submit the registration request.
- The submitted request becomes available for Platform Owner review.

**Priority:** High

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-ADM-002: Manage Company Administrators

**Description:**

Company administrators should be manageable within their respective company.

**Acceptance Criteria:**

- An authorized company administrator can add another administrator.
- The new administrator receives a username and password.
- The new administrator is associated with the correct company.
- Administrators from one company must not gain access to another company's administration data.

**Priority:** High

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-ADM-003: Create Routes

**Description:**

Company administrators should be able to create one or more routes by selecting departure and arrival cities and their available stations.

**Acceptance Criteria:**

- The administrator can select a departure city.
- The administrator can select an arrival city.
- Available stations for the selected cities are displayed.
- The administrator can select route stations and stopping points.
- A route can be created using the selected information.

**Priority:** High

**Source:** Provided Requirements

**Status:** Implemented
#### REQ-ADM-004: Create Route-specific Stations

**Description:**

If a required station does not exist in the departure or arrival city, the administrator should be able to create a custom station for the route.

**Acceptance Criteria:**

- The administrator can enter a custom station name.
- The administrator can provide its location coordinates.
- The custom station is associated with the relevant route.
- The custom station does not automatically become available in other routes or companies.

**Priority:** High

**Source:** Provided Requirements

**Status:** Pending Validation

#### REQ-ADM-005: Create Trips

**Description:**

Company administrators should be able to create trips based on existing routes and define the schedule for their stations.

**Acceptance Criteria:**

- The administrator can select an existing route.
- The administrator can define departure and arrival schedules.
- The administrator can specify the time for each station along the route.
- The created trip is associated with the correct company and route.

**Priority:** High

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-ADM-006: Manage Ticket-based Packages

**Description:**

Company administrators should be able to create and manage packages that allow passengers to book tickets without time restrictions, with payment applied to each ticket.

**Acceptance Criteria:**

- The administrator can create a package.
- The administrator can manage existing packages.
- Passengers can use an eligible package to book tickets without the specified time restrictions.
- Payment is applied per ticket according to the package rules.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Pending Validation

#### REQ-ADM-007: Company Dashboard

**Description:**

Company administrators should have access to a dashboard displaying statistics related to their own company.

**Expected Dashboard Information:**

- Company revenue.
- Active users.
- Most booked routes.
- Most booked stations.

**Acceptance Criteria:**

- The dashboard displays statistics for the administrator's company.
- Data from other companies is not included.
- The displayed statistics reflect the relevant company data.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-ADM-008: Monitor Feedback

**Description:**

Company administrators should be able to monitor ratings and comments related to their company's trips and drivers.

**Acceptance Criteria:**

- The administrator can view trip ratings.
- The administrator can view driver ratings.
- The administrator can view submitted comments.
- The displayed feedback belongs to the administrator's company.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-ADM-009: Company Live Bus Map

**Description:**

Company administrators should be able to view live bus locations belonging to their own company.

**Acceptance Criteria:**

- The map displays buses associated with the administrator's company.
- Buses belonging to other companies are not displayed.
- Location information is updated while tracking is active.

**Priority:** High

**Source:** Provided Requirements

**Status:** Confirmed

#### REQ-ADM-010: Company Notifications

**Description:**

Company administrators should be able to send notifications to their company's passengers and drivers.

**Expected Notification Events:**

- New trips and routes.
- Schedule changes.
- Delays and cancellations.
- Station updates.
- Offers.
- Feedback requests after trips.

**Acceptance Criteria:**

- Notifications can be sent to the intended passengers and drivers.
- Notifications are related to the correct company.
- The notification content reflects the relevant event.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Confirmed

---

### 4.3 Passenger Requirements

#### REQ-PAS-001: Search for Trips

**Description:**

Passengers should be able to search for available bus trips by selecting departure and arrival locations.

**Acceptance Criteria:**

- The passenger can select a departure location.
- The passenger can select an arrival location.
- The system displays matching available trips.
- The passenger can filter search results by bus company.

**Priority:** High

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-PAS-002: Select Seats and Book Tickets

**Description:**

Passengers should be able to select available seats and confirm a ticket reservation.

**Acceptance Criteria:**

- The passenger can view available seats.
- The passenger can select an available seat.
- The passenger can confirm the reservation.
- A seat that is no longer available cannot be booked again.

**Priority:** High

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-PAS-003: Make Payments

**Description:**

Passengers should be able to pay for their ticket reservations through a payment gateway.

**Acceptance Criteria:**

- The passenger can initiate payment for a reservation.
- The payment is processed through the configured payment gateway.
- The system reflects the payment result.
- A payment confirmation is provided when payment succeeds.

**Priority:** High

**Source:** Provided Requirements

**Status:** Confirmed

#### REQ-PAS-004: Ticket PIN Generation

**Description:**

Each booked ticket should have a unique PIN used for passenger verification before boarding.

**Acceptance Criteria:**

- A unique PIN is generated for each booked ticket.
- The PIN is associated with the correct ticket.
- The driver can verify the PIN before passenger boarding.

**Priority:** High

**Source:** Provided Requirements

**Status:** Confirmed

#### REQ-PAS-005: Submit Ratings and Feedback

**Description:**

Passengers should be able to submit ratings and feedback after completing a trip.

**Expected Feedback Areas:**

- Trip rating.
- Driver rating.
- Station feedback.
- Trip comments.
- Company feedback.

**Acceptance Criteria:**

- The passenger can submit feedback for the relevant trip.
- The passenger can rate the driver.
- The passenger can submit feedback related to stations, trips, or companies.
- Feedback is associated with the relevant entity.

**Priority:** Medium

**Source:** Provided Requirements

**Status:**  Implemented

#### REQ-PAS-006: Live Trip Tracking

**Description:**

Passengers should be able to track their trip on a map after the trip starts, provided that their boarding station is along the route.

**Acceptance Criteria:**

- Live tracking becomes available after the trip starts.
- The passenger can view the bus location on a map.
- Tracking is available only when the passenger's boarding station is along the trip route.

**Priority:** High

**Source:** Provided Requirements

**Status:** Confirmed

#### REQ-PAS-007: Passenger Notifications

**Description:**

Passengers should receive notifications related to their bookings and trips.

**Expected Notification Events:**

- Trip status changes.
- Payment confirmations.
- Upcoming trips and reminders.
- Station and company details.
- Feedback reminders after completed trips.

**Acceptance Criteria:**

- The passenger receives relevant notifications.
- Payment confirmations are sent after successful payment.
- Upcoming trip reminders include the relevant trip information.
- Feedback reminders are sent after trip completion.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Not Implemented

---

### 4.4 Driver Requirements

#### REQ-DRV-001: View Assigned Trips

**Description:**

Drivers should be able to view their assigned trips and related schedules.

**Acceptance Criteria:**

- The driver can view assigned trips.
- Each trip displays its route stations.
- Each trip displays its station timings.
- The displayed trips belong to the driver's associated company.

**Priority:** High

**Source:** Provided Requirements

**Status:** Implemented

#### REQ-DRV-002: Verify Passenger Ticket PIN

**Description:**

Drivers should be able to verify the unique PIN associated with a passenger's ticket before boarding.

**Acceptance Criteria:**

- The driver can enter or scan the passenger's PIN, depending on the implemented verification method.
- The system checks whether the PIN is valid.
- An invalid PIN must not be accepted for boarding.
- The verification is performed for the passenger's selected boarding station.

**Priority:** High

**Source:** Provided Requirements

**Status:** Confirmed

#### REQ-DRV-003: Driver Notifications

**Description:**

Drivers should receive notifications related to their assigned trips and company announcements.

**Expected Notification Events:**

- New trip assignments.
- Route changes.
- Schedule updates.
- System alerts and announcements from company administrators.

**Acceptance Criteria:**

- The driver receives notifications related to assigned trips.
- Route and schedule changes are communicated to the relevant driver.
- Company announcements are delivered to their intended recipients.

**Priority:** Medium

**Source:** Provided Requirements

**Status:** Not Implemented

---
## 5. Non-Functional Requirements

Non-functional requirements describe how the system should perform and the quality attributes it should maintain.

| ID | Category | Requirement / Validation Area |
|---|---|---|
| NFR-001 | Security | User authentication and authorization should protect system resources. |
| NFR-002 | Data Isolation | Each company should access only its authorized company data. |
| NFR-003 | Performance | Search, booking, and dashboard operations should respond within acceptable time limits. |
| NFR-004 | Reliability | Booking and payment operations should handle failures without creating inconsistent records. |
| NFR-005 | Data Integrity | Ticket, seat, payment, route, and trip data should remain consistent. |
| NFR-006 | Usability | The interface should be understandable and usable for the supported user roles. |
| NFR-007 | Compatibility | The application should work correctly on its supported browsers and devices. |
| NFR-008 | Availability | Critical platform services should be available according to agreed service expectations. |

---

## 6. Business Rules

The following business rules are derived from the provided requirements.

| ID | Business Rule |
|---|---|
| BR-001 | A company must be approved by the Platform Owner before becoming available on the platform. |
| BR-002 | A default company administrator account is created after company approval. |
| BR-003 | Each company has its own administrators. |
| BR-004 | Company administrators must be restricted to their own company's data. |
| BR-005 | A route consists of selected departure and arrival cities and their associated stations. |
| BR-006 | Trips are created based on existing routes. |
| BR-007 | Each trip has a schedule for its route stations. |
| BR-008 | A passenger can book only an available seat. |
| BR-009 | Each booked ticket has a unique PIN. |
| BR-010 | The driver must verify the ticket PIN before boarding. |
| BR-011 | Passenger live tracking is available only after the trip starts and when the boarding station is along the route. |
| BR-012 | A disabled company is soft-deleted, and its existing data is retained. |
| BR-013 | Company administrators can view and manage data belonging to their own company, according to their permissions. |

---

## 7. Open Questions and Clarifications

The following points require clarification before finalizing the requirements and test design.

| ID | Question / Ambiguity | Why It Matters |
|---|---|---|
| OQ-001 | What is the exact difference between Company SuperAdmin and Company Admin? | Determines roles, permissions, and access control test cases. |
| OQ-002 | Does every company have one SuperAdmin and multiple Admins? | Determines account creation and user management rules. |
| OQ-003 | What happens after a company registration request is rejected? Can it be submitted again? | Determines the registration workflow and negative scenarios. |
| OQ-004 | How are default admin credentials securely generated and delivered? | Affects account security and email testing. |
| OQ-005 | Can a disabled company be reactivated? | Determines company lifecycle behavior. |
| OQ-006 | What are the exact rules for creating and managing ticket-based packages? | Needed to validate package eligibility, booking, and payment. |
| OQ-007 | Can a passenger cancel a booking? If yes, what are the cancellation and refund rules? | Needed for booking and payment test coverage. |
| OQ-008 | How is a seat reserved while payment is in progress? | Important for preventing duplicate bookings. |
| OQ-009 | What happens if payment fails or times out? | Determines payment and booking consistency rules. |
| OQ-010 | Can a passenger submit feedback more than once for the same trip? | Determines feedback validation rules. |
| OQ-011 | How frequently is bus location updated, and what happens if tracking is unavailable? | Determines live tracking expectations. |
| OQ-012 | Can a driver verify a ticket only at the passenger's selected boarding station? | Determines PIN validation rules. |
| OQ-013 | What are the exact rules for trip delays, cancellations, and schedule changes? | Determines trip lifecycle and notification test cases. |
| OQ-014 | Which browsers and devices are officially supported? | Required for compatibility testing. |
| OQ-015 | What are the expected performance and availability targets? | Required for measurable non-functional testing. |

---

## 8. Requirements Status

All requirements in this document are currently considered initial requirements based on the provided project description.

| Status | Meaning |
|---|---|
| Pending Validation | The requirement has not yet been verified against the implementation. |
| Confirmed | The requirement has been reviewed and confirmed. |
| Implemented | The expected functionality has been verified in the application. |
| Not Implemented | The requirement is not currently available in the application. |
| Needs Clarification | Additional information is required from stakeholders. |


---


