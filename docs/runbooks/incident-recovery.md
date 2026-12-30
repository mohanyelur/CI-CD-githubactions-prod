# Incident recovery runbook

Confirm the cluster, namespace and resource names before running commands.

## 1. Pod is CrashLoopBackOff

Commands:
    kubectl get pods -n devops-app
    kubectl describe pod POD_NAME -n devops-app
    kubectl logs POD_NAME -n devops-app --previous
    kubectl get events -n devops-app --sort-by=.lastTimestamp

Check startup exceptions, missing configuration, probes, permissions, dependencies and OOMKilled status. Fix the root cause in code or Git-managed configuration.

## 2. ImagePullBackOff

Commands:
    kubectl describe pod POD_NAME -n devops-app
    aws ecr describe-images --repository-name devops-app --region REGION

Check repository URI, tag, image existence, node pull permissions and network access to ECR.

## 3. Service is unavailable

Commands:
    kubectl get svc,endpoints -n devops-app
    kubectl describe svc devops-app -n devops-app
    kubectl get pods -n devops-app --show-labels

Check Service selectors, Pod labels, readiness probes and target port.

## 4. Secret is missing or stale

Commands:
    kubectl get externalsecret -n devops-app
    kubectl describe externalsecret app-secrets -n devops-app
    kubectl get secret database-secret -n devops-app

Do not print secret values into tickets or logs. Check Vault availability, Kubernetes authentication, Vault policy/path, SecretStore status and ESO events.

## 5. Recover a bad GitOps release

1. Identify the commit that introduced the bad image or manifest.
2. Revert that commit in Git.
3. Push the revert through the normal review process.
4. Verify Argo CD sync and health.
5. Verify the Deployment or Rollout, Pods, Service and application health endpoint.
6. Record the cause, impact, timeline and preventive action.

Example:
    git revert BAD_COMMIT_SHA
    git push origin main
    kubectl rollout status deployment/devops-app -n devops-app

For an Argo Rollouts resource, use the Rollouts CLI/plugin and verify rollout status instead of assuming Deployment commands apply.

## Evidence to capture
- Symptom screenshot or sanitized logs
- Commands and observations
- Root cause
- Git commit that fixed it
- Recovery verification
- Follow-up prevention task
