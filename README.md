## Project Status

⚠️ **Active Development / Learning Project**

ForgeK3s is a personal learning project and homelab experiment. While the vision is ambitious, this is very much a work in progress built by someone learning Kubernetes through hands-on experimentation. 

**What Works:** K3s deployment, basic ingress, some monitoring stack components
**What's Experimental:** Everything else
**What's Learned:** A healthy respect for the complexity of distributed systems

This project represents years of homelab tinkering, practical problem-solving, and the gradual realization that sometimes Docker Swarm is actually fine.

Contributions, suggestions, and fellow Kubernetes sufferers welcome.

---

# ForgeK3s

**ForgeK3s** is a custom hardened Kubernetes distribution built on top of K3s, inspired by the architecture and design goals of MetalK8s — but without the enterprise complexity. It aims to provide a powerful, secure, and modular infrastructure specifically built for homelabbers and hobbyists. Designed for people running VM-hosted nodes, single-board computers (SBCs), and other low-power hardware, ForgeK3s is engineered to run well on modest setups while thriving on more capable hardware.

The goal is to transform years of duct-taped infrastructure, practical fixes, and hands-on experience into a streamlined, opinionated distro that delivers **low overhead**, **high utility**, and **minimal friction** — so the next tinkerer doesn’t have to start from scratch.

---

## 🧱 Key Features

- **K3s-based Kubernetes** with sensible, homelab-friendly defaults
- **Traefik Ingress** + **Authelia** + **Keycloak** for lightweight identity and access control
- **Trivy Operator**, **Polaris**, and **Kyverno** for real-time scanning and secure policy enforcement
- **Prometheus**, **Grafana**, **Fluent Bit**, and **Elasticsearch** for efficient monitoring and logging
- **kube-s3** for low-overhead, S3-compatible asset storage
- Built-in support for **Cloudflare Workers** and CDN caching at the edge
- Optional tools like **Zenko**, **Jupyter**, and **Immich** for advanced or experimental workloads

---

## 🧩 Stack Overview

### Cluster Core
- Lightweight K3s with NFS and OpenEBS Jiva storage
- Ansible-based node bootstrapping
- Traefik as ingress controller

### Identity & Security
- Authelia (forwardAuth)
- Keycloak (OIDC provider)
- Polaris + Trivy for scanning
- Kyverno for policy enforcement

### Monitoring + Logging
- Prometheus + kube-prometheus-stack
- Grafana dashboards
- Fluent Bit to Elasticsearch, viewable via Kibana
- Alertmanager notifications (Discord supported)

### Storage
- `kube-s3` for S3-compatible file hosting
- Optional Zenko integration for multi-backend object storage

### DevOps
- Task-based jobs (e.g. log export, S3 sync)
- GitOps-ready (ArgoCD or Flux supported, disabled by default)

### UI
- Homepage with SSO
- DokuWiki and PrivateBin for internal knowledge base

### Experimental
- Jupyter notebooks and Immich for AI/media experiments
- Cloudflare edge tools for caching, proxying, and automation

---

## 🚧 Work In Progress
ForgeK3s is actively being developed and modularized. Not all components are production-ready.

To contribute or track progress:
- Open issues or PRs on this repository
- Suggest new modules or integrations
- Or just fork and start building your own flavor of ForgeK3s 🔨

---

## 🧙‍♂️ Authored by
Jason Hill ([jasondenson](https://github.com/jasondenson))

---

## ⚙️ License
Apache License 2.0. See [LICENSE](LICENSE). ForgeK3s includes files from [K3s](https://github.com/k3s-io/k3s), which is also licensed under Apache 2.0.

---

> "What metal is forged cannot be unfound. Forge wisely."
