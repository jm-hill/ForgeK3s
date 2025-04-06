# ForgeK3s Milestones & Roadmap

This document outlines the planned development milestones for ForgeK3s. The goal is to move from an internal toolkit to a reproducible, community-ready distribution built for low-power, high-impact Kubernetes clusters.

---

## ✅ v0.1.0 – Core Release (MVP)

> “Bootstraps, runs, and explains itself.”

**Goals:**
- [x] Clear project vision and purpose
- [x] Documented architecture and modules
- [x] System requirements and usage expectations
- [ ] Modular Helmfile structure for:
  - [ ] Core (K3s, Traefik, NFS)
  - [ ] Security (Authelia, Polaris, Trivy)
  - [ ] Monitoring (Prometheus, Grafana)
  - [ ] Logging (Fluent Bit + ES)
- [ ] Optional: kube-s3 + example config
- [ ] Fully working base install with no external dependencies
- [ ] SSO-protected homepage/dashboard
- [ ] Documented install steps and module toggles

---

## 🧪 v0.2.0 – Experimental & Edge Expansion

> “Add some spice, not some pain.”

**Goals:**
- Add optional Helmfiles for:
  - [ ] Keycloak
  - [ ] Jupyter
  - [ ] Immich
- [ ] Integrate Cloudflare Workers (DNS updater, asset proxy)
- [ ] Worker examples and usage docs
- [ ] Light theming for homepage/dashboard
- [ ] Lightweight service discovery page (optional JSON API)

---

## 🧰 v0.3.0 – GitOps & Customization Toolkit

> “Build your own flavor of the Forge.”

**Goals:**
- [ ] Helmfile layering support (local overrides)
- [ ] GitOps (ArgoCD or Flux) integration example
- [ ] Bootstrap script (`forge.sh`) for new installs
- [ ] CLI-style helper tools for starting up, tearing down, and updating modules

---

## 🔒 v0.4.0 – Security-First Edition

> “No secrets left behind.”

**Goals:**
- [ ] Vaultwarden integration
- [ ] Encrypted secrets via Sealed Secrets or SOPS
- [ ] Kyverno policy presets (restricted, moderate, relaxed)
- [ ] Hardened default Helmfile values (readOnlyRoot, runAsNonRoot, etc.)

---

## 🔭 Future Milestones

- GitHub Pages-based docs site
- Logo + branding
- Community-maintained module catalog
- Edge support via KubeVirt or MicroVMs
- Snapshots/backups using native tools
- Airgapped bootstrap kit

---

## 📌 Development Priorities

We prioritize:
- Stability and simplicity
- Performance on low-spec gear
- Clarity in documentation
- Modularity in design

We avoid:
- Unnecessary complexity
- Heavy default components
- Enterprise overhead for homelab-scale needs

---

> The Forge never stops — it evolves.
