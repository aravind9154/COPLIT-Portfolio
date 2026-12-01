# Business & Systems Analysis — Evidence and State

Requirements, state analysis, evidence interpretation and clear specifications.

A focused case study from my personal COPLIT project.

## Problem, contribution and outcome

**Problem:** A finding, its page evidence and its verification history must remain traceable across interface, service and persistence boundaries.

**My contribution:** Define the expected state transition and evidence before evaluating the response. Separate display text from the stored finding status.

**Recorded result:** History from 14 September records a separate saved-state check with two resolved findings, zero open findings and no current task. This was separate from the correction workflow.

## Capabilities demonstrated

| Capability | Application | Evidence |
|---|---|---|
| Requirements analysis | Specify evidence, stored status and visible feedback | State analysis below |
| Data interpretation | Distinguish observed page changes from saved state | Recorded local observations |
| Specification | Define success and uncertainty paths | Worked requirement below |

## Worked analysis: distinguish evidence, state and next task

| Question | Historical observation | Interpretation |
|---|---|---|
| Did the observed page condition change? | A local heading investigation: H1 count 0 → 1 | Relevant page evidence changed |
| Was the resolution clearly visible? | Same investigation: user could not see an explicit resolved indicator | Evidence and interface communication need separate acceptance |
| Can completed state be retrieved? | Separate a separate saved-state check: two resolved findings, zero open findings and no current task | A recorded saved-state result; not a persistence benchmark |

These are separate historical observations, not a joined dataset or a newly executed SQL analysis. A traceable requirement is: when supported evidence establishes correction, the stored result, visible status and next-task decision should agree. A reviewer can ask how each boundary is checked and how unknown evidence is represented.

## Sample specification derived from the case

Given an open finding with an affected page, when a supported reinspection supplies sufficient evidence that the relevant condition is corrected, then record the verification event, update the finding and select the next unresolved task. When the evidence is unavailable, preserve an uncertain outcome instead of recording success. This is a proposed readable specification of the recorded workflow, not a recovered original ticket.

## Further validation

Advanced SQL, BI dashboards, statistical inference and commercial domain analysis are not demonstrated by the inspected materials.

## Read the underlying work

[Product study](../PRODUCT-CASE-STUDY.md) · [Architecture](../ARCHITECTURE.md) · [Engineering cases](../ENGINEERING-CASE-STUDIES.md) · [Validation](../VALIDATION-AND-LIMITATIONS.md) · [Evidence index](../EVIDENCE-INDEX.md)
