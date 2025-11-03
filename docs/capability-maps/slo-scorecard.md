# SLO Scorecard

| Service | SLO | Current | Status | Notes |
| --- | --- | --- | --- | --- |
| Feature Registry API | 99.5% availability | 99.7% | ✅ | Within target |
| Model Inference Gateway | p95 latency < 500ms | 620ms | ⚠️ | Investigate autoscaling, add caching |
| Pipeline Orchestrator | Successful runs > 98% | 97.2% | ⚠️ | Failure due to upstream data quality incidents |
| Metadata Store | RPO < 5 min | 4 min | ✅ | |
| Evaluation Harness | Completion < 15 min | 11 min | ✅ | |
