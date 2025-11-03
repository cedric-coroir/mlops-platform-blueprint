# Cost Optimisation Playbook

## Objectives
- Maintain GPU and compute spend within agreed budget envelopes.
- Detect idle or under-utilised assets within 4 hours.
- Provide executive-ready cost transparency dashboards.

## Daily Checks
- Review FinOps dashboard for anomalies > 10% variance.
- Verify idle GPU alert stream; terminate or hibernate unused nodes.
- Inspect storage growth for feature store and model artifacts.

## Weekly Actions
- Right-size Kubernetes node pools via `scripts/rightsize_nodepool.py` using utilisation data.
- Validate spot vs on-demand ratios meet policy (>=40% spot for training workloads).
- Share cost/performance trade-off snapshot with product owners.

## Monthly Cadence
- Run anomaly detection over cost timeseries; open Jira tasks for sustained variance.
- Reconcile chargeback/showback reports with Finance.
- Present optimisation wins and pipeline roadmap during platform steering committee.

## Automation Hooks
- GitHub Action `pipelines/github-actions/mlops-ci.yaml` triggers cost checks post-deploy.
- OPA policy ensures GPU-intensive jobs specify budgets and auto-shutdown timers.
- Terraform modules include tagging for cost allocation across business units.

## Escalation Matrix
- **FinOps Lead:** Budget breaches, unplanned vendor charges.
- **Platform Engineering:** Infra misconfiguration, scaling policy adjustments.
- **Data Science Leads:** Model retraining cadence or experiment policy changes.

## KPIs
- GPU utilisation efficiency > 70%.
- Idle resource detection to remediation < 2 hours.
- Quarterly cost savings target achieved (set in `docs/capability-maps/finops-scorecard.md`).
