# Platform Governance Framework

## RACI Snapshot
| Capability | Platform Prod Owner | Platform Eng | Data Science Squads | Risk & Compliance | FinOps |
| --- | --- | --- | --- | --- | --- |
| Roadmap Prioritisation | A | C | C | C | I |
| Terraform Module Changes | C | R | I | I | I |
| Policy Gate Updates | C | R | I | A | I |
| Incident Response | A | R | C | C | I |
| Cost Optimisation | C | R | I | I | A |

Legend: R = Responsible, A = Accountable, C = Consulted, I = Informed.

## Governance Cadence
- **Architecture Review Board (monthly):** Review new capabilities, technical debt, vendor choices.
- **Risk & Compliance Sync (bi-weekly):** Validate control coverage, upcoming audits, regulatory changes.
- **FinOps Review (monthly):** Track budget adherence, planned optimisations, chargeback adjustments.
- **Community of Practice (bi-weekly):** Share reusable patterns, backlog health, enablement updates.

## Decision Artefacts
- Architecture Decision Records (`docs/adr-template.md` and `docs/adr/*`).
- Policy approvals tracked via `docs/templates/decision-log-template.md` with signatures stored in Git.
- Control mappings documented in `docs/templates/control-matrix.xlsx` (to be added when available).

## KPIs & Reporting
- Executive dashboard combining capability map maturity, SLO status (`docs/capability-maps/slo-scorecard.md`), and FinOps scorecard.
- Monthly narrative summarising wins, risks, next quarter focus (template: `docs/templates/status-update.md`).

## Compliance Hooks
- Policy-as-code enforced via OPA modules in `policies/`.
- Automatic evidence capture saved to `artifacts/` per deployment.
- Quarterly control testing table-top exercises recorded in `docs/rollout-roadmap.md` milestones.
