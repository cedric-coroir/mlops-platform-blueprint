# Data Quality Incident Runbook

1. **Alert Intake**
   - Confirm alert source (Great Expectations, Monte Carlo, custom checks).
   - Identify impacted datasets, feature views, and downstream models.
   - Notify data product owners via #mlops-incidents.

2. **Assessment**
   - Evaluate severity: accuracy drop, schema drift, freshness breach.
   - Check lineage via data catalog to determine blast radius.
   - Decide on mitigation (quarantine, schema rollback, manual patch).

3. **Mitigation**
   - Pause pipelines using `scripts/pause_pipeline.sh <pipeline_id>`.
   - Apply fix (rebuild dataset, adjust validation rule, purge bad partition).
   - Document interim measures in incident timeline.

4. **Validation**
   - Run smoke tests on recalculated data.
   - Resume pipelines and monitor metrics for 2 cycles.
   - Gather sign-off from data owner and compliance representative.

5. **Aftercare**
   - File post-incident review with root cause, impacted SLAs, remediation plan.
   - Update validation rules, thresholds, or monitoring coverage.
   - Communicate lessons learned during weekly platform sync.
