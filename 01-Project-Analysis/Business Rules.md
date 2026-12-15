# Business Rules

| Field | Details |
|---|---|
| Project Name | Ra7ala |
| Document ID | QA-DOC-004 |
| Document Type | Business Rules |
| Version | 1.0 |
| Status | For Review |
| Prepared By | Nourhan Elnagar |
| Last Updated | December 2026 |

---

## 1. Introduction

### 1.1 Purpose

This document identifies and describes the business rules that govern the Ra7ala platform.

Business rules define the conditions, restrictions, and expected behaviors that the system must follow when users perform different operations.


### 1.2 Scope

This document covers business rules related to:

- Company registration and approval.
- User accounts and roles.
- Company and administrative management.
- Routes, stations, and trips.
- Ticket booking and seat selection.
- Payments and packages.
- Ticket PIN verification.
- Live trip tracking.
- Ratings, feedback, and notifications.

### 1.3 Rule Status

Each business rule has one of the following statuses:

- **Defined:** Clearly stated in the provided requirements.
- **Needs Confirmation:** Requires clarification from the project stakeholders.

---

## 2. Company Registration and Approval Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-001 | A company must submit a registration request through the company registration form before becoming an approved vendor on the platform. | Defined |
| BR-002 | Only the Platform Owner can approve or reject company registration requests. | Defined |
| BR-003 | A company becomes available on the platform after its registration request is approved. | Defined |
| BR-004 | After company approval, the system creates a default Company SuperAdmin account linked to that company. | Defined |
| BR-005 | The default Company SuperAdmin credentials are sent to the email address provided during company registration. | Defined |
| BR-006 | The behavior when a company registration request is rejected must be clarified. | Needs Confirmation |
| BR-007 | The system should prevent an unapproved company from operating as an approved vendor. | Defined |

---

## 3. User Account and Access Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-008 | Each Company Admin account must be associated with a specific company. | Defined |
| BR-009 | A company can have multiple Admin accounts. | Defined |
| BR-010 | Company Admins can create additional Admin accounts within their company. | Defined |
| BR-011 | A Driver must be associated with a specific company. | Defined |
| BR-012 | Company Admins should only manage data belonging to their own company. | Defined |
| BR-013 | Drivers should only access trips assigned to them within their company. | Defined |
| BR-014 | The exact differences between Company SuperAdmin and Company Admin permissions must be clarified. | Needs Confirmation |
| BR-015 | Guest users can submit company registration requests without logging in. | Defined |

---

## 4. Route and Station Management Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-016 | A route must have a departure city and an arrival city. | Defined |
| BR-017 | Routes must include departure and arrival stations. | Defined |
| BR-018 | Each station must have a name and location coordinates. | Defined |
| BR-019 | Company Admins can select available stations when creating a route. | Defined |
| BR-020 | If a required station does not exist in the departure or arrival city, the Admin can create a custom station for that route. | Defined |
| BR-021 | A custom station created for a route must remain specific to that route and must not automatically become available to other routes or companies. | Defined |
| BR-022 | A route may include intermediate stopping stations between its departure and arrival stations. | Defined |
| BR-023 | The rules for editing or deleting stations already associated with routes must be clarified. | Needs Confirmation |
| BR-024 | The rules for duplicate routes and duplicate stations must be clarified. | Needs Confirmation |

---

## 5. Trip and Schedule Management Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-025 | A Company Admin creates trips based on the company's available routes. | Defined |
| BR-026 | Each trip must have scheduled times for its stations along the route. | Defined |
| BR-027 | The system must maintain the correct order of stations within a trip. | Defined |
| BR-028 | Trip schedules should be associated with their corresponding route and company. | Defined |
| BR-029 | The behavior when a trip is delayed, rescheduled, or cancelled must be clarified. | Needs Confirmation |
| BR-030 | The rules for assigning drivers and buses to trips must be clarified. | Needs Confirmation |

---

## 6. Ticket Booking and Seat Selection Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-031 | Passengers can search for trips by selecting departure and arrival locations. | Defined |
| BR-032 | Passengers can filter available trips by vendor. | Defined |
| BR-033 | Passengers must select a seat before confirming a ticket reservation. | Defined |
| BR-034 | Each confirmed booked ticket must have a unique PIN. | Defined |
| BR-035 | A seat must not be assigned to more than one active booking for the same trip. | Defined |
| BR-036 | The system must handle concurrent booking attempts for the same seat. | Needs Confirmation |
| BR-037 | The rules for cancelling bookings and releasing reserved seats must be clarified. | Needs Confirmation |
| BR-038 | The rules for ticket modification or changing the selected seat must be clarified. | Needs Confirmation |

---

