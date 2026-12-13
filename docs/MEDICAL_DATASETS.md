# Medical Data and Licensing Policy

Potential discovery sources (each dataset must be reviewed individually):
- PubMed / PubMed Central: article metadata and subsets with varying reuse terms.
- NCBI Bookshelf: book content with item-specific rights.
- WHO, CDC and other public-health agencies: check each publication's terms.
- ClinicalTrials.gov: study records and structured metadata.
- MIMIC: controlled access and required training/credentialing; not an unrestricted download.
- PhysioNet: dataset-specific credentialing, data-use agreements, and restrictions.

## Mandatory ingestion metadata
For every source record:
- source URL and publisher
- retrieval date
- license / terms and evidence of permission
- document version / publication date
- language
- content type
- checksum
- preprocessing pipeline version
- whether personal or sensitive data may be present

Never scrape or train on content merely because it is publicly viewable. Never ingest identifiable patient data without a lawful basis, approvals, and required safeguards.
