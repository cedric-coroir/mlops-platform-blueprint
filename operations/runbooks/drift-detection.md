# Drift Detection & Response

## Detection Channels
- Model performance monitors (AUC, accuracy, anomaly scores)
- Feature distribution trackers (KS test, PSI)
- Data quality alerts from ingestion layer

## Response Actions
1. Validate alert legitimacy by comparing against recent deployments and known events.
2. Pull latest evaluation results from `artifacts/evaluations/`.
3. Notify model owners and product stakeholders; create incident ticket if production impact.
4. Determine remediation:
   - Retrain model with updated data
   - Adjust feature engineering or sampling strategy
   - Rollback to previous model version if acceptable
5. Update dashboards and decision log with root cause and remediation plan.

## Tooling
- Scheduled jobs in MLflow/W&B for drift scoring.
- Feature store statistics with threshold configuration stored in Git.
- Alert routing via PagerDuty/Slack with runbook link.

## Post-Event Checklist
- Document findings in incident log.
- Update drift thresholds or monitoring coverage as needed.
- Communicate outcomes during weekly platform sync.
