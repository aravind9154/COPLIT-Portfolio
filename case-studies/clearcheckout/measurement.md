# Measurement and experiment

Primary: completed unique checkout IDs / eligible unique checkout starts in a fixed observation window. Secondary: guest selection and completion, median time among completed sessions, payment success per attempt. Guardrails: duplicate orders, refunds, payment errors, fraud and contribution per eligible checkout. Define event keys checkout_id, event_name, occurred_at, customer_type, device and order_value; deduplicate purchase by order ID and use consistent eligibility and observation windows.

Experiment: prominent guest choice versus existing account-first screen; randomize eligible shoppers consistently 50/50; keep all else fixed. Example baseline 40%, minimum detectable change +4 percentage points, two-sided alpha .05, power .80: approximately 2,390 independent observations per arm using normal approximation. Recalculate with merchant baseline and clustering. Predeclare stopping rule, observation window, guardrail thresholds with finance and risk, and sample-ratio checks. No experiment executed.

Scenario: 10,000 monthly starts × (44%−40%) = 400 additional orders; × INR 1,500 = INR 600,000 incremental revenue; × 20% contribution margin = INR 120,000 incremental contribution before implementation costs. Assumed equal order value and margin, not a forecast or observed improvement.

Analytics.sql uses a deliberately small fictional cohort, not the scenario population or real customer data. It demonstrates aggregation and denominator logic only.