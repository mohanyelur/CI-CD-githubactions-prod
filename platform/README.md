# Platform services

Supporting services are kept separate from application manifests.

- vault: Vault deployment, storage, TLS, seal and authentication design.
- external-secrets: ESO installation, SecretStore and ExternalSecret resources.
- monitoring: Prometheus, Alertmanager and Grafana.
- rollouts: Argo Rollouts and traffic-routing/analysis configuration.

Pin chart and controller versions after testing. Do not commit secret values, Vault root tokens, Kubernetes credentials or private keys.
