# IDEAS.md: content backlog

Post ideas for blog.kubernerdes.com. Not published by Hugo (lives outside `content/`).
Most source material is in [homelab.kubernerdes.com](https://github.com/cloudxabide/homelab.kubernerdes.com).

Status: `idea` → `outline` → `draft` → `published`

## Series: Leaving VMware

| # | Working title | Status | Notes / source material |
|---|---|---|---|
| 1 | The migration shell game: 4 VMware nodes → SUSE Virtualization | idea | Drain one node, install Harvester on it, move VMs, repeat. Minimum node count to start, quorum/witness early on, VM Import Controller vs export/import. |
| 2 | Storage domains by hardware class (gen10 vs gen13) | idea | `DeepDive/Storage_Domains.md`: gen13 is the default, gen10 only on purpose. Default-class ordering fix, monitoring pinned to gen10 (`gen10-3r` + nodeSelector), backing images need a storage domain. |
| 3 | Rep1 storage for hosts without fast enough networking | idea | Pairs with #2. gen10 USB-C Satechi 2.5G NICs run at 1G. Open with a clear risk box: a dead node or disk means that data is gone. |
| 4 | Backups: local NFS vs on-prem S3 vs cloud S3 | idea | `backup_vm.sh` (cold libvirt backups to TrueNAS NFS), Harvester backup target on TrueNAS, cloud S3 comparison. |

## Series: Homelab from bare metal

| # | Working title | Status | Notes / source material |
|---|---|---|---|
| 5 | Building the admin node: DNS, DHCP, TFTP, iPXE | idea | nuc-00; per-environment dhcpd includes; iPXE tree (env → version → node). |
| 6 | One codebase, three environments (Community / Prime / Enclave) | idea | `Scripts/env.sh` + `env.d/`, everything driven by one variable. |
| 7 | The gen10 NUC e1000e NIC hang (and automating the workaround) | idea | Short and searchable. |
| 8 | Cabling switches by NIC speed | idea | NICGIGA vs MikroTik port maps, storage VLAN 128. `Network_Devices.md`. |
| 9 | Diagrams as code | idea | `Diagram/`: Python renders homelab and Kubernetes views from `inventory.yaml`. |

## Series: Running the SUSE stack

| # | Working title | Status | Notes / source material |
|---|---|---|---|
| 10 | Harvester load balancers for Rancher-provisioned clusters | idea | `DeepDive/Load_Balancer-Harvester.md`: IP pools, listeners, label selectors, health checks. |
| 11 | Upgrading Harvester, RKE2, and Rancher Manager | idea | `DeepDive/Upgrades.md`, including the real CDI importer OOM incident and fix. |
| 12 | Let's Encrypt everywhere with certbot + Route 53 DNS-01 | idea | Harvester, Rancher, Observability. Ordering problems: install the cert last, switch the kubeconfig to the hostname after. |
| 13 | Hybrid Rancher: Rancher Manager in AWS, workloads at home | idea | `OpenTofu/aws`, `Scripts/awsctl build`, Tailscale subnet routers, VPC CIDR vs home VLAN overlap. |
| 14 | Air-gapped installs with Hauler | idea | `DeepDive/Airgap_Overview.md`; the Enclave environment's end goal. |

## Series: AI at home (ExMachina)

Source: [ExMachina](https://github.com/cloudxabide/ExMachina)

| # | Working title | Status | Notes / source material |
|---|---|---|---|
| 21 | `ollamactl` and `vllmctl`: one-command local inference | idea | `bin/ollamactl` (Ollama + Open WebUI in one container: start/stop, update image, update models) vs `bin/vllmctl` (vLLM on DGX Spark / RTX cards). vllmctl angles: GPU profile auto-detected from `nvidia-smi` VRAM (small/medium/large) gates the model catalog, per-model `vllm serve` flags, optional LiteLLM proxy, keeping `HF_TOKEN` off the `docker run` command line. Shared `self-update` with sha256 check, and the bug where `cp` over a running bash script corrupted it (bash reads scripts incrementally; fix: download beside it, then `mv`). Could split: when to use Ollama vs vLLM / the self-update bug as its own short post. |
| 22 | A model supply chain for the homelab: provenance, deployment, benchmarks | idea | Framing: treat model weights like software, so you know where they came from, can trust them, can deploy them, and can measure them. **Deploy**: the `vllmctl` catalog (short name → HF ID, GPU-size gating, per-model flags) is the starting point. **Benchmark**: already built on asus-03 (`Asus-03_Overview.md`): nightly LM-Eval Harness (MMLU, ARC-Easy, GSM8K) against the live vLLM endpoint, plus Prometheus/Grafana for TTFT and tokens/s; scores land in MLflow. **Provenance**: not built yet. Ideas: pin HF repo + commit revision, record sha256 of the weights, license and model card; one local weights store feeding spark-e, asus-03 and wheatley instead of each pulling from HF; check out OCI packaging for models and model signing; Hauler to carry models into the Enclave/air-gap environment. Hook from `Planning.md`: "MLOps for *what workflow exactly*?" The answer here is supply chain, not training. **Before/after (the narrative core)**: today `vllmctl start` runs `vllm serve <HF ID>` against `~/.cache/huggingface` with `HF_TOKEN`, no revision pinned, so the model follows whatever is newest on HF; `vllmctl update` only refreshes the container image. With OCI artifacts in Harbor (community) / SUSE Private Registry (prime, enclave): pull by digest + verify signature into `/models/<name>/`, spark-e needs no `HF_TOKEN` or internet; `vllm serve /models/<name>` plus `--served-model-name` so clients (LiteLLM, Hermes) see the same name; updates become deliberate (import, push, sign, pull new digest, restart) and rollback is the previous digest. `vllmctl` changes: catalog maps short name → digest-pinned registry ref; `pull` step with signature check; `update-models` like `ollamactl`'s. HF import (pin, checksum, push, sign) happens once on an internet-connected host. Pitch line: "my DGX was quietly following the newest upload on Hugging Face; now it runs exactly the version I approved." Depends on: Harbor / SUSE Private Registry host (homelab `PLAN.md`). Likely a 2–3 part series once the provenance piece exists. |

## Standalone

| # | Working title | Status | Notes / source material |
|---|---|---|---|
| 15 | "Distroless isn't immune" | idea | NeuVector demos (`chell-test`, `wheatley`): `kubectl debug` still gets a foothold, runtime enforcement catches it. Combines the three security DeepDives. |
| 16 | SUSE Observability + AI assistant/MCP server | idea | Script 21 (O11Y_AI). |
| 17 | GitOps with Fleet, explained with podinfo | idea | `DeepDive/GitOps_Fleet_Overview.md`. |
| 18 | Patching the homelab with Ansible | idea | `Ansible/patch.yml`, `ssh_keys.yml` key rotation, sudo allow-list user. |
| 19 | Keeping secrets out of the repo | idea | `~/.bashrc.d` + `~/.config/<concern>/creds`; backups that pull only essential config. |
| 20 | Building a homelab with Claude as a co-pilot | idea | Last pre-AI build, then Claude widened what it covers. Possible opener for everything else. |
