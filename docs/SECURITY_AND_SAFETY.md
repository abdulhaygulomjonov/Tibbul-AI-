# Security and Clinical Safety Baseline

## Current limitations
- Prototype only.
- No authentication or authorization.
- No database persistence.
- No encryption/key-management configuration for production.
- No clinical model.
- No diagnosis, triage, prescription, or treatment functionality.

## Required before real users
- Threat model and security review.
- Authentication, role-based access, session management, rate limits.
- TLS, secrets manager, encryption at rest, backups, audit logging.
- Data minimization, retention/deletion policy, consent and lawful basis.
- Access controls and breach response process.
- Input/file validation, malware scanning, prompt-injection defenses.
- Model output safety evaluation and human escalation.
- Jurisdiction-specific privacy and medical-device/regulatory review.

## Red lines
Do not put identifiable patient data into this prototype.
Do not use generated output as a substitute for professional care.
Do not present a model as clinically validated without evidence.
