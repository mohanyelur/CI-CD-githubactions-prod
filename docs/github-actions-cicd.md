# GitHub Actions CI/CD pipeline

The workflow in `.github/workflows/ci.yml` automates application validation and deployment.

## Pipeline stages

1. Checkout application source.
2. Install Python dependencies.
3. Run pytest unit tests.
4. Optionally run SonarQube analysis and wait for the Quality Gate.
5. Run a Trivy filesystem scan.
6. Build the Docker image, tagged with the Git commit SHA.
7. Run a Trivy image scan.
8. Upload the scanned image as a short-lived workflow artifact.
9. On a push or manual dispatch on `main`, assume the AWS publishing role using GitHub OIDC.
10. Push the scanned image to the project's immutable ECR repository.
11. Update `gitops/apps/devops-app/deployment.yaml` with the image URI and commit that GitOps-only change to `main`.
12. Argo CD sees the Git change and reconciles the EKS deployment.

## Why the workflow has two jobs

The test/build job has read-only repository permissions and no AWS access. It runs for pull requests and pushes.

The publishing job is separate. It receives `id-token: write` and `contents: write` only when a push or manual dispatch is running on `main`, and only when the `AWS_ROLE_TO_ASSUME` repository variable is configured. The AWS IAM trust policy also restricts the token subject to this repository's `main` branch.

The exact Docker image that was scanned is passed to the publish job as a short-lived workflow artifact. The image is not rebuilt between scanning and publishing.

## Required GitHub repository variable

After applying the Terraform GitHub OIDC role, add this repository variable:

| Name | Value |
|---|---|
| `AWS_ROLE_TO_ASSUME` | Terraform output `github_actions_ecr_push_role_arn` |

The role ARN is an identifier, not a secret.

## Optional SonarQube configuration

Create a SonarQube project with project key `devops-app`. Then configure:

| GitHub setting | Value |
|---|---|
| Repository variable `SONAR_ENABLED` | `true` |
| Repository variable `SONAR_HOST_URL` | Your SonarQube Server URL (omit for SonarQube Cloud) |
| Repository secret `SONAR_TOKEN` | Project analysis token |

If SonarQube is not configured, the scan step is skipped. The SonarQube action is official and requires an existing SonarQube Server or Cloud project.

The scanner configuration is in `sonar-project.properties`.

## Trigger behavior

The workflow runs for application changes under `app/**`, workflow changes and `sonar-project.properties` changes on `main` or pull requests targeting `main`. It also supports manual dispatch.

The workflow's own GitOps commit only changes `gitops/apps/devops-app/deployment.yaml`. The GitOps path is intentionally not included in the trigger filters, preventing an infinite workflow loop.

## Image tagging and immutable ECR

Images use the full Git commit SHA as the ECR tag. If a rerun finds that the immutable tag is already present, it reuses the existing image rather than trying to overwrite it.

## Security

- No long-lived AWS access keys are stored in GitHub.
- AWS credentials are obtained with GitHub OIDC for a short session.
- The IAM role can push only to the project's ECR repository.
- Only the `main` branch is trusted by the AWS role.
- The test job has read-only GitHub permissions.
- The publish job is the only job with OIDC and Git write permissions.
- The workflow does not run the publish job for pull requests.
- CRITICAL Trivy findings with available fixes fail the build.
- Pin and review action versions as part of routine maintenance.
