# Resume Update Plan — Kubernetes Control Plane Highlight

**Objective:** Strengthen Kubernetes control plane signal across all sections of `resume-primary.tex`.

---

## Overview of Changes

| # | Section | Line | What changes | Why |
|---|---------|------|-------------|-----|
| 1 | Header tagline | 167 | Add "Control Plane Engineering" to tagline | First thing a recruiter reads; sets the tone immediately |
| 2 | Primary Skills — Runtimes | 194 | Add `controller-runtime` next to Kubebuilder | Kubebuilder alone hides framework-level work; controller-runtime is the ATS keyword |
| 3 | Primary Skills — Technologies | 199 | Add `Custom Controllers`, `Admission Webhooks`, `CRDs` | Canonical control plane extension keywords used in JDs and ATS systems |
| 4 | ~~IBM Cloud — bullet 1~~ | 219 | **No change** — keep as-is | Already reads well |
| 5 | ~~IBM Cloud — bullet 2~~ | 221 | **No change** — keep as-is | Already reads well |
| 6 | IBM Cloud — bullet 3 | 223 | Rewrite: vendor-agnostic framing, name Dell/Lenovo/SMC, surface IPMI & Redfish | Undersells multi-vendor protocol depth; "Dell GPU" is too narrow |
| 6b | IBM Cloud — NEW bullet | after 223 | Add block storage on bare metal bullet: regional/zonal control plane coordination | New achievement not currently in resume |
| 7 | IBM Cloud — Skills line | 228 | Add `Custom Controllers`, `Admission Webhooks`, `BMC`, `IPMI`, `Redfish`, `SmartNIC` | ATS keyword coverage for hardware + control plane work |
| 8 | SAP — Operator bullet | 245 | Rename to "Kubernetes Operator (Control Plane Extension)"; mention CRDs and reconcile loops | Operator work is control plane work but described in product terms, not infrastructure terms |
| 9 | SAP — Webhooks bullet | 247 | Call out "mutating and validating admission webhooks" and "kube-apiserver admission layer" | Currently says "migration and validation webhooks" — ambiguous |
| 10 | SAP — Skills line | 253 | Add `controller-runtime`, `Custom CRDs`, `Admission Webhooks` | Mirrors IBM Cloud skills line for consistent signaling |

---

## Detailed Change Proposals

### 1 · Header Tagline (line 167)

**Current:**
```
Cloud Infrastructure Engineer | Kubernetes | Distributed Systems
```

**Proposed:**
```
Cloud Infrastructure Engineer | Kubernetes Control Plane | Distributed Systems
```

> Small but high-impact change. "Kubernetes Control Plane" is a more specific and senior signal than "Kubernetes" alone, and it immediately anchors the rest of the resume.

---

### 2 · Primary Skills — Runtimes & Frameworks (line 194)

**Current:**
```
Kubebuilder, Nodejs, Express, Vuejs
```

**Proposed:**
```
Kubebuilder, controller-runtime, Nodejs, Express, Vuejs
```

> `controller-runtime` is the underlying library that powers all Kubernetes operators and is a distinct ATS keyword. Many JDs list it separately from Kubebuilder.

---

### 3 · Primary Skills — Technologies (line 199)

**Current:**
```
Kubernetes, Distributed Systems, Docker, Terraform, Argo Workflows, Helm, Jenkins, AWS
```

**Proposed:**
```
Kubernetes, Custom Controllers, Admission Webhooks, CRDs, Distributed Systems, Docker, Terraform, Argo Workflows, Helm, Jenkins, AWS
```

> These three terms are the canonical Kubernetes control plane extension keywords that appear in senior platform/infra engineer JDs and pass ATS filters.

---

### 4 · IBM Cloud — Bullet 1 (line 219) — NO CHANGE

Keeping as-is. Already reads well.

---

### 5 · IBM Cloud — Bullet 2 (line 221) — NO CHANGE

Keeping as-is. Already reads well.

---

### 6 · IBM Cloud — Multi-Vendor Bare Metal Bullet (line 223)

**Current:**
```
Expanded multi-vendor bare metal support: Integrated Dell GPU-based systems using BMC-driven
lifecycle management, automating BIOS configuration and enforcing deterministic boot sequencing.
```

