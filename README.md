# PiCoreSMP-Infra — Hybrid ARM64 & Cloud-Edge Minecraft Infrastructure

An educational systems administration and infrastructure repository documenting the deployment, optimization, and hybrid networking of **PiCoreSMP**, a cross-play Minecraft server running on an **Orange Pi 4 Pro (ARM64)** paired with a remote Linux edge node.

## Architecture Overview

To overcome single-board memory limits (4 GB RAM) and residential CGNAT/IP exposure while supporting ~20 concurrent Java and Bedrock players, the stack is split across two Linux nodes linked via an encrypted WireGuard/Tailscale mesh:

```text
[ Java & Bedrock Players ]
           │
           ▼
┌─────────────────────────────────────────┐
│   Cloud Edge Node (Ubuntu Linux x86_64) │
│  • Velocity Proxy + Geyser + Floodgate  │
│  • Nether, End & Resource Dimensions    │
│  • MariaDB (Cross-server inventory sync)│
└──────────────────┬──────────────────────┘
                   │ WireGuard / Tailscale VPN
                   ▼
┌─────────────────────────────────────────┐
│   Home Bare-Metal Node (Orange Pi 4 Pro)│
│  • Allwinner A733 (ARM64) | 4 GB RAM    │
│  • Purpur 26.3 (9000x9000 Overworld)    │
│  • 128 GB USB 3.0 SATA SSD (Live I/O)   │
│  • 2 TB USB 2.0 HDD (Automated Backups) │
└─────────────────────────────────────────┘
```

## Key Technical Implementations

* **Memory & Garbage Collection Tuning:** Configured G1GC flags (`-Xmx2350M`) alongside `zstd`-compressed ZRAM swap on Debian/Ubuntu ARM64 to prevent Out-Of-Memory (OOM) kills under multiplayer load.
* **Storage I/O Isolation:** Separated active `.mca` region-file reads/writes onto a UASP-enabled USB 3.0 SATA SSD (`noatime` mount) while offloading scheduled `rsync` snapshots and SHA-256 integrity checks to a secondary USB 2.0 HDD.
* **Cross-Play & Security:** Integrated GeyserMC and Floodgate for Bedrock-to-Java protocol translation alongside LuckPerms role-based access control and AuthMe authentication.
* **Pre-Generated World Optimization:** Pre-generated a 9,000 × 9,000 Overworld (~3.76 GB across 1,260 region files) using Chunky to eliminate on-the-fly terrain generation bottlenecks on ARM cores.
