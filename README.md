## Advanced Multi‑Type Data Center for Big Data Development

This repository contains architecture artifacts and simple 3D concept models for an enterprise‑class, multi‑site data center spanning enterprise (on‑prem), colocation, cloud, and edge. It emphasizes big data/AI workloads, high availability, energy efficiency, and open‑source managed platforms.

### What’s included
- **2D diagrams (Mermaid)**: physical layouts, interconnection topology, system/application/security stacks, network spine‑leaf, energy optimization.
- **3D concept models (OpenSCAD)**: campus facility and edge pod/micro‑DC.
- **How‑to**: instructions to render diagrams and models.

### Repository layout
- **Physical design**
  - `design/diagrams/physical/site-topology.mmd` – Multi‑site topology (enterprise ↔ colo ↔ DR ↔ cloud ↔ edge)
  - `design/diagrams/physical/facility-zoning.mmd` – Building zoning: server rooms, power/cooling, SOC/NOC, storage vaults, edge pod staging
- **System & energy**
  - `design/diagrams/system/system-architecture.mmd` – System‑level architecture, redundancy, security, PUE/WUE telemetry
  - `design/diagrams/energy/energy-optimization.mmd` – Sensors → analytics → actuators (cooling, DVFS, scheduling)
- **Applications & platform**
  - `design/diagrams/application/application-architecture.mmd` – Ingestion → storage → processing → AI/ML → ops
  - `design/diagrams/managed/managed-platform.mmd` – Managed platform UI/workflows, hybrid/multi‑cloud control plane
- **Network**
  - `design/diagrams/network/spine-leaf.mmd` – EVPN/VXLAN spine‑leaf, MLAG/VPC, dual‑homed servers
- **3D models (OpenSCAD)**
  - `design/models/campus.scad` – Enterprise campus with white space, support plant, solar/battery
  - `design/models/edge_pod.scad` – Self‑contained edge/micro‑DC pod

---

### View and export the Mermaid diagrams
You can open `.mmd` files directly in editors that support Mermaid (e.g., VS Code with the “Markdown Preview Mermaid Support” extension), or render them via the Mermaid CLI.

- Install Node.js and Mermaid CLI (one‑time):
```bash
npm install -g @mermaid-js/mermaid-cli
```
- Render a single diagram to SVG or PNG:
```bash
mmdc -i design/diagrams/physical/site-topology.mmd -o design/diagrams/physical/site-topology.svg
mmdc -i design/diagrams/physical/site-topology.mmd -o design/diagrams/physical/site-topology.png
```
- Render all diagrams (bash):
```bash
shopt -s globstar nullglob
for f in design/diagrams/**/*.mmd; do
  mmdc -i "$f" -o "${f%.mmd}.svg" -b transparent || exit 1
done
```

Tip: Use SVG for scalable documents and set `-b transparent` for clean embedding.

---

### Render the OpenSCAD 3D models
You can open the `.scad` files in the OpenSCAD GUI for interactive viewing, or export via CLI.

- Install OpenSCAD (Linux example):
```bash
sudo apt-get update && sudo apt-get install -y openscad
```
- Open interactively:
```bash
openscad design/models/campus.scad
openscad design/models/edge_pod.scad
```
- Export mesh (STL) or image (PNG) via CLI:
```bash
# STL exports
openscad -o design/models/campus.stl design/models/campus.scad
openscad -o design/models/edge_pod.stl design/models/edge_pod.scad

# PNG exports (set image size and auto-fit)
openscad -o design/models/campus.png --imgsize=1920,1080 --viewall --autocenter design/models/campus.scad
openscad -o design/models/edge_pod.png --imgsize=1920,1080 --viewall --autocenter design/models/edge_pod.scad
```

Notes:
- The models are conceptual (scale and positions approximate) to communicate zoning, density, and adjacencies.
- Use the GUI to adjust camera/view and export high‑resolution images for presentations.

---

### How the artifacts map to the design brief
- **A. Visual and Physical Design**: `site-topology.mmd`, `facility-zoning.mmd`, `campus.scad`, `edge_pod.scad`
  - Multi‑site hierarchy, security perimeters, cages/zones, power/cooling, renewable integration, airflow/containment.
- **B. System Architecture**: `system-architecture.mmd`, `spine-leaf.mmd`
  - Compute/storage tiers, security stack, redundancy/failover, segmentation, EVPN/VXLAN, PUE/WUE analytics.
- **C. Application Architecture**: `application-architecture.mmd`
  - Ingestion (Kafka/NiFi/Fluentd/Sqoop), storage (HDFS/HBase/Cassandra/MinIO), processing (Spark/Flink/Trino), ML/AI, CI/CD, observability.
- **D. Managed Platform (Open Source)**: `managed-platform.mmd`
  - OpenStack/Kubernetes/Rancher, Terraform/Ansible, Prometheus/Grafana/ELK/Jaeger, Keycloak/Vault/Calico/Wazuh, hybrid/multi‑cloud workflows.
- **E. Energy Optimization**: `energy-optimization.mmd`
  - Sensor ingestion → modeling → actuators (VFD/fans, setpoints, DVFS, workload placement, storage spin‑down), carbon/PUE dashboards.

---

### Next steps (optional)
- Add site‑specific dimensions, rack counts, and thermal/power budgets to the 3D models.
- Extend diagrams with DR runbooks and compliance evidence flows.
- Generate SVG/PNG artifacts and include them in documents or slide decks.
