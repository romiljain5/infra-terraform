# infra-terraform

Terraform modules for acme-bank AWS infrastructure.

## Known demo findings

| Severity | Issue |
|----------|-------|
| High | S3 bucket policy allows public list |
| Medium | Outdated dependency with known CVE (`lodash@4.17.15`) |
| Medium | Audit logging disabled on prod database |
| Low | Terraform state stored without encryption |

## Frameworks

- CIS Benchmarks
- NIST SP 800-53 Rev. 5
- DevSecOps Best Practices
