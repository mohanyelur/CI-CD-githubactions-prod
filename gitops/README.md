# GitOps configuration

This directory stores Kubernetes desired state. Argo CD reads the configured path and reconciles it into EKS.

Layout:
- apps/devops-app: application Deployment, Service and Kustomize entry point.
- argocd/application.yaml.example: example Argo CD Application; update before applying.

CI should build and scan the image, push it to ECR, then update only the immutable image reference here. Argo CD performs the deployment.

The Deployment contains an image placeholder. Replace it with the real ECR URI and commit SHA before creating or syncing the Argo CD Application. Ensure EKS nodes can pull from ECR.
