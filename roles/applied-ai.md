# Applied AI — System Design and Evidence Grounding

I designed COPLIT's AI architecture around a clear principle: explanations should be based on relevant website evidence, while verification should depend on observable conditions.

## AI architecture

```mermaid
flowchart LR
 A[User question] --> B[Website scope]
 B --> C[Retrieve relevant evidence]
 C --> D[Prepare context]
 D --> E[Language model]
 E --> F[Explanation]
```

| Design responsibility | Approach |
|---|---|
| Context retrieval | Select relevant website, page and finding information |
| Explanation | Use a language model to communicate the evidence |
| Missing information | Communicate uncertainty rather than invent observations |
| Verification | Use separate deterministic checks |

I designed the retrieval and Gemini integration responsibilities and worked on conversational interpretation and deterministic verification. Live model grounding and integrated retrieval are development objectives, not demonstrated model performance.

[AI architecture](../AI-INTELLIGENCE.md) · [Portfolio](../README.md)
