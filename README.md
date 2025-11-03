# MLOps Platform Blueprint

Enterprise-ready reference encompassing data ingestion, feature engineering, model lifecycle management, and resilient serving. Designed to show how architectural ambition meets delivery reality for cross-cloud ML programs.

## Scope
- Multi-environment orchestration from experimentation to regulated production
- GitOps-driven infrastructure (Terraform + Kubernetes + Argo CD)
- Observable pipelines with policy gates for security, cost, and compliance
- Day 0/1/2 runbooks for platform, ML, and site reliability teams

## Architecture Snapshot
```mermaid
flowchart LR
    subgraph Source["Data Sources"]
        A[Streaming Events]
        B[Operational DBs]
        C[External APIs]
    end
    subgraph Ingest["Ingestion Layer"]
        D[Kafka Connect]
        E[Batch ETL]
    end
    subgraph Feature["Feature Platform"]
        F[Feature Registry]
        G[Offline Store]
        H[Online Store]
    end
    subgraph Training["Experimentation"]
        I[MLFlow Tracking]
        J[Weights & Biases]
    end
    subgraph Delivery["CI/CD"]
        K[GitHub Actions]
        L[Argo CD]
    end
    subgraph Serving["Model Serving"]
        M[KServe]
        N[Batch Scoring]
        O[Canary Router]
    end
    subgraph Observability["Ops & Governance"]
        P[Prometheus + Grafana]
        Q[Data Quality]
        R[Policy Engine]
    end

    Source --> Ingest
    Ingest --> Feature
    Feature --> Training
    Training --> Delivery
    Delivery --> Serving
    Serving --> Observability
    Observability --> Delivery
```

![Rendered architecture](docs/assets/mlops-architecture.svg)

## Deliverables
- Infrastructure-as-code under `infrastructure/terraform` with modular stacks for data, compute, and observability
- Pipeline definitions in `pipelines/github-actions` illustrating gated promotion and reproducible builds
- Runbooks in `operations/runbooks` covering incident response, drift management, and change control
- Documentation in `docs` with rollout strategy, stakeholder mapping, and measurable OKRs
- Capability and SLO scorecards under `docs/capability-maps` for steering committees and periodic reviews
- Governance framework in `docs/platform-governance.md` with RACI, cadence, and KPI templates
- Policy-as-code examples in `policies/` enforced during CI/CD (`policy.rego`, `terraform.rego`)
- Demo artefacts and diagrams tracked under `docs/assets/` for executive storytelling (`docs/assets/mlops-architecture.mmd` + `.svg` rendered via `scripts/render_diagrams.sh`) and `observability/grafana-dashboard.json` for dashboard import.
- `scripts/render_diagrams.sh` and supporting automation for visuals and operational scripts.
- Configuration examples in `docs/templates/` (e.g., `node-pool-example.json`, `status-update.md`) to accelerate customisation.

## Quick Start
1. Review `docs/platform-overview.md` for end-to-end context and stakeholder roles.
2. Adapt `infrastructure/terraform/main.tf` modules to your cloud and bootstrap the shared services workspace.
3. Configure GitHub environments and secrets, then wire `pipelines/github-actions/mlops-ci.yaml` into the repo.
4. Execute the `Day 0` checklist from `docs/rollout-roadmap.md` to align platform squad, governance, and funding.
5. Use `docs/demo-script.md` when recording walkthroughs for stakeholders.

## Operating Model
- **Day 0 (Strategy):** Landscape assessment, capability map, success metrics, compliance glide-path.
- **Day 1 (Build):** Platform squad deploys core services, seeds baseline datasets, enables observability.
- **Day 2 (Run):** Automated SLO tracking, proactive cost telemetry, quarterly roadmap recalibration.

## Runbook Highlights
- `operations/runbooks/incident-response.md` — unified incident handling for platform and model squads.
- `operations/runbooks/data-quality.md` — guidance for investigating schema, freshness, and accuracy issues.
- `operations/runbooks/cost-optimisation.md` — FinOps cadence with automation hooks and KPIs.
- `operations/runbooks/drift-detection.md` — detection and remediation path for model/data drift.

## Governance Hooks
- Inline policy checks (Open Policy Agent) embedded in CI/CD
- Secure data contracts enforced at ingestion boundary
- Continuous compliance scanning with audit-ready evidence export

See `docs/rollout-roadmap.md` for a sample 90-day implementation plan aligned to executive expectations.
