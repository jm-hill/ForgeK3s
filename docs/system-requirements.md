# ForgeK3s System Requirements

ForgeK3s is designed to run on modest, accessible hardware — including VMs, small form factor systems, and single-board computers — without sacrificing functionality or security. These requirements reflect both minimal bootstrapping needs and realistic usage expectations.

---

## 🧰 Minimum Recommended Resources

These are baseline specs for a small single-node or multi-node cluster using core features only.

| Resource     | Minimum           | Recommended       |
|--------------|-------------------|-------------------|
| CPU          | 1 core             | 2+ cores           |
| Memory       | 2 GB RAM           | 4–8 GB RAM         |
| Disk Space   | 32 GB              | 64+ GB             |
| Storage Type | SSD or fast HDD    | SSD or NVMe        |
| Network      | 1 Gbps preferred   | Static IP (LAN)    |

> For basic media stacks, UI dashboards, and low-traffic automation tools, this setup is more than sufficient.

---

## 🧱 Node Recommendations

| Use Case                | Recommended Node Type              |
|-------------------------|------------------------------------|
| Control Plane           | x86 VM or SBC with SSD (NUC, Pi 4) |
| Worker Node (General)   | Pi 4B, Odroid, x86 VM              |
| Storage-Heavy Node      | VM or NUC with NFS or NVMe         |
| Experimental/ML Node    | x86 with GPU (optional)            |

Mixed-node setups are fully supported — ForgeK3s does not assume homogeneous hardware.

---

## 🔌 Network Requirements

- Local DNS or mDNS support (e.g. via Technitium or Pi-hole)
- Externally accessible IP or domain (for Cloudflare features)
- Open ports:
  - Ingress (default: 80/443)
  - Traefik dashboard (if enabled)
  - NodePort/Service-specific (if manually exposed)

---

## 🔐 DNS & Domain Assumptions

ForgeK3s is optimized for internal domain use like:

```plaintext
*.mytech.nexus
*.forgek3s.local
```

Optional Cloudflare Worker + Tunnel support exists for remote access, dynamic DNS, and proxying without port forwarding.

---

## 📦 Recommended Cluster Size

| Cluster Type        | Node Count | Description                           |
|---------------------|------------|---------------------------------------|
| Single-node         | 1          | Everything on one box (light loads)   |
| Dev Cluster         | 2–3        | Control plane + one or two workers    |
| Production Homelab  | 3–5        | Dedicated control and storage nodes   |

> Storage and monitoring components can be disabled or offloaded to lighten the load.

---

## 🧠 Planning Ahead

While ForgeK3s is minimal by design, certain components (like Keycloak, Elasticsearch, or Immich) are more demanding. Consider:
- Starting small (core + monitoring)
- Adding heavier modules incrementally
- Deploying memory/cpu limits per pod via VPA or Helm overrides

---

Want it lighter? Swap:
- Elasticsearch → Loki
- Keycloak → Authentik
- In-cluster DNS → external resolver

---

> Run ForgeK3s on what you’ve got. Scale it up if you want. It doesn’t judge.
