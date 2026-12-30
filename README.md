# End-to-End AWS DevOps Platform

A learning and portfolio project for an end-to-end cloud-native delivery platform on AWS.

> Status: Initial scaffold only. The files are starting points; infrastructure and integrations are not yet deployed.

## Goal
Provision AWS infrastructure with Terraform, build and test a containerized application, publish images to Amazon ECR, deploy to Amazon EKS through GitOps with Argo CD, manage application secrets, and monitor workloads.

## Architecture
See docs/architecture.mmd for the editable Mermaid diagram.

Developer -> GitHub -> GitHub Actions -> test/scan -> Docker image -> ECR.
CI updates the GitOps configuration. Argo CD reconciles it into EKS. Vault and External Secrets Operator provide application secrets. Prometheus and Grafana provide monitoring.

Terraform provisions VPC, subnets, EKS, ECR and IAM.

## Tools
| Tool | Responsibility |
|---|---|
| Terraform | AWS infrastructure as code |
| Ansible | Optional configuration of supporting EC2 hosts or self-hosted runners |
| GitHub Actions | Continuous integration and image publishing |
| SonarQube | Source-code quality analysis (integration to be added) |
| Trivy | Vulnerability scanning (integration to be added) |
| Docker | Package the sample application |
| Amazon ECR | Store versioned container images |
| Amazon EKS | Run Kubernetes workloads |
| Argo CD | GitOps reconciliation |
| HashiCorp Vault | Store and control access to secrets |
| External Secrets Operator | Synchronize external secrets into Kubernetes Secrets |
| Prometheus | Collect metrics and evaluate alert rules |
| Grafana | Visualize metrics and dashboards |
| Argo Rollouts | Progressive delivery |

## Repository structure
- .github/workflows: GitHub Actions CI workflow
- ansible: optional configuration-management exercises
- app: Python sample application, tests and Dockerfile
- docs: architecture, runbooks, cost and phase checklist
- gitops/apps: Kubernetes application manifests
- gitops/argocd: Argo CD Application example
- infra/bootstrap: Terraform state-backend bootstrap notes
- infra/environments/dev: development environment entry point
- infra/modules: reusable VPC, EKS, ECR and IAM modules
- platform: Vault, External Secrets, monitoring and Rollouts notes

## Prerequisites
Git, GitHub, AWS CLI, Terraform, Docker, kubectl, Helm, Python 3.12 and optionally Ansible. Configure a named AWS profile or IAM Identity Center, enable MFA, and create an AWS Budget before provisioning.

## Run locally
From repository root:
    cd app
    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements.txt -r requirements-dev.txt
    pytest -q
    python app.py

In another terminal:
    curl http://localhost:5000/
    curl http://localhost:5000/health

Build and run Docker from repository root:
    docker build -t devops-app:local ./app
    docker run --rm -p 5000:5000 devops-app:local

## Implementation order
1. Prepare AWS account, CLI profile, budget and remote Terraform state bucket.
2. Implement VPC, ECR, IAM and EKS Terraform modules.
3. Provision the development environment and verify worker nodes.
4. Install Argo CD and register the GitOps application.
5. Add Vault authentication and External Secrets Operator.
6. Install Prometheus and Grafana; add application metrics and alerts.
7. Extend GitHub Actions with quality and vulnerability scanning, OIDC authentication and ECR publishing.
8. Update the GitOps image tag from CI and verify Argo CD synchronization.
9. Add Argo Rollouts with a supported traffic router and health analysis.
10. Run a failure drill, recover through Git, capture evidence and clean up billable resources.

## Important notes
- This is a single-repository GitOps layout for learning. The app and GitOps configuration can be separated later.
- The initial workflow runs Python tests and builds a Docker image. AWS publishing, SonarQube and Trivy require setup and policies.
- Use GitHub Actions OIDC and a narrowly scoped IAM role; do not store long-lived AWS keys in the repo.
- Use immutable image tags such as the Git commit SHA; do not deploy latest.
- The Kubernetes Deployment contains an image placeholder. Replace it with the actual ECR URI and immutable tag before syncing.
- Never commit Terraform state, real tfvars, credentials, kubeconfig files, private keys, Vault root tokens or real secrets.
- Vault requires persistence, TLS, authentication, policies and a seal/unseal plan before production use.
- Review Argo CD prune/self-heal behavior before using it in production.

## Security and cost
Enable MFA and least-privilege IAM. Restrict EKS API access and Kubernetes RBAC. Store secrets outside Git. Scan dependencies and images. EKS cluster-hours, EC2 nodes, NAT Gateways, load balancers, EBS volumes, ECR storage, logs and data transfer may incur charges. Estimate costs before provisioning and destroy lab infrastructure when finished.

## Evidence to add
Architecture diagram, successful CI run, ECR image with immutable tag, Argo CD Synced/Healthy view, sanitized secret synchronization evidence, Grafana dashboard and alert, canary/blue-green rollout, incident drill, cost estimate and teardown record.
