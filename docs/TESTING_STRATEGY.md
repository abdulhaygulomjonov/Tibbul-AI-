# Testing Strategy

## Current automated checks
- API health endpoint test.
- Placeholder response contract test.
- Empty-input validation test.
- Web production build.
- Flutter format, analyzer, widget test, debug APK build.

## Future quality gates
- Unit and integration tests.
- API schema compatibility tests.
- Retrieval relevance and citation correctness.
- Hallucination and unsupported-claim tests.
- Medical safety and refusal tests.
- Language-specific evaluations (Uzbek, Russian, English).
- Privacy leakage and memorization tests.
- Load, latency, resilience, and failure-recovery tests.
- Clinician-reviewed clinical benchmark, where applicable.

Passing CI means the software checks passed; it does not establish medical accuracy or clinical safety.
