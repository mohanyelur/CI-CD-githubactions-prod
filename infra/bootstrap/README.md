# Terraform backend bootstrap

Create the Terraform state bucket before using the remote backend.

Minimum controls:
- Block all public access.
- Enable bucket versioning.
- Enable server-side encryption.
- Restrict access to the deployment role and authorized operators.
- Use a separate state key per environment.
- Use native S3 lockfile support in the backend configuration.

The bootstrap bucket is separate from the environment whose state it stores. Document its owner, region, retention and recovery procedure.
