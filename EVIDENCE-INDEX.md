# Evidence index

This index distinguishes evidence types so a reviewer can assess what a claim supports. Historical results are recovered project records, not a new execution of the application.

| ID | Record | Supported claim | Scope and limit |
|---|---|---|---|
| E01 | Local correction workflow | Missing H1 and meta description corrections verified; next-finding progression | Local workflow summary; original logs not included |
| E02 | Request reliability checks | Six accepted changes; 6/6 syntax, 31/31 mocked behavior and 9/9 source-contract checks | Offline checks; no live performance inference |
| E03 | Local heading investigation, 13 September 2026 | H1 count 0 → 1; user could not see an explicit resolved indicator | Historical page evidence plus UI feedback; separate from the correction workflow |
| E04 | Saved-state check, 14 September 2026 | Two findings resolved; zero open findings; no current task | Historical retrieved state; separate from the other local investigations |
| E05 | Deterministic verification run, 23 September 2026 | 43 recorded checks passed; targeted H1 verification, history and next task; no model call | Deterministic historical run; not model accuracy or broad SEO coverage |
| E06 | Public product study | Intended users, problem, trade-offs and proposed measures | Assumptions; not customer research or collected metrics |
| E07 | Public AI design | Retrieval/provider responsibilities and evidence boundaries | Live integrated retrieval and Gemini quality not established |
| E08 | New review-time VM check output | Existing main.ts CLI exercised against documented fixtures | Separate public project; newly authored tests, not historical user execution |

## Source locations

- [Recorded verification case](ENGINEERING-CASE-STUDIES.md#3-checking-whether-a-fix-worked)
- [Reliability patch record](RELIABILITY-AND-DEBUGGING.md)
- [Validation boundaries](VALIDATION-AND-LIMITATIONS.md)
- [Product assumptions and proposed measures](PRODUCT-CASE-STUDY.md)
- [AI design](AI-INTELLIGENCE.md)

The local results are historical development-record summaries; original execution logs are not attached. The linked case studies explain the scope of each result.

## Source availability

The current Python/FastAPI application source is not included in the public portfolio. Reproducing its runtime requires the current source and dependencies.

## Contribution boundary

Aravind defined product direction, requirements and system responsibilities, coordinated AI-assisted development, investigated failures and reviewed proposed changes and validation results. 

## Newly measured evidence

The VM fixture runner and its output were created by an AI assistant for this review. The fixture runner is available for reproducible inspection and execution. The original main.ts is unchanged. These checks exercise selected behavior, not complete specification compliance or bounty acceptance.
