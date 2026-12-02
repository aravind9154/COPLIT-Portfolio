# Product requirements and delivery

Objective: improve completion among eligible checkout starts while protecting margin and trust. Scope: physical goods, guest and returning buyers, delivery and payment confirmation. Excludes loyalty redesign, subscriptions and production payment implementation in the prototype.

| ID | User story | Acceptance criteria for proposed production system |
|---|---|---|
| CC01 | Buy as guest | Eligible shopper can complete without password; account choice remains optional |
| CC02 | Understand total | Item, discount, tax and delivery breakdown before payment; changed destination recalculates total; unknown fees clearly labeled |
| CC03 | Choose delivery | Available options and estimated arrivals shown after valid destination; unavailable destination blocks continuation |
| CC04 | Correct errors | Invalid fields identified in text; focus moves to first error; valid entries retained |
| CC05 | Avoid duplicates | Same payment attempt is idempotent; retry cannot create another order |
| CC06 | Access confirmation | Successful payment produces order reference and secure guest access; failed payment does not confirm order |

Nonfunctional requirements: keyboard operation, accessible labels, responsive layouts, server-authoritative totals, privacy minimization, payment provider integration, authorization and observability. Production requirements are specifications, not prototype capabilities.

## Roadmap
1. Discovery: validate merchant baseline and customer hypotheses.
2. Definition: agree eligible scope, margin limits, engineering estimates, requirements.
3. Design: prototype and moderated task evaluation.
4. Delivery: pricing, shipping, payment and event integration; backlog CC01–CC06.
5. Readiness: accessibility, security, integration and analytics checks.
6. Experiment: controlled rollout, guardrails, decision and iteration.

Dependencies: inventory, pricing, tax, fulfillment, payment provider, legal and analytics. Product owns priorities; design owns interaction; engineering estimates and implements; QA validates; finance sets margin guardrails. These are proposed responsibilities, not a real team assignment.

## Usability evaluation protocol
Recruit 3–5 consenting eligible shoppers if feasible. Ask them to identify estimated total, choose guest checkout, switch delivery, and complete a simulated order. Record task completion, time, errors, observed confusion and exact voluntary feedback without personal identifiers. Do not coach. No participants or results yet.