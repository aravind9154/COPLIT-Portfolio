# Software Engineering — Reliability and Testing

Executable code, boundary reasoning, tests and technical explanation.

A focused case study from my personal COPLIT project.

## Problem, contribution and outcome

**Problem:** An API deadline is ineffective if downstream database or persistence work ignores the remaining budget.

**My contribution:** Trace the time budget through service calls, connection waiting, transactions and persistence; map an exceeded deadline at the API boundary.

**Recorded result:** Six reliability changes passed recorded syntax, simulated behavior and source-contract checks. Separately, this package tests the existing public TypeScript VM without changing its source.

## Capabilities demonstrated

| Capability | Application | Evidence |
|---|---|---|
| Reliability | Propagate request deadlines across services | Engineering case |
| Testing | Evaluate syntax, simulated behavior and source contracts | Validation documentation |
| Executable code | Inspect TypeScript interpreter and fixture runner | Separate VM project |

## Reliability boundary

```mermaid
flowchart TD
 A["API deadline"] --> B["Remaining service budget"]
 B --> C["Connection and transaction limits"]
 C --> D["Persistence forwarding"]
 B --> E["Deadline exceeded"]
 E --> F["HTTP 504 mapping"]
```

The diagram summarizes the reliability changes. Detailed test counts and scope are available in the validation documentation.

## Executable public sample

The separate [Tiny Stack Virtual Machine](https://github.com/aravind9154/tiny-stack-virtual-machine) contains public TypeScript implementation. The repository includes a documented Node.js command and AI-assisted fixture checks for the unchanged implementation. Test provenance is recorded in its README. It is separate from COPLIT and does not validate the FastAPI application.

## Further validation

The current FastAPI application source is private and unavailable in this public portfolio. Integrated runtime validation remains separate from the documented checks.

## Read the underlying work

[Product study](../PRODUCT-CASE-STUDY.md) · [Architecture](../ARCHITECTURE.md) · [Engineering cases](../ENGINEERING-CASE-STUDIES.md) · [Validation](../VALIDATION-AND-LIMITATIONS.md) · [Evidence index](../EVIDENCE-INDEX.md)
