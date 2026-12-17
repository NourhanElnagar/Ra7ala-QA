# Test Data

## 1. Document Information

| Field | Details |
|---|---|
| Project Name | Ra7ala |
| Document ID | QA-DOC-007 |
| Document Type | Test Data |
| Version | 1.0 |
| Status | Draft |
| Prepared By | Nourhan Elnagar |
| Last Updated | December 2026 |

## 2. Purpose

This document defines the test data required for executing Ra7ala test cases.

It includes test accounts for the different user roles to support authentication, authorization, and role-based access control testing.

## 3. Test User Accounts

| Test Data ID | Username | User Role | Usage |
|---|---|---|---|
| TD-USER-001 | systemOwner | Owner | Platform Owner testing |Owner123!
| TD-USER-002 | sara_passenger | Passenger | Passenger testing |Passenger123!
| TD-USER-003 | ahmed_driver | Driver | Driver testing |Driver123!
| TD-USER-004 | mohamed_admin | Admin | Company Admin testing |Admin123!
| TD-USER-005 | karim_superadmin | SuperAdmin | SuperAdmin testing |SuperAdmin123!

{
  "emailOrUsername": "systemOwner",
  "password": "Owner123!",
  "rememberMe": true
}
{
  "emailOrUsername": "karim_superadmin",
  "password": "SuperAdmin123!",
  "rememberMe": true
}