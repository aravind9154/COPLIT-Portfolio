# Software Engineering — Systems and Reliability

I work with AI-assisted development tools to connect software requirements, implementation and technical investigation.

## COPLIT engineering

My work includes Next.js, React, TypeScript, Python, FastAPI and PostgreSQL architecture. I investigated how request deadlines propagate through application services and database operations.

```mermaid
flowchart LR
 A[API request] --> B[Service budget]
 B --> C[Database operation]
 C --> D[Response]
 B --> E[HTTP 504 when deadline exceeded]
```

I coordinated changes to deadline propagation, database connection and transaction limits, persistence and API error handling. These changes were evaluated through simulated behavior and source inspection.

## Executable engineering project

[Tiny Stack Virtual Machine](https://github.com/aravind9154/tiny-stack-virtual-machine) is a separate public TypeScript interpreter with arithmetic, memory, control flow and input/output behavior. Its repository includes execution instructions and AI-assisted test fixtures.

[Architecture](../ARCHITECTURE.md) · [Engineering investigations](../ENGINEERING-CASE-STUDIES.md) · [Portfolio](../README.md)
