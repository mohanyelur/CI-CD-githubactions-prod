# Argo Rollouts

Purpose: support progressive application delivery with canary or blue-green strategies.

Implementation tasks:
1. Install a pinned Argo Rollouts controller version.
2. Convert the application Deployment into a Rollout resource.
3. Configure a supported traffic router, such as an appropriate ALB/Ingress integration or service mesh.
4. Define rollout steps and pause points.
5. Add health analysis based on metrics or a test endpoint.
6. Demonstrate promotion and abort/rollback.

Important: replica percentages alone do not guarantee precise user traffic percentages. Configure a traffic router before claiming weighted canary traffic splitting.
