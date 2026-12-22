<p align="center">
  <img src="docs/images/mac_forensics_banner.png" alt="HJ MAC FORENSICS Banner" width="100%" />
</p>

# HJ MAC FORENSICS (MACSHIELD Forensics & Guard)

[![macOS](https://img.shields.io/badge/macOS-Apple%20Silicon%20(M1--M4)%20%26%20Intel-0A84FF.svg)](#download--installation-process)
[![Distribution](https://img.shields.io/badge/Distribution-Closed--Source%20DMG%20Installer-2EA043.svg)](#download--installation-process)
[![Offline](https://img.shields.io/badge/Mode-100%25%20Offline%20%7C%20Zero%20API%20Keys-FF9F0A.svg)](#forensic-methods--principles)
[![Theme](https://img.shields.io/badge/Theme-Pure%20Black%20Dark%20%26%20Light%20%7C%20EN%20%2F%20%E0%A4%B9%E0%A4%BF%E0%A4%A8%E0%A5%8D%E0%A4%A6%E0%A5%80-000000.svg)](#step-by-step-usage-guide)

**HJ MAC FORENSICS (MACSHIELD Forensics & Guard)** is a standalone, 100% offline **macOS Digital Forensics & Incident Response (DFIR)**, **Deleted File Recovery**, **Browser & Application Usage Auditing**, **Hardware/Asset Profiling**, and **Real-Time Security Workbench**.

> **Distribution Notice:** This repository provides the **pre-compiled, closed-source installer package** (`HJ_MAC_FORENSICS_AppleSilicon_Universal.dmg`) ready to install and run. Source files are intentionally excluded.

---

## Table of Contents

1. [Download & Installation Process](#download--installation-process)
2. [Full Disk Access Setup (Recommended)](#granting-full-disk-access-recommended)
3. [System Architecture Overview](#system-architecture-overview)
4. [Complete Features & Capabilities](#complete-features--capabilities)
5. [Step-by-Step Usage Guide (Toolbar, Context Menu & Recovery)](#step-by-step-usage-guide)
6. [All 12 Workbench Tabs & Usages](#all-12-workbench-tabs--usages)
7. [Report Generation, In-App Viewer, Importer & DFIR Exports](#report-generation-in-app-viewer-importer--dfir-exports)
8. [Forensic Methods & Read-Only Integrity Principles](#forensic-methods--principles)

---

## Download & Installation Process

### Platform Availability

| Platform | Package / Status | Notes |
| :--- | :--- | :--- |
| **macOS (Apple Silicon M1/M2/M3/M4 & Intel `x86_64`)** | **[`HJ_MAC_FORENSICS_AppleSilicon_Universal.dmg`](HJ_MAC_FORENSICS_AppleSilicon_Universal.dmg)** | **Available Now** — Closed-source Universal native `.app` bundle inside `.dmg` |
| **Windows (`.exe`)** | *Not compiled in current release* | Requires native Windows build environment |
| **Linux** | *Not compiled in current release* | Native forensic engines target Apple macOS frameworks (`APFS`, `TCC`, `Unified Logs`, `libproc`, `CommonCrypto`) |
| **Android / iOS Phone App** | *Not packaged in current release* | Authorized iPhone/iPad local backup forensics is built directly into the macOS desktop application |

### Option A — 1-Line Terminal Auto-Install (Fastest & Zero Gatekeeper Warnings)

Paste this single command into **Terminal** on macOS (Apple Silicon M1–M4 or Intel). It downloads the latest Universal DMG, installs `MAC FORENSICS.app` into `/Applications`, clears macOS quarantine flags automatically, creates `~/.local/bin/mac-forensics`, and launches the app:

```bash
curl -fsSL https://raw.githubusercontent.com/HimanshuJangid555/MAC-FORENSIC/main/install.sh | bash
```

### Option B — Visual DMG Installer (Drag & Drop or One-Click Script)

1. Download **[`HJ_MAC_FORENSICS_AppleSilicon_Universal.dmg`](https://github.com/HimanshuJangid555/MAC-FORENSIC/releases/latest)** (from **Releases**) or directly from [`HJ_MAC_FORENSICS_AppleSilicon_Universal.dmg`](HJ_MAC_FORENSICS_AppleSilicon_Universal.dmg).
2. Double-click the downloaded `.dmg` file to mount the **HJ MAC FORENSICS** installer volume.
3. Either:
   - **Double-click `Install & Launch MAC FORENSICS.command`** inside the DMG (automatically installs to `/Applications`, fixes Gatekeeper quarantine, and launches the app), **OR**
   - Drag **`MAC FORENSICS.app`** onto **`Applications`** (on first launch, **Right-Click `MAC FORENSICS.app` → Open → Open** once).

---

## Granting Full Disk Access (Recommended)

macOS **TCC (Transparency, Consent, and Control)** restricts access to private system databases unless granted by the user. Unreadable artifacts are explicitly logged as **Restricted / Skipped** — never faked.

1. Click **`Full Disk Access Settings`** in the app toolbar (or open **System Settings → Privacy & Security → Full Disk Access**).
2. Add and toggle ON **`MAC FORENSICS.app`**.
3. Re-run any scan to unlock:
   - **Safari** `History.db` & `Downloads.plist`
   - **Screen Time (`knowledgeC.db`)** per-app start, end, and exact session durations
   - **TCC Privacy Permissions (`TCC.db`)**
   - **Deleted items in `~/.Trash`**
   - **Messages (`chat.db`)**, **Apple Mail**, and **`.fseventsd`**

---

## System Architecture Overview

<p align="center">
  <img src="docs/images/architecture_workflow.png" alt="MAC FORENSICS Architecture and Workflow" width="100%" />
</p>

- **Native macOS Host:** Swift Universal Binary (`arm64` + `x86_64`) using `Cocoa` + `WKWebView` + `NSSavePanel` save dialogs and Pure Black startup.
- **High-Speed Forensic Core:** Compiled Universal C engine powered by Apple `CommonCrypto` (SHA-256), `libproc` live PID/PPID process snapshots, `Mach-O` header classification, `lstat()` timestamps, and `listxattr()` attributes.
- **12-Stage DFIR Engine & Vault:** Compiled offline examination engines backed by SQLite (`?mode=ro` snapshot queries + `chmod 0444` read-only Case Vault acquisition).

---

## Complete Features & Capabilities

<p align="center">
  <img src="docs/images/features_overview.png" alt="MAC FORENSICS Features Overview" width="100%" />
</p>

- **Zero Pre-Loaded Data:** Opens clean on every Mac; results appear strictly from your live examination.
- **Pure Black Dark Mode (`#000000`) & macOS Light Mode:** Toggle between true black OLED theme and crisp Light theme anytime, plus **English / हिन्दी** UI language selector.
- **Deleted Files (`✕` Red Cross) & Safe Recovery:** Scans `~/.Trash`, `/Volumes/*/.Trashes`, `$RECYCLE.BIN`, broken symlinks, and unfinished/temp recovery traces (`~$`, `.crdownload`, `.part`, `.swp`). Displays deleted items with a bold **Red Cross (`✕ DELETED`)** badge and provides one-click **Recover** (single file) and **Recover All Deleted Files to Folder...** with pre/post SHA-256 verification.
- **Hidden Files Highlighted in Light Grey:** Detects dotfiles (`.env`, `.zsh_history`, etc.) and macOS `UF_HIDDEN` flags and displays them cleanly in **Light Grey (`#9ca3af`)** with a `HIDDEN` badge.
- **Universal Every-File-Type In-App Viewer:** Open and inspect **Images** (`.png`, `.jpg`, `.gif`, `.webp`, `.svg`), **PDFs** (embedded viewer), **Audio/Video** players, **SQLite DBs** (`?mode=ro` tables & rows), **Binary/XML Plists**, **ZIP Archives**, **Text/Code Logs**, and **Hex + ASCII Binary Dumps**.
- **Complete Browser & App Usage Forensics:** Inspects **Safari, Chrome, Brave, Edge, Arc, and Firefox** (searchable history, downloads, bookmarks, cookies metadata, high-privilege extensions) plus every installed System/User app with Spotlight `Last Used UTC`, launch count, Screen Time session durations, and live running elapsed times.
- **Examiner Evidence Marking (`★`) & Report Importer:** Mark any finding, file, deleted item, app, or URL with a custom tag (*Key Evidence / Malicious / Suspicious / Exfiltration / Persistence*) & note so it automatically exports inside **all** generated reports. Open saved reports **directly inside the app** or import `.json` / `.html` / Case `.zip` / AXIOM manifest / `.jsonl` files back into the workbench.

---

## Step-by-Step Usage Guide

<p align="center">
  <img src="docs/images/howto_usage_guide.png" alt="How to Use MAC FORENSICS" width="100%" />
</p>

### Top Examination Toolbar
1. **`1. Quick Scan`** — Fast 12-stage audit across hardware, assets, privacy, APFS, persistence, logs, network, browsers, apps, ecosystem, anti-forensics, and user directories (`~/Downloads`, `~/Desktop`, `~/.Trash`, `/Users/Shared`, `/tmp`) with live `0–100%` progress.
2. **`2. Full Deep Audit`** — Deep scan (up to 5,000 files) with full hashing, ZIP/Mach-O/script inspection, duplicate SHA-256 clustering, and quarantine provenance.
3. **`3. Deep Recovery & Carve`** — Heavy recovery scan (up to 8,000 files) targeting Trash, external `.Trashes`, `$RECYCLE.BIN`, temp recovery files, documents/pictures, and external volumes.
4. **`4. Threat Hunt Audit`** — Intensive inspection of `LaunchAgents`/`LaunchDaemons`, `/Applications`, `~/Downloads`, `/tmp`, Unified Logs (60-minute window), running processes, and anti-forensics indicators.
5. **`5. Scan Folder...`** — Choose any custom directory or external USB drive via Finder (with optional incremental SQLite checkpoints).
6. **`6. Rapid Artifact Pack`** — Instant collection of critical macOS triage artifacts exported to `CSV`, `TSV`, and `JSON`.
7. **`7. Live Watch (15s)`** — Real-time 15-second watch for new process spawns, persistence changes, `/Volumes` mounts, and rapid file modification/ransomware bursts.
8. **`Import Report...` / `Full Disk Access Settings` / `Asset Audit HTML` / `Reports & Export`** — Import saved reports, open macOS FDA preferences, export a Belarc-style offline Asset Audit HTML, or jump straight to Reports.

### Hover & Right-Click Actions
- **Hover** over any row to view its quick-info metadata popover.
- **Right-Click** any row for: **Open / Inspect File In-App**, **Reveal in Finder (Go to Path)**, **Open in macOS Default App**, **★ Mark for Report**, **♻ Recover Copy Safely...**, **Acquire to Case Vault (`chmod 0444`, SHA-256 + SHA-512)**, or **Copy Full Path**.
- Press **`Cmd+K`** anytime to run **Global Search** across all collected artifacts.

---

## All 12 Workbench Tabs & Usages

| Tab | What It Shows & How to Use It |
| :--- | :--- |
| **1. Overview & Coverage** | Security & Device Health KPIs, Marked Evidence summary, 12-Domain **Evidence Coverage Map**, Correlated Findings, and macOS TCC Access Limitations |
| **2. Cases & Evidence Vault** | Create cases using templates (*General Triage*, *Malware Investigation*, *Insider Data Theft*, *Suspicious Application*, *Device Compromise*), vault read-only copies (`chmod 0444`), verify SHA-256 hashes, log notes, inspect Chain of Custody, and export Case `.zip` |
| **3. Reports & Export** | Import external reports, manage **Marked Evidence**, run **Report Quality Checker**, click **Open Report Inside App**, print/save PDF, or download any of the 12 DFIR export formats |
| **4. Browsers & App Usage** | Per-browser coverage badges, live running GUI app durations, `knowledgeC.db` Screen Time sessions, filterable Installed Applications table, searchable multi-browser History/Downloads/Bookmarks/Cookies/Extensions, and USB/Bluetooth device inventory |
| **5. Hardware, Assets & Privacy** | Logic board ID, BootROM/BIOS, CPU, RAM, physical drive serials, local/admin accounts, software install history, pending macOS updates, **Export Asset HTML**, and SIP / FileVault / Gatekeeper / Firewall / TCC permissions |
| **6. Files, APFS & Carving** | Targeted folder scanner, APFS containers/snapshots/volumes, Flagged Files, **Deleted Files (`✕` Red Cross) + Recover controls**, **Hidden Files (Light Grey)**, file search filter, Quarantined downloads, Disk Image Carver (`.dd`/`.raw`/`.img`/`.dmg` + keyword search), and Photo/PDF EXIF extractor |
| **7. System Logs & Tampering** | Anti-Forensics indicators (cleared histories, wiping commands, quarantine stripping, timestamp anomalies), Unified Log security events, login sessions (`last`), sleep/wake/shutdown (`pmset`), and clickable Crash Reports |
| **8. Persistence, Processes & RAM** | Third-party `LaunchAgents`/`LaunchDaemons` with `codesign` status, live Process Tree, Volatile Memory RAM live refresh & raw dump analyzer (`.raw`/`.mem`/`.vmem`, Volatility 3 check), and Custom SHA-256 IOC rules |
| **9. Network, PCAP & Fleet** | Pure-Python `.pcap` packet capture inspector, Listening Sockets, Established Connections, Remote Agent registration & Live Fleet Hunt search |
| **10. Live System Watch** | Start 15s real-time process, persistence, volume, and mass-modification watch |
| **11. Timeline & Link Graph** | Interactive clickable SVG **Evidence Relationship Graph** + filterable normalized UTC **Unified Investigation Timeline** |
| **12. Parser Validation Lab** | Run the automated 10-fixture verification suite checking binary, SQLite, timestamp, Mach-O, carver, RAM, PCAP, `.lnk`, and `$I` parsers |

---

## Report Generation, In-App Viewer, Importer & DFIR Exports

- **Open Report Inside App:** View full HTML reports or TXT/MD/JSON/CSV/SQLite exports directly inside the workbench without leaving the app.
- **Import Saved Reports:** Reload `.json` bundles, self-contained `.html` reports (auto-extracts embedded `REPORT_DATA`), `.zip` case archives, Magnet AXIOM/Oxygen manifests, or Timesketch `.jsonl` timelines.
- **Supported Export Formats:**
  1. `HTML (Full 32-Section Report + Print-to-PDF)`
  2. `Belarc-Style Asset Audit HTML`
  3. `Markdown (.md)` & `TXT (.txt)`
  4. `JSON (macshield_report.json)`
  5. `Findings CSV (macshield_alerts.csv)`
  6. `Marked Evidence CSV (macshield_marked_evidence.csv)`
  7. `Timeline CSV (macshield_timeline.csv)`
  8. `Magnet AXIOM / Oxygen Manifest (.json)`
  9. `DFXML (Autopsy-compatible .dfxml)`
  10. `STIX 2.1 Threat Bundle (.json)`
  11. `Timesketch JSONL (.jsonl)`
  12. `SQLite Artifact DB (.sqlite)` & `Case Vault ZIP (.zip)`

---

## Forensic Methods & Principles

1. **Read-Only Non-Destructive Collection:** All files are inspected without altering original permissions or timestamps. SQLite browser, Screen Time (`knowledgeC.db`), and TCC databases are copied to isolated temporary snapshots alongside `-wal`/`-shm` sidecars and queried strictly in `?mode=ro` mode.
2. **Cryptographic Vault & Chain of Custody:** Vaulted working copies are locked read-only (`chmod 0444`), verified using `SHA-256` + `SHA-512`, and tracked inside an append-only SQLite Chain of Custody ledger.
3. **Deleted & Carved Byte Verification:** Recovered deleted files and carved signatures undergo pre/post SHA-256 hash comparison before saving to your chosen recovery directory.
4. **Full Scan Accounting:** Every module explicitly reports exact `Scanned`, `Skipped`, and `Failed` counts alongside macOS permission limitations.
