# PiCoreSMP-Infra

**Hybrid ARM64 & Cloud-Edge Linux Infrastructure for Cross-Play Minecraft Hosting**

PiCoreSMP-Infra is an educational systems administration and infrastructure engineering project exploring a hybrid Minecraft hosting architecture using ARM64 single-board computers and remote x86-64 cloud infrastructure.

The project aims to develop a cross-play Minecraft environment capable of supporting Java and Bedrock players while addressing the memory, storage, networking, and processing limitations of low-power hardware.

> **Project status: Planning and early development.** The architecture described below represents the intended design. Full deployment and performance validation are still pending.

## Architecture Overview

The proposed infrastructure consists of two Linux nodes connected through an encrypted private network.

```text
[ Java & Bedrock Players ]
           |
           v
[ Cloud Edge Node - Ubuntu x86_64 ]
  - Velocity Proxy
  - Geyser + Floodgate
  - Additional server services
  - Planned database services
           |
           | WireGuard / Tailscale
           |
           v
[ Home Node - Orange Pi 4 Pro ]
  - Allwinner A733
  - 4 GB RAM
  - Planned Purpur 26.3 host
  - Planned SSD-based active storage
  - Planned HDD backup system
```

## Technical Design

### 1. Memory Management
Investigating JVM G1GC tuning, memory allocation, and compressed ZRAM swap to manage the limitations of a 4 GB ARM64 system.

### 2. Storage Architecture
Planning to separate active Minecraft region-file operations onto USB 3.0 SSD storage while using a secondary HDD for scheduled backups, synchronization, and SHA-256 integrity verification.

### 3. Cross-Play and Security
Planning integration of GeyserMC, Floodgate, LuckPerms, and AuthMe for cross-platform connectivity and server administration.

### 4. World Optimization
The existing PiCoreSMP world contains approximately 1,260 Anvil region files, occupying around 3.76 GB. The project intends to use pre-generated terrain to reduce the need for real-time terrain generation.

## Development Roadmap

- [x] Establish the PiCoreSMP project and existing Minecraft world.
- [x] Develop initial ARM64 JVM startup configuration.
- [ ] Successfully boot and configure the Orange Pi 4 Pro.
- [ ] Deploy the Minecraft server on ARM64.
- [ ] Establish secure connectivity with a cloud node.
- [ ] Implement automated backups and integrity checks.
- [ ] Configure cross-play networking.
- [ ] Conduct load, reliability, and performance testing.

## Project Goals

The long-term objective is to develop a reproducible, resource-efficient hybrid infrastructure capable of hosting approximately 20 concurrent Java and Bedrock players.

All performance targets remain unverified until deployment and testing are completed.
