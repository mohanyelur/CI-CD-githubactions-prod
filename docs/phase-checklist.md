# Project implementation checklist

## Phase 0 – Local preparation
- [ ] Install Git, AWS CLI, Terraform, Docker, kubectl, Helm and Python.
- [ ] Configure a named AWS profile or IAM Identity Center.
- [ ] Enable MFA and create an AWS Budget.
- [ ] Run the sample application and unit tests locally.
- [ ] Build and run the Docker image locally.

## Phase 1 – Infrastructure
- [ ] Bootstrap remote Terraform state storage.
- [ ] Implement VPC and subnet modules.
- [ ] Implement ECR and IAM modules.
- [ ] Implement EKS and managed node groups.
- [ ] Verify kubectl get nodes.

## Phase 2 – GitOps
- [ ] Install Argo CD with a pinned version.
- [ ] Configure repository access.
- [ ] Update the image placeholder.
- [ ] Create and verify the Argo CD Application.

## Phase 3 – Secrets
- [ ] Configure Vault persistence, TLS and seal strategy.
- [ ] Configure Kubernetes authentication and least-privilege policy.
- [ ] Install External Secrets Operator.
- [ ] Verify ExternalSecret readiness without exposing values.

## Phase 4 – Observability
- [ ] Install Prometheus and Grafana.
- [ ] Verify Kubernetes metrics.
- [ ] Add application metrics if needed.
- [ ] Configure and test an alert.

## Phase 5 – CI and release
- [ ] Verify GitHub Actions unit-test workflow.
- [ ] Add SonarQube Quality Gate.
- [ ] Add Trivy vulnerability scans and policy.
- [ ] Configure GitHub OIDC and restricted AWS role.
- [ ] Push immutable commit-SHA image to ECR.
- [ ] Update GitOps image reference from CI.

## Phase 6 – Progressive delivery and recovery
- [ ] Install Argo Rollouts.
- [ ] Configure a supported traffic router.
- [ ] Demonstrate canary or blue-green release.
- [ ] Simulate a controlled failure.
- [ ] Recover through Git and verify health.

## Phase 7 – Portfolio
- [ ] Export architecture diagram.
- [ ] Capture sanitized screenshots.
- [ ] Document one failure drill.
- [ ] Complete the cost estimate.
- [ ] Verify teardown steps.
- [ ] Update README with measured results.
