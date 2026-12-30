# ECR module

Create private ECR repositories for application images.

Recommended controls:
- Immutable image tags.
- Scan images on push where supported by the repository scanning configuration.
- Lifecycle policy to expire old unneeded images.
- Least-privilege push permissions for GitHub Actions.
- Pull permissions for the EKS node identity or configured image-pull mechanism.

Use the Git commit SHA as the image tag. Do not deploy the mutable latest tag.
