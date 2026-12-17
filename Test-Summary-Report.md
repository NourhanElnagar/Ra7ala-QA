# Ra7ala -- Test Summary Report

## 1. Report Information

  Field              Details
  ------------------ ----------------------------
  Project            Ra7ala
  Document           Test Summary Report
  Testing Type       Functional and API Testing
  Prepared By        Nourhan Elnagar
  Execution Period   Not specified
  Total Test Cases   60

## 2. Executive Summary

A total of **60 test cases** were included in the execution report. Of
these, **29 test cases were executed with a definitive result** (Passed
or Failed), while **18 were Blocked** and **13 were Not Executed**.

The execution results indicate a pass rate of **68.97%** among test
cases with a Passed or Failed result. Several defects were identified,
including registration failures, email delivery issues,
authorization/data exposure issues, and trip/payment-related problems.

Some application features or required test data were unavailable during
execution. These cases were recorded as Blocked rather than Failed.

## 3. Test Execution Results

  Status            Count   Percentage of Total
  -------------- -------- ---------------------
  Passed               20                33.33%
  Failed                9                15.00%
  Blocked              18                30.00%
  Not Executed         13                21.67%
  **Total**        **60**              **100%**

**Pass Rate (Passed / (Passed + Failed)): 68.97%**

The pass rate is calculated using only test cases with a definitive
execution outcome. Blocked and Not Executed cases are excluded from this
calculation.

## 4. Defect Summary

The execution records reference the following defect IDs:

  -----------------------------------------------------------------------
  Defect ID               Related Test Case(s)    Summary
  ----------------------- ----------------------- -----------------------
  BUG-001                 TC-001, TC-004          Company registration
                                                  requests failed with
                                                  HTTP 500.

  BUG-002                 TC-047                  Password reset email
                                                  was not received.

  BUG-003                 TC-008                  SuperAdmin credentials
                                                  email was not received,
                                                  preventing login
                                                  verification.

  BUG-004                 TC-010                  Soft-deleted company
                                                  was not displayed with
                                                  its Deleted status in
                                                  the owner list.

  BUG-005                 TC-011, TC-049          SMTP authentication
                                                  failure prevented
                                                  system emails from
                                                  being sent.

  BUG-006                 TC-048                  Profile endpoints
                                                  exposed user profile
                                                  data without an
                                                  authentication token.

  BUG-007                 TC-043                  Company API response
                                                  exposed information
                                                  belonging to another
                                                  company.

  BUG-008                 TC-017                  System allowed creation
                                                  of a trip with a
                                                  departure date/time in
                                                  the past.
  -----------------------------------------------------------------------

**Additional observation:** TC-027 failed because the payment
configuration could not be loaded. A separate Defect ID had not been
assigned in the execution data at the time this report was prepared.
TC-028 was blocked by the same payment-page availability issue.

## 5. Blocked and Not Executed Tests

### 5.1 Blocked Tests

Eighteen test cases were marked as Blocked because the required feature,
data, account, or precondition was unavailable.

Examples include: - Package Management, Live Bus Tracking, Ticket PIN,
and Passenger Notifications were not available for verification. -
Feedback and rating scenarios could not be fully verified because
suitable completed trips or feedback records were unavailable. -
Individual seat selection and seat-identifier validation could not be
tested because the available booking interface/API did not expose an
individual Seat ID. - Payment scenarios could not proceed because the
payment configuration page failed to load. - Some account and
email-dependent scenarios could not be completed because the required
account or email was unavailable.

### 5.2 Not Executed Tests

Thirteen test cases were marked as Not Executed. These cases were not
run during the recorded execution cycle and therefore have no execution
outcome.

## 6. Key Findings and Risks

1.  **Registration reliability:** Company registration scenarios
    encountered HTTP 500 errors.
2.  **Email delivery:** SMTP authentication problems affected credential
    delivery and other system notifications.
3.  **Authorization and data isolation:** Testing identified
    unauthenticated access to profile data and exposure of another
    company's information. These findings should be treated as
    high-priority security concerns.
4.  **Trip validation:** The system accepted a trip with a departure
    date/time in the past.
5.  **Payment readiness:** Payment configuration could not be loaded,
    preventing execution of related payment scenarios.
6.  **Feature coverage limitations:** Several planned features or
    required test conditions were unavailable, reducing the amount of
    functionality that could be verified.

## 7. Recommendations

-   Prioritize investigation of the authorization and cross-company data
    exposure findings.
-   Investigate the company registration HTTP 500 errors.
-   Resolve SMTP configuration/authentication issues and retest all
    affected email workflows.
-   Investigate the past departure date/time validation issue.
-   Resolve the payment configuration issue, then execute the blocked
    payment test cases.
-   Confirm the implementation and availability of features that were
    blocked during this cycle.
-   Execute the 13 Not Executed test cases in a subsequent test cycle.
-   Re-run failed and blocked test cases after fixes or required
    preconditions become available.

## 8. Test Completion Assessment

Testing has produced useful results across the executed scenarios, and
multiple defects and coverage limitations have been documented. However,
the overall test cycle cannot be considered fully complete because 18
test cases remain Blocked and 13 test cases were Not Executed.

A retest cycle is recommended after the identified defects are addressed
and the unavailable features, data, and configurations are ready.

------------------------------------------------------------------------

**Report Note:** This report reflects the execution statuses and
observations recorded in the Test Execution Report. Execution dates were
not provided. TC-027 has no assigned Defect ID in the source execution
data.
