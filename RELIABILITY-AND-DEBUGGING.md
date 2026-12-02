# Reliability and debugging: request deadlines across COPLIT

## The problem

A request may cross an API endpoint, application service, database operation and persistence step before producing a response. If each layer manages its own timeout without respecting the caller's remaining budget, the overall request can run longer than intended. The visible symptom may be a timeout, but the underlying cause can be at another boundary.

For COPLIT's conversational and audit workflows, a reliable result also needs a clear error outcome and consistent treatment of state when work cannot complete.

## The investigation approach

The engineering review considered the request as an end-to-end sequence rather than debugging only the endpoint that displayed an error:

1. Identify the incoming API boundary and the deadline available to the request.
2. Trace how the time budget is forwarded into downstream intelligence and service calls.
3. Check database connection and transaction timeout behavior.
4. Examine persistence forwarding so state operations do not silently ignore the request deadline.
5. Check how the API maps an exceeded deadline into an understandable HTTP result.
6. Separately consider streaming lifecycle completion, errors and disconnect cleanup.



## Reliability improvements

I coordinated improvements across six reliability responsibilities:

| Area | Purpose |
| --- | --- |
| Streaming lifecycle | Improve completion/error/disconnect lifecycle handling |
| Deadline propagation | Forward request time budgets across service boundaries |
| Database connection timeout | Bound time spent acquiring a database connection |
| Transaction timeout | Bound relevant database operations |
| Persistence forwarding | Carry deadline constraints into persistence-related work |
| API HTTP 504 mapping | Represent deadline-exceeded failures at the API boundary |

These changes address different parts of the same reliability concern. A correctly mapped HTTP response is not enough if downstream work ignores the deadline, and a bounded database operation is not enough if another service can exceed the remaining budget.

## Validation approach

I evaluated the changes using syntax inspection, simulated behavior and source-contract checks. Integrated runtime behavior requires separate testing.

## A practical debugging model

When a request fails, I use these questions to structure investigation:

**Where was the failure observed?** UI, API, service, database, or response stream?

**What should that boundary have guaranteed?** For example, a valid response, a respected deadline, an explicit error status or preserved state.

**What evidence is available?** Request status, sanitized logs, test output and service contracts.

**What was actually checked?** A mocked check, syntax validation and a live integrated request prove different things.

**What remains unknown?** A clear limitation is more useful than assuming that an offline pass establishes runtime correctness.

## Engineering lesson

Reliability is a cross-layer contract. Debugging becomes more effective when a visible symptom is traced through the system's actual responsibilities and the evidence for each conclusion is stated precisely.

Related documents: [System walkthrough](SYSTEM-WALKTHROUGH.md), [Engineering case studies](ENGINEERING-CASE-STUDIES.md), [Validation and limitations](VALIDATION-AND-LIMITATIONS.md).

**Security boundary:** This document intentionally excludes private source code, secrets, customer data, internal machine paths and operational configuration.