**Proposed:**
```
Engineered vendor-agnostic bare metal lifecycle management across Dell, Lenovo, and SMC: Built
custom Kubernetes controllers with declarative reconciliation loops to drive IPMI and Redfish
protocol interactions across vendors, automating BIOS configuration, boot sequencing, and
power control through desired-state control loops.
```

> Leads with the outcome and names all three vendors upfront. IPMI and Redfish appear in the
> bullet body for context; they are also added explicitly to the skills line below (change 7).

---

### 6b · IBM Cloud — Block Storage on Bare Metal (NEW bullet, after line 223)

**Current:** *(bullet does not exist)*

**Proposed (new bullet to add):**
```
Led control plane development for block storage support on bare metal: Drove end-to-end
development spanning API handlers and multiple controllers across regional and zonal components,
delivering block storage availability to bare metal instances with consistent storage attachment
across availability zones.
```

> References the breadth of the work (API handlers + multiple controllers, regional + zonal) without
> naming individual components, which would bloat the bullet. The scope is clear from the
> regional/zonal framing alone.

---

### 7 · IBM Cloud — Skills Line (line 228)

**Current:**
```
Golang, Kubernetes, Distributed Systems, Control Plane Design, IAM, Bare Metal Provisioning, BMC/IPMI
```

**Proposed:**
```
Golang, Kubernetes, Custom Controllers, Admission Webhooks, Distributed Systems, Control Plane Design, IAM, Bare Metal Provisioning, BMC, IPMI, Redfish, SmartNIC
```

---

### 8 · SAP — Operator Bullet (line 245)

**Current:**
```
Performance Test Lifecycle Operator in Golang: Developed an operator that orchestrates the entire
lifecycle of performance tests, including script creation, generating load, querying metrics and
analysis...
```

**Proposed:**
```
Kubernetes Operator (Control Plane Extension) for Performance Test Lifecycle: Built a
Kubebuilder-based operator extending the Kubernetes control plane with custom CRDs and
reconciliation loops to orchestrate the full lifecycle of performance tests — script creation,
load generation, metrics querying, and analysis — enhancing test execution speed and accuracy.
```

> The operator IS control plane work but is currently described in product/business language. Reframing around CRDs and reconciliation loops makes the infrastructure depth visible.

---

### 9 · SAP — System Availability / Webhooks Bullet (line 247)

**Current:**
```
Boosted System Availability from 80% to 98%: Implemented migration and validation webhooks to
ensure backward compatibility and enhance validation, drastically improving system uptime and
reliability.
```

**Proposed:**
```
Boosted System Availability from 80% to 98%: Implemented Kubernetes mutating and validating
admission webhooks to enforce backward compatibility and schema validation at the kube-apiserver
admission layer, drastically improving system uptime and reliability.
```

> "Migration and validation webhooks" is ambiguous — could be anything. Naming the Kubernetes webhook types precisely removes ambiguity and adds strong control plane signal.

---

### 10 · SAP — Skills Line (line 253)

**Current:**
```
Golang, Go Templating, Kubebuilder, Kubernetes, Docker, Helm Charts, Argo Workflows, K6, Jmeter, Performance Engineering
```

**Proposed:**
```
Golang, Go Templating, Kubebuilder, controller-runtime, Custom CRDs, Admission Webhooks, Kubernetes, Docker, Helm Charts, Argo Workflows, K6, Jmeter, Performance Engineering
```

---

## What We're NOT Changing

- **IBM Cloud bullets 1 & 2** — already well-written; no changes
- **Cloudfoundry / Terraform section** — unrelated to control plane; touching it would dilute the signal
- **On-prem migration section** — Node.js / CI-CD work; no natural control plane angle
- **AI Infrastructure section** — Kubernetes cluster hardening is adjacent but the work is ops/security, not control plane extension; leaving it as-is avoids overclaiming
- **Education & Awards** — the CKA cert already validates control plane knowledge; no change needed

---

## Scope

- **IBM Cloud** — bullet 3 rewrite + skills line only (bullets 1 & 2 kept as-is)
- **SAP** — operator bullet, webhooks bullet, and skills line
