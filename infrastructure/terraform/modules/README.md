# Module Overview

- `network`: Provisions shared VPC/VNet and subnet topology to isolate control, inference, and data planes. Replace IAM/account identifiers with organisation values.
- `observability`: Enables managed Prometheus/Grafana and stores alert channel configuration in parameter store. Extend to your preferred stack (Datadog, NewRelic) as required.
- `ml-platform`: Creates a Kubernetes control plane with workload-specific node groups. IAM role placeholders require substitution before use.

Each module is intentionally simplified to illustrate structure; customise to align with your cloud provider, landing zone standards, and security policies.