## 7. Payment and Package Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-039 | Passengers must complete the required payment process to confirm paid ticket reservations. | Defined |
| BR-040 | The platform supports payment through a payment gateway such as Stripe. | Defined |
| BR-041 | A payment must be associated with its corresponding booking or ticket. | Defined |
| BR-042 | The system must handle unsuccessful payment attempts without incorrectly confirming unpaid bookings. | Defined |
| BR-043 | Company Admins can create and manage ticket-based packages. | Defined |
| BR-044 | Package holders can book tickets without time restrictions, according to the provided requirements. | Defined |
| BR-045 | Payment is made for each ticket booked under the ticket-based package. | Defined |
| BR-046 | Package expiration, cancellation, refund, and usage restrictions must be clarified. | Needs Confirmation |

---

## 8. Ticket PIN Verification Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-047 | Each booked ticket must have a unique PIN. | Defined |
| BR-048 | The Driver must verify the passenger's ticket PIN before allowing boarding. | Defined |
| BR-049 | PIN verification must be associated with the passenger's selected boarding station. | Defined |
| BR-050 | The system must prevent unauthorized or invalid PIN verification. | Defined |
| BR-051 | The rules for expired, already-used, or incorrect PINs must be clarified. | Needs Confirmation |
| BR-052 | The system should prevent the same ticket from being used for multiple boarding operations. | Defined |

---

## 9. Live Trip Tracking Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-053 | Passengers can track their trip on a map after the trip has started. | Defined |
| BR-054 | Live tracking is available to passengers boarding from a station along the trip route. | Defined |
| BR-055 | Company Admins can view live bus locations belonging to their own company. | Defined |
| BR-056 | The Platform Owner can view live locations of buses across all companies. | Defined |
| BR-057 | The system must prevent passengers from accessing tracking information for trips they are not authorized to track. | Defined |
| BR-058 | Location update frequency and tracking accuracy requirements must be clarified. | Needs Confirmation |

---

## 10. Feedback and Rating Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-059 | Passengers can submit ratings and feedback after completing a trip. | Defined |
| BR-060 | Feedback can include ratings and comments about trips and drivers. | Defined |
| BR-061 | Company Admins can monitor feedback related to their company's trips and drivers. | Defined |
| BR-062 | The Platform Owner can view company ratings and feedback. | Defined |
| BR-063 | The conditions for submitting feedback and preventing duplicate submissions must be clarified. | Needs Confirmation |
| BR-064 | The rules for removing or disabling a company based on feedback or ratings must be clarified. | Needs Confirmation |

---

## 11. Notification Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-065 | The Platform Owner can send platform-wide notifications to Admins and passengers. | Defined |
| BR-066 | Company Admins can send notifications to passengers and drivers belonging to their company. | Defined |
| BR-067 | Passengers should receive notifications related to booking, payment, and upcoming trips. | Defined |
| BR-068 | Passengers should receive notifications when relevant trip details or schedules change. | Defined |
| BR-069 | Drivers should receive notifications about new assignments and route or schedule updates. | Defined |
| BR-070 | Drivers should receive system alerts and announcements from Admins. | Defined |
| BR-071 | Passengers should receive feedback reminders after completing trips. | Defined |
| BR-072 | Notification delivery channels, retry behavior, and user notification preferences must be clarified. | Needs Confirmation |

---

## 12. Platform Administration Rules

| Rule ID | Business Rule | Status |
|---|---|---|
| BR-073 | The Platform Owner has access to vendor information across the platform. | Defined |
| BR-074 | The Platform Owner can view company details, including associated Admin information. | Defined |
| BR-075 | The Platform Owner can view total revenue across vendors. | Defined |
| BR-076 | The Platform Owner can view the total number of active Admin accounts. | Defined |
| BR-077 | The Platform Owner can view the most booked routes and stations across vendors. | Defined |
| BR-078 | The Platform Owner can create, edit, and view platform stations. | Defined |
| BR-079 | The Platform Owner can remove or disable a company using a soft-delete approach. | Defined |
| BR-080 | The behavior of associated users, bookings, and historical data after a company is disabled must be clarified. | Needs Confirmation |
| BR-081 | The rules for reactivating a disabled company must be clarified. | Needs Confirmation |

---

## 13. Open Business Rules Requiring Confirmation

The following areas require clarification before finalizing the expected behavior and designing detailed test cases:

1. Can Guest users search for trips and view companies and stations without logging in?
2. What are the exact permission differences between Company SuperAdmin and Company Admin?
3. What happens after a company registration request is rejected?
4. Can an unapproved company access its administrative dashboard?
5. What happens when a trip is cancelled or rescheduled?
6. How are concurrent seat booking attempts handled?
7. What are the cancellation and refund rules?
8. What are the expiration and usage rules for ticket-based packages?
9. How does the system handle invalid, expired, or previously used ticket PINs?
10. What happens when a company is disabled?
11. Can a disabled company be reactivated?
12. What are the notification delivery and retry rules?

---

## 14. QA Usage of Business Rules

The QA team will use these business rules as a foundation for:

- Identifying positive and negative test scenarios.
- Designing functional test cases.
- Validating business logic and workflow restrictions.
- Testing role-based access and data isolation.
- Identifying edge cases and invalid operations.
- Preparing the Requirements Traceability Matrix (RTM).
- Supporting defect reporting with clear expected behavior.

---
