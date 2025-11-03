# Incident Response Runbook

## Audience
Platform SRE, ML On-Call, and Product Duty Lead. This runbook assumes 24/7 coverage with clear escalation paths documented in the on-call rotation dashboard.

## Trigger Scenarios
- Degraded inference latency beyond agreed SLO
- Data ingestion failure impacting feature freshness
- Drift or bias alert breaching policy threshold
- Security finding from continuous compliance scanner

## Response Workflow
1. **Triage**
   - Review alerts in Grafana and incident channel
   - Acknowledge alert, assign Incident Commander (IC)
   - Validate scope and affected services using `scripts/status_checklist.md`
2. **Stabilise**
   - For inference issues, switch router to last known good model via `argo rollouts promote --to-stable`
   - For data issues, pause downstream pipelines and notify consuming squads
   - Capture system snapshots (logs, metrics, traces) for postmortem
3. **Communicate**
   - Update incident timeline in shared doc
   - Notify stakeholders (business, compliance) within 30 minutes
   - Provide ETA on next update (max 30-minute cadence)
4. **Resolve**
   - Implement fix or mitigation, run validation suite
   - Confirm SLOs back within thresholds
   - IC declares incident resolved
5. **Learn**
   - Schedule blameless review within 48 hours
   - Log action items, owners, due dates in decision log
   - Update runbooks, tests, or automation as required

## Key Artefacts
- Incident comms template under `docs/templates/incident-brief.md`
- Automated evidence exports for audit in `artifacts/`
- KPI dashboards linking detection time, MTTR, and blast radius
