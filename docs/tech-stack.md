# ForgeK3s Technical Stack Reference

This document outlines the core technologies, tools, and rationale behind the ForgeK3s distribution. It is designed to be secure, lightweight, and feature-rich — optimized for homelabbers, edge deployments, and resource-constrained nodes.

---

## 🧠 Core Orchestration
- **K3s**: Lightweight Kubernetes distro, ideal for SBCs and VMs
- **Ansible**: Used for simple, reproducible node bootstrap automation

## 🌐 Networking + Ingress
- **Traefik**: Integrated ingress controller; native to K3s, lightweight, supports ForwardAuth

## 🔐 Identity & Access
- **Authelia**: Handles SSO, 2FA, and access control via ForwardAuth
- **Keycloak**: Full-featured OIDC provider for applications needing federated auth

## 🛡️ Security & Policy
- **Trivy Operator**: Runtime image scanning
- **Polaris**: Security best-practice advisor
- **Kyverno**: Native Kubernetes policy engine
- **Pod Security Standards**: Enforced (restricted profile)

## 📈 Monitoring & Observability
- **kube-prometheus-stack**: Prometheus, Grafana, node exporters
- **Fluent Bit**: Lightweight log forwarder
- **Elasticsearch**: Log aggregation and storage
- **Kibana**: Log querying and visualization
- **Alertmanager**: Alert delivery (supports Discord, Slack, etc.)

## 💾 Storage
- **OpenEBS Jiva**: Local block storage engine
- **NFS**: Simple network storage for shared PVCs
- **kube-s3**: S3-compatible object access layer served from local storage
- **Zenko** (optional): Multi-backend object storage testing

## ⚙️ Tooling / Automation
- **Helmfile**: Manages and templatizes stack deployments
- **GitOps Ready**: Optional ArgoCD or Flux support
- **Utility Jobs**: Scheduled tasks like log export or S3 sync

## 🖥️ User Interfaces
- **Homepage**: Dashboard of services (SSO-protected)
- **DokuWiki**: Knowledge base / documentation
- **PrivateBin**: Encrypted pastebin for quick notes or secrets

## 🧪 Experimental Modules
- **Jupyter**: Data science and notebook workloads
- **Immich**: Self-hosted photo ML platform
- **Cloudflare Workers**: DNS updater, CDN cache proxying

---

## Notes
- This stack is curated for a balance of performance and simplicity.
- Heavy components (Elasticsearch, Keycloak) are optional and can be swapped for lighter alternatives.
- Storage and metrics layers are designed to be tunable for low-power environments.
