# ForgeK3s Modules Overview

ForgeK3s is organized into modular components, allowing users to deploy only the functionality they need. This structure helps keep overhead low, complexity manageable, and customization straightforward.

---

## 🧱 Core Module

The foundation of ForgeK3s — required for everything else to function.

**Includes:**
- K3s (Kubernetes distribution)
- Traefik (Ingress controller)
- NFS (for shared storage)
- OpenEBS Jiva (for local block storage)
- Ansible (for node bootstrap and configuration)
- Optional baseline Cloudflare integration (Tunnel, Workers)

---

## 🔐 Security Module

Handles identity, authentication, and policy enforcement.

**Includes:**
- Authelia (SSO & forward authentication)
- Keycloak (OIDC provider)
- Trivy Operator (vulnerability scanning)
- Polaris (K8s best practices advisor)
- Kyverno (policy engine)
- Pod Security Standards (restricted profile enabled)

---

## 📈 Monitoring & Observability Module

Enables visibility into cluster health, performance, and activity.

**Includes:**
- kube-prometheus-stack (Prometheus, Grafana, node exporters)
- Fluent Bit (log forwarding)
- Elasticsearch (log storage)
- Kibana (log search + visualization)
- Alertmanager (with Discord or other webhook support)

---

## 💾 Storage Module

Provides persistent volumes and S3-compatible object access.

**Includes:**
- kube-s3 (lightweight S3-compatible HTTP interface)
- Zenko (optional multi-backend object storage)
- NFS (external or internal mounts)
- OpenEBS Jiva (replicated block storage)

---

## 🖥️ UI & Interface Module

SSO-protected interfaces for cluster dashboards and internal tools.

**Includes:**
- Homepage (app launcher)
- Grafana (metrics dashboard)
- Kibana (log dashboard)
- DokuWiki (self-hosted docs)
- PrivateBin (encrypted note sharing)

---

## ⚙️ DevOps Tooling Module

Provides tools for automation, backups, and maintenance tasks.

**Includes:**
- GitOps tools (optional: ArgoCD or Flux)
- CronJobs (log exports, backups, S3 sync)
- Helmfile support for modular deployment

---

## 🧪 Experimental Module

Optional bleeding-edge tools for AI, ML, and edge workflows.

**Includes:**
- Jupyter (notebook-based compute)
- Immich (self-hosted photo/ML stack)
- Cloudflare Workers (DNS automation, CDN proxy)

---

## 🧩 Notes on Usage

- Modules are organized as Helmfiles and optional manifests.
- All modules work independently unless marked as dependent.
- You can deploy the core + monitoring stack alone, or layer in identity/security as needed.
- Experimental tools are disabled by default and only deployed if explicitly enabled.

---

> Want to keep it minimal? Stick to `core`, `security`, and `monitoring`.  
> Want it all? Enable everything and unleash the Forge. 🔨
