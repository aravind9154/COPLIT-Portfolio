# Applied AI — System Design & Evidence Grounding

Grounding design, retrieval boundaries and evaluation discipline.

A focused case study from my personal COPLIT project.

## Problem, contribution and outcome

**Problem:** A language model can produce a plausible explanation without observing the current website.

**My contribution:** Keep observations and deterministic findings authoritative; supply relevant authorized context for explanation and use separate checks for verification.

**Recorded result:** The portfolio documents retrieval and provider responsibilities. Recorded deterministic verification checks passed without invoking a language model; live model quality remains to be evaluated.

## Capabilities demonstrated

| Capability | Application | Evidence |
|---|---|---|
| Grounding | Retrieve authorized website evidence | AI architecture |
| Verification | Keep model explanation separate from correction checks | Local deterministic workflow |
| Evaluation design | Define missing-evidence and scope cases | Evaluation requirements below |

## Grounding example and evaluation requirements

If a user asks why a page lacks an H1, the proposed explanation path retrieves the correct website, audit, finding and page evidence before explaining the issue. After the user changes the website, a dedicated check evaluates the condition. This scenario describes the design; no captured Gemini request or answer is available in this package.

| Evaluation case | Expected behavior | Current evidence |
|---|---|---|
| Relevant evidence exists | Explain using the correct finding and page | Design and interpretation records |
| Evidence missing | State the limit rather than invent a page observation | Requirement; live model proof absent |
| User asks about another website | Preserve website scope | Requirement; live cross-site evaluation absent |
| User says “fixed” | Request supported verification, not model agreement | Historical deterministic workflow |

The next validation milestone is a working model/retrieval trace with evaluated examples.

## Further validation

Live Gemini grounding, retrieval relevance, a model evaluation dataset and latency/cost measurements are not established. This is a design evidence path, not proof of production AI engineering.

## Read the underlying work

[Product study](../PRODUCT-CASE-STUDY.md) · [Architecture](../ARCHITECTURE.md) · [Engineering cases](../ENGINEERING-CASE-STUDIES.md) · [Validation](../VALIDATION-AND-LIMITATIONS.md) · [Evidence index](../EVIDENCE-INDEX.md)
