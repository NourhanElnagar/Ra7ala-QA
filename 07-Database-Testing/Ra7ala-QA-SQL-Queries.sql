
/*
===============================================================================
                         Ra7ala - Database Testing
===============================================================================

Project       : Ra7ala
Document      : SQL Test Queries
Testing Area  : Database Validation
Database      : SQL Server
Prepared By   : QA Team

Description:
SQL queries used to validate database records and relationships
during the execution of Ra7ala test cases.

===============================================================================
*/


/*=============================================================================
  TC-008 | VERIFY DEFAULT ADMIN PROVISIONING
=============================================================================*/

-- Objective:
-- Verify that a Company SuperAdmin account is created after company approval.

SELECT
    Id,
    FullName,
    UserName,
    Email,
    EmailConfirmed
FROM AspNetUsers
WHERE Email = 'nourhaonelnagar3@gmail.com';

-- Expected Result:
-- A user record should exist for the newly created Company SuperAdmin.


/*=============================================================================
  TC-010 | VERIFY COMPANY SOFT DELETE
=============================================================================*/

-- Objective:
-- Verify that the company is soft-deleted rather than permanently removed.

SELECT
    *
FROM Companies
WHERE Name = 'QA';

-- Expected Result:
-- The company record should remain in the database with Deleted status.


/*=============================================================================
  TC-050 | VERIFY ROLE ASSIGNMENT
=============================================================================*/

-- Objective:
-- Verify whether the created account has an assigned application role.

SELECT
    u.Id,
    u.UserName,
    u.Email,
    r.Name AS RoleName
FROM AspNetUsers AS u
LEFT JOIN AspNetUserRoles AS ur
    ON u.Id = ur.UserId
LEFT JOIN AspNetRoles AS r
    ON ur.RoleId = r.Id
WHERE u.UserName = 'QA_N';

-- Expected Result:
-- The created user should have the appropriate assigned role.

-- Actual Result:
-- No matching user record was found in AspNetUsers.
-- Role assignment could not be verified.


/*=============================================================================
  TC-041 | VERIFY COMPANY RATINGS
=============================================================================*/

-- Objective:
-- Inspect stored rating information for companies.

SELECT
    Id,
    Name,
    AverageRating,
    TotalRatings
FROM Companies;

-- Expected Result:
-- AverageRating and TotalRatings should reflect the company's
-- feedback and rating information.


/*=============================================================================
  TC-029 | VERIFY BOOKING AND PAYMENT DATA
=============================================================================*/

-- Objective:
-- Inspect booking records, related tickets, and payment information.


-- 1. Retrieve Booking Details

SELECT TOP (10)
    *
FROM Bookings
WHERE Id = 2;


-- 2. Retrieve Related Tickets

SELECT TOP (10)
    *
FROM Tickets
WHERE BookingId = 2;


-- 3. Inspect Bookings Table Structure

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Bookings'
ORDER BY ORDINAL_POSITION;


-- 4. Verify Payment Information

SELECT
    Id,
    TotalPrice,
    Status,
    IsPaid,
    PaymentIntentId
FROM Bookings
WHERE Id = 2;

-- Expected Result:
-- Booking and ticket records should be consistent.
-- Payment fields should reflect the actual payment state.

-- Actual Result:
-- IsPaid = 0 (False)
-- PaymentIntentId = NULL
-- Stripe Test Mode was not confirmed, so duplicate payment
-- behavior could not be verified.


/*=============================================================================
                         END OF SQL TEST QUERIES
=============================================================================*/
