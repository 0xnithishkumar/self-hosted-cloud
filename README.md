# 🌩️ Self-Hosted Cloud

A portable, private cloud storage device built on the **Raspberry Pi Zero W** — no internet required.  
Access your files, stream media, and manage passwords entirely over a local Wi-Fi hotspot.

> **B.Tech Project** — GITAM School of Technology, Department of Computer Science & Engineering (April 2024)  
> Team: Farhad Anwari, G A Nithish Kumar, Abbas Ameen, Ananya Kashyap H  
> Guide: Mr. Zameer Ahmed Adhoni, Assistant Professor

---

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Hardware Requirements](#hardware-requirements)
- [Software Stack](#software-stack)
- [Setup Guides](#setup-guides)
- [Usage](#usage)
- [Credentials Reference](#credentials-reference)
- [Project Structure](#project-structure)

---

## Overview

Traditional cloud storage services come with privacy concerns, security risks, and ongoing costs. This project addresses all three with a self-hosted alternative:

- **Fully offline** — operates via its own Wi-Fi hotspot, no internet connection needed
- **Portable** — fits in a pocket, powered by a power bank
- **Scalable** — supports USB drives, SD cards, SSDs for expandable storage
- **Secure** — eliminates ~90% of remote attack vectors by being internet-isolated
- **Private** — no third-party access to your data

---

## Features

| Feature | Tool | Access |
|---|---|---|
| File Browser (GUI) | FileBrowser (Docker) | `pi.local:9003` |
| Wi-Fi Hotspot Management | RaspAP | `pi.local` |
| Password Manager | Django (custom) | `pi.local:9001` |
| USB Auto-mount | Bash + cron | Automatic |
| SSH Access | OpenSSH | `pi.local` |

---

## Hardware Requirements

- Raspberry Pi Zero W
- MicroSD card (≥ 4 GB)
- USB OTG adapter (for USB storage)
- Power bank or USB power source
- MicroUSB data cable (for initial setup via USB Ethernet)

---

## Software Stack

- **OS:** Raspberry Pi OS Lite (Bullseye, armhf)
- **Hotspot:** RaspAP
- **Container Runtime:** Docker CE + Docker Compose Plugin
- **File Browser:** `filebrowser/filebrowser:v2-armv6`
- **Password Manager:** Django (Python 3)
- **Automation:** Bash scripts + cron

---

## Setup Guides

There are two setup paths depending on how you connect to the Pi:

| Guide | Description |
|---|---|
| [RaspAP Setup (Wi-Fi)](docs/setup-raspap.md) | Connect Pi to an existing Wi-Fi network first, then configure hotspot |
| [USB Ethernet Setup (Wi-Fi)](docs/setup-wifi-usb.md) | Connect Pi to laptop via USB cable (no Wi-Fi needed initially) |

Both paths result in the same final state: the Pi acts as a standalone Wi-Fi hotspot serving all services.

For a quick-start using a pre-built image, see [Quick Start](docs/quick-start.md).

---

## Usage

1. Power on the Raspberry Pi
2. Wait ~60 seconds for the hotspot to start
3. Connect your device to the **`Personal Cloud`** Wi-Fi network (password: `pipipipi`)
4. Access services via browser:

| Service | URL |
|---|---|
| File Browser | http://pi.local:9003 |
| RaspAP Dashboard | http://pi.local |
| Password Manager | http://pi.local:9001 |

5. To plug in a USB drive: connect it and wait ~1 minute for auto-mount
6. To safely unmount USB before unplugging: `sudo umount /usb`
7. To shut down: `sudo shutdown -h now`

---

## Credentials Reference

> ⚠️ Change all default credentials before use in any sensitive environment.

| Service | URL | Username | Password |
|---|---|---|---|
| Wi-Fi Hotspot | — | `Personal Cloud` | `pipipipi` |
| SSH | `pi.local` | `cse056` | `cse056` |
| File Browser | `pi.local:9003` | `admin` | `admin` |
| RaspAP | `pi.local` | `admin` | `secret` |
| Password Manager | `pi.local:9001` | `admin` | `admin` |

---

## Project Structure

```
self-hosted-cloud/
├── docs/
│   ├── setup-raspap.md         # Setup via existing Wi-Fi
│   ├── setup-wifi-usb.md       # Setup via USB Ethernet
│   └── quick-start.md          # Quick start with pre-built image
├── scripts/
│   ├── runners/
│   │   ├── autousb.sh          # Auto-mount USB on detection
│   │   └── run_password_manager.sh  # Start/guard Django server
│   └── setup/
│       └── install-docker.sh   # Docker install helper
├── services/
│   ├── filebrowser/
│   │   └── README.md           # FileBrowser service notes
│   └── password-manager/
│       └── README.md           # Password manager service notes
├── .github/
│   └── ISSUE_TEMPLATE.md
├── .gitignore
└── README.md
```

---

## License

This project was developed as an academic submission. All original code and scripts are made available for educational purposes.
