# Prometheus and Grafana

The kube-prometheus-stack Helm chart is a convenient learning starting point for Kubernetes monitoring.

Implementation tasks:
- Install the chart in a dedicated monitoring namespace.
- Keep Grafana and Prometheus access private; use port-forwarding for a local lab.
- Verify node, Pod and Kubernetes metrics available in your cluster.
- Expose application metrics separately if the app needs request counts, latency or error rates.
- Add PrometheusRule alert examples for Pod restarts, availability or resource pressure.
- Configure an Alertmanager receiver after choosing a notification destination.

Do not expose dashboards publicly without authentication and network restrictions.
