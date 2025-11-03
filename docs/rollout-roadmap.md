# 90-Day Rollout Roadmap

## Phase 0 (Weeks 0-2) — Strategy & Alignment
- Executive vision workshop, define platform mission and KPIs
- Inventory existing data/ML assets, establish migration candidates
- Draft compliance charter: data residency, model risk, audit evidence
- Stand up decision log and architecture review cadence

## Phase 1 (Weeks 3-6) — Foundations
- Provision shared infrastructure using Terraform baseline (network, identity, observability)
- Deploy GitOps toolchain (Argo CD/Tekton) with policy gates
- Implement reference ingestion pipeline and feature store integration
- Define Day 2 SLOs and wire basic telemetry into Grafana dashboards

## Phase 2 (Weeks 7-10) — First Use Cases
- Onboard lighthouse ML squad with paired delivery team
- Automate experiment tracking, artifact lineage, and approval workflows
- Introduce cost telemetry (GPU/spot usage, idle alerts) and share FinOps reports
- Run tabletop exercises for incident response and compliance breach scenarios

## Phase 3 (Weeks 11-13) — Scale & Governance
- Harden deployment strategies (canary, blue/green, A/B) with rollback automation
- Enable central feature marketplace and retirement policy
- Finalise audit packs and documentation for regulator review
- Present executive scorecard showcasing KPIs, adoption, and next-quarter roadmap

## Success Metrics
- Lead time from experiment to production < 4 weeks for lighthouse team
- 100% of deployments pass policy gates with audit evidence recorded
- GPU utilisation efficiency improved by 25% via scheduling and right-sizing
- Incident MTTR under 30 minutes with coordinated platform/model squad playbooks
