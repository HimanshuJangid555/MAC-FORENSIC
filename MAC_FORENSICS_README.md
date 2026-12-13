<p align="center">
  <img src="docs/images/mac_forensics_banner.png" alt="MAC FORENSICS Banner" width="100%" />
</p>

# HJ MAC FORENSICS (MACSHIELD Forensics & Guard)

[![Platform](https://img.shields.io/badge/Platform-macOS%20Intel%20%26%20Apple%20Silicon-0A84FF.svg)](#build-from-source--run-tests)
[![Architecture](https://img.shields.io/badge/Stack-Swift%20%2B%20C%20(CommonCrypto%2Flibproc)%20%2B%20Python%203-2EA043.svg)](#system-architecture)
[![Mode](https://img.shields.io/badge/Offline-100%25%20Local%20%7C%20Zero%20API%20Keys-FF9F0A.svg)](#forensic-integrity--read-only-guarantees)
[![UI](https://img.shields.io/badge/Workbench-Dark%20%26%20Light%20%7C%20EN%20%2F%20%E0%A4%B9%E0%A4%BF%E0%A4%A8%E0%A5%8D%E0%A4%A6%E0%A5%80-5E5CE6.svg)](#workbench-controls--visual-indicators)

**HJ MAC FORENSICS (MACSHIELD Forensics & Guard)** is an all-in-one, offline **macOS Digital Forensics & Incident Response (DFIR)**, **Live Asset Audit**, and **Security Investigation** platform designed for forensic examiners, incident responders, and cybersecurity students.

- **Pre-Built Software & DMG Installer Packaged With Files:** Includes ready-to-launch Universal macOS apps (**`MAC FORENSICS.app`** and **`MACSHIELD.app`**), `.command` launchers, and `./build_dmg.sh` to generate a closed-source Apple Silicon + Intel **`.dmg`** installer.
- **100% Offline & Zero API Keys:** Zero cloud dependencies, zero external `pip` packages, and zero API keys required.
- **Zero Pre-Loaded Data:** Opens completely clean on every Mac — no sample/fake records appear until an examination is started.
- **True Black Dark Mode & macOS Light Mode:** OLED Pure Black (`#000000`) theme alongside macOS Light mode.
- **Forensic File Recovery, Universal Viewer & Marking:** Scans **deleted files** (`✕ DELETED` Red Cross) with **SHA-256 verified file recovery**, **hidden dotfiles & `UF_HIDDEN` files** (Light Grey), **every file type inside the app** (Images, PDFs, Audio/Video, SQLite, Plist, ZIP, Text, Hex/ASCII Binary), **in-app Report Viewer & Report Importer**, and **Examiner Evidence Marking (`★`)** included in all exports.

---

## Table of Contents

1. [System Architecture](#system-architecture)
2. [How to Launch (Desktop App, Scripts & CLI)](#how-to-launch)
3. [Full Disk Access (TCC) Permissions](#granting-full-disk-access-recommended)
4. [Toolbar Actions & Live Progress](#sequential-toolbar-usages)
5. [Interactive Controls & Visual Color Coding](#workbench-controls--visual-indicators)
6. [Tab-by-Tab Complete Feature & Usage Guide (All 12 Tabs)](#tab-by-tab-usage-guide)
7. [Reports & DFIR Tool Interoperability (All 12 Exports)](#reports--dfir-tool-interoperability)
8. [Complete Command-Line (CLI) Usage Reference](#complete-cli-usage-reference)
9. [Native C Core Binary Usage (`macforensics_core`)](#native-c-core-usage)
10. [Forensic Integrity & Read-Only Guarantees](#forensic-integrity--read-only-guarantees)
11. [Build From Source & Run Tests](#build-from-source--run-tests)
12. [Project Structure](#project-structure)

---

## System Architecture

<p align="center">
  <img src="docs/images/architecture_workflow.png" alt="MAC FORENSICS Architecture and Workflow" width="100%" />
</p>

| Component | Language / Stack | Responsibility |
| :--- | :--- | :--- |
| **Desktop App Host** | **Swift** (`Cocoa`, `WKWebView`, `NSSavePanel`, Universal `x86_64` + `arm64`) | Launches a native macOS window (`MAC FORENSICS.app` / `MACSHIELD.app`), manages local HTTP binding, and handles native macOS file save dialogs |
| **Native Forensic Core** | **C** (`CommonCrypto`, `libproc`, `<mach-o/loader.h>`, `sys/xattr.h`) | Hardware-accelerated SHA-256 hashing, Mach-O / Universal Fat binary inspection, `lstat()` timestamps, `listxattr()` attributes, and PID/PPID process snapshots |
| **DFIR Engines** | **Python 3** (stdlib + `sqlite3` `?mode=ro` snapshots) | 12-stage audit pipeline + standalone triage, carving, RAM dump inspection, PCAP analysis, browser/app parsers, and fleet threat hunting |
| **Vault & Audit DB** | **SQLite** + `chmod 0444` locks | Case management, read-only evidence locking, SHA-256/512 verification, Chain of Custody ledger, incremental file checkpoints |

---

## How to Launch

### Method 1: Native Desktop App (Pre-Built With Files)
```bash
git clone https://github.com/HimanshuJangid555/MAC-FORENSIC.git
cd MAC-FORENSIC
open "MAC FORENSICS.app"
```
Or double-click **`MAC FORENSICS.app`**, **`MACSHIELD.app`**, or **`Launch_MACSHIELD_GUI.command`** in Finder.

> **First-Launch Gatekeeper Tip:** Because the `.app` bundles use a local ad-hoc code signature, right-click **`MAC FORENSICS.app` → Open → Open** once if macOS prompts for verification.

### Method 2: Browser Workbench (`Launch_Web_Dashboard.command` or Terminal)
Double-click **`Launch_Web_Dashboard.command`**, or run:
```bash
python3 macshield.py serve --port 8765
```
Then open `http://127.0.0.1:8765` in Safari or Chrome.

### Method 3: CLI Direct Execution
Run individual modules or full audits directly from terminal (`python3 macshield.py <command>`). See [Complete CLI Usage Reference](#complete-cli-usage-reference).

---

## Granting Full Disk Access (Recommended)

macOS **TCC (Transparency, Consent, and Control)** blocks apps from reading protected user databases unless explicitly approved. Unreadable paths are never hidden or faked — they are cleanly recorded under **Access Limitations**.

To unlock protected macOS artifacts:
1. Click **`Full Disk Access Settings`** in the top toolbar (or open **System Settings → Privacy & Security → Full Disk Access**).
2. Add and enable **`MAC FORENSICS.app`** (and/or Terminal if running via CLI).
3. Unlocks:
   - Safari `~/Library/Safari/History.db` & `Downloads.plist`
   - Screen Time app usage sessions (`~/Library/Application Support/Knowledge/knowledgeC.db`)
   - Privacy permission grants (`TCC.db`)
   - Deleted items in `~/.Trash`
   - Messages (`chat.db`), Mail envelopes, and `.fseventsd`

---

## Sequential Toolbar Usages

<p align="center">
  <img src="docs/images/howto_usage_guide.png" alt="How to Use MAC FORENSICS" width="100%" />
</p>

| Control | Brief & Usage |
| :--- | :--- |
| **`1. Quick Scan`** | Runs all **12 forensic pipeline stages** across hardware, assets, privacy, APFS, persistence, logs, network, browsers, installed apps, ecosystem, anti-forensics, and user directories (`~/Downloads`, `~/Desktop`, `~/.Trash`, `/Users/Shared`, `/tmp`) with `0–100%` progress |
| **`2. Full Deep Audit`** | Runs all 12 stages in deep inspection mode (up to 5,000 files): full hashing, ZIP/Mach-O/script internals, SHA-256 duplicates, and broader folders |
| **`3. Deep Recovery & Carve`** | Powerful recovery mode (up to 8,000 files): aggressively scans `~/.Trash`, external `/Volumes/*/.Trashes`, `$RECYCLE.BIN`, `~$` / `.crdownload` / `.part` / `.swp` recovery traces, Pictures/Documents, and external volumes with one-click SHA-256 verified **Recover** buttons |
| **`4. Threat Hunt Audit`** | Intensive threat investigation across `LaunchAgents`, `LaunchDaemons`, `/Applications`, `~/Downloads`, `/tmp`, Unified Logs (60 min window), running processes, and anti-forensics checks |
| **`5. Scan Folder...`** | Opens native Finder folder picker to scan any targeted folder, external USB drive, or code repository (with optional incremental SQLite checkpoint skipping) |
| **`6. Rapid Artifact Pack`** | Executes immediate incident-response artifact collection and saves structured `CSV`, `TSV`, and `JSON` packs |
| **`7. Live Watch (15s)`** | Watches live process creation, `LaunchAgents`/`LaunchDaemons` changes, `/Volumes` USB/image mounts, and rapid file modification bursts over 15 seconds |
| **`Import Report...`** | Import saved `.json`, self-contained `.html`, `.zip` Case Archives, Magnet AXIOM/Oxygen manifests, or Timesketch `.jsonl` back into the interactive 12-tab workbench |
| **`Load Previous Local Scan`** | Appears only when a saved `latest_audit.json` exists locally so examiners can reload their own previous run without pre-loading data on fresh installs |
| **`Full Disk Access Settings`** | Opens macOS **Privacy & Security → Full Disk Access** preferences directly |
| **`Asset Audit HTML`** | Generates and opens a standalone offline Belarc-style Hardware, Software, Patch & LAN Asset Audit HTML page |
| **`Reports & Export`** | Jumps to the Reports tab with **Open Report Inside App**, all 12 export formats, **Marked Evidence**, and live preview |

---

## Workbench Controls & Visual Indicators

### Hover, Universal File Viewer & Right-Click Forensic Menu
Any row inside **Files, Applications, Processes, Persistence, Browser Downloads, Crashes, Timeline, Search Results, or Case Vault** supports interactive inspection:
- **Hover Cursor Over Any Row:** Shows a floating quick-info popover with full path, file metadata, and timestamps.
- **Right-Click Any Row:** Opens the context menu:
  1. **Open / Inspect File In-App:** Launches the **Universal File Viewer** capable of previewing **every file type inside the app** — Images (`.png`, `.jpg`, `.gif`, `.webp`, `.svg`), PDFs (embedded viewer), Audio/Video players, SQLite DBs (`?mode=ro` tables & rows), Binary/XML Plists, ZIP archives, Text/Code (128 KB), and formatted Hex + ASCII dumps for Mach-O/binary files.
  2. **Reveal in Finder (Go to Path):** Selects and highlights the file/folder directly in macOS Finder (`open -R`).
  3. **Open in macOS Default App:** Opens the selected item using macOS LaunchServices.
  4. **★ Mark for Report:** Bookmarks the evidence item with custom examiner tag (*Key Evidence / Malicious / Suspicious / Exfiltration / Persistence*) & note so it is **highlighted and exported inside all generated reports**.
  5. **♻ Recover Copy Safely...:** Non-destructively recovers deleted/trashed files to a chosen destination folder with pre/post SHA-256 verification.
  6. **Acquire to Case Vault (SHA-256):** Makes a read-only (`chmod 0444`) forensic working copy inside the active Case Vault with SHA-256 + SHA-512 verification and Chain of Custody logging.
  7. **Copy Full Path:** Copies the exact filesystem path to clipboard.

### Deleted & Hidden File Color Coding
- **Deleted Files (`✕ DELETED` Red Cross):** Files discovered inside `~/.Trash`, external `/Volumes/*/.Trashes`, `$RECYCLE.BIN`, `$I` metadata, or broken symlinks are highlighted in red with a bold **`✕`** cross icon in both the UI and HTML reports.
- **Hidden Files (`HIDDEN` Light Grey):** Dotfiles (`.env`, `.zsh_history`, `.hidden_*`) and files carrying the macOS `UF_HIDDEN` flag are styled in **Light Grey (`#9ca3af`)** with a **`HIDDEN`** badge.

### Top-Bar Utilities
- **Global Search (`Cmd+K`):** Searches across correlated alerts, installed apps, browser URLs, persistence entries, network sockets, and timeline events.
- **Language Switcher (`English` / `हिन्दी`):** Translates workbench headings and navigation labels cleanly.
- **Theme Switcher (`Pure Black (Dark)` / `macOS Light`):** Switches between true `#000000` black dark mode and macOS light mode.

---

## Tab-by-Tab Usage Guide

<p align="center">
  <img src="docs/images/features_overview.png" alt="MAC FORENSICS Features Overview" width="100%" />
</p>

| # | Tab Name | Brief Description & How to Use |
| :---: | :--- | :--- |
| **1** | **Overview & Coverage** | Displays top KPIs (Active Case, Security Score, Device Health, Findings, Full Disk Access), the **12-Domain Evidence Coverage Map** (`Examined` vs `Partial` vs `Skipped`), correlated security findings (Observation / Interpretation / Next Step), and macOS TCC Access Limitations |
| **2** | **Cases & Evidence Vault** | Create investigation cases using built-in templates (*General Triage*, *Malware Investigation*, *Insider Data Theft*, *Suspicious Application*, *Device Compromise*). Click **Acquire File to Vault...** to copy files read-only (`chmod 0444`), click **Verify** to re-check SHA-256 hashes, append **Examiner Notes**, inspect the **Chain of Custody**, or click **ZIP** to export a portable case archive |
| **3** | **Reports & Export** | Run **Verify Report Readiness** (Report Quality Checker), save all formats at once (**Save All Formats** / **Save to Custom Folder...**), print to PDF (**Print / Save PDF**), download any individual format, and inspect **Live Full Report Preview** & **Saved Report Files** |
| **4** | **Browsers & App Usage** | Shows per-browser status pills (`Safari`, `Chrome`, `Brave`, `Edge`, `Arc`, `Firefox`), **Live Running GUI Applications** with `ps etime` elapsed runtime, **Screen Time Sessions** (`knowledgeC.db` exact start/end/duration), **All Installed Applications** (with filter box, `Last Used UTC`, `Launches`, `Duration`, `Created UTC`, `Bundle ID`), **Complete Browser History** (searchable by URL/title + browser dropdown), **Browser Downloads, Bookmarks, Cookies & Extensions**, and **USB & Bluetooth Devices** |
| **5** | **Hardware, Assets & Privacy** | Shows logic board ID, BootROM/BIOS, CPU, RAM, disk health, serial/UUID, battery/thermal metrics, physical storage drives, local/admin user accounts, software installation history, pending macOS updates, **Export Asset HTML** (Belarc-style), and security posture (**SIP, FileVault, Gatekeeper, App Firewall, TCC.db**) |
| **6** | **Files, APFS & Carving** | Run targeted folder scans (`Browse...` + `Deep/Quick` + `Incremental`), inspect **APFS Containers, Snapshots & Mounted Volumes**, inspect **Flagged Files**, **Deleted Files (`✕` Red Cross)**, **Hidden Files (Light Grey)**, filter **All Examined Files**, review **Quarantined Downloads** (`com.apple.quarantine`), carve raw disk images (`.dd`/`.raw`/`.img`/`.dmg` + keyword search), and extract **Photo/PDF EXIF metadata** |
| **7** | **System Logs & Tampering** | Reviews **Anti-Forensics & Tampering Indicators** (cleared shell histories, log-wiping commands, `xattr` quarantine removal, timestamp anomalies), **Unified Log Security Events**, **Login Sessions (`last`)**, **Sleep/Wake/Shutdown (`pmset`)**, and clickable **Crash & Diagnostic Reports** |
| **8** | **Persistence, Processes & RAM** | Audits third-party **LaunchAgents & LaunchDaemons** (`codesign` valid/signed/unverified status), live **Running Processes**, **Volatile Memory (RAM) Forensics** (`Refresh Process Tree` or `Analyze RAM Dump .raw/.mem/.vmem` with Volatility 3 detection), and lets examiners register **Custom SHA-256 Threat IOC Rules** |
| **9** | **Network, PCAP & Fleet** | Inspect `.pcap` packet captures read-only (`Inspect .pcap File...`), review **Listening Sockets** & **Established Connections**, register remote agent URLs, and run **Fleet Hunt** queries across nodes |
| **10** | **Live System Watch** | Start a real-time 15-second watch (`Start 15s Live Watch`) to detect newly spawned processes, persistence modifications, external volume mounts, and potential ransomware mass-modification activity |
| **11** | **Timeline & Link Graph** | Explore the interactive **SVG Evidence Relationship Graph** (click any Host/User/App/Persistence/Network/USB/File/Alert node for details) and filter the **Unified Investigation Timeline (UTC)** |
| **12** | **Parser Validation Lab** | Click **Run Validation Suite** to execute 10 deterministic parser verification checks (Cocoa/WebKit timestamps, Quarantine `xattr`, SQLite read-only safety, scanner masquerading, PCAP parsing, Windows `.lnk`/`$I`, disk carving, RAM dump scanning) |

---

## Reports & DFIR Tool Interoperability

Every examination builds a **32-Section Forensic Report** (Cover Page, Case Metadata, Hardware Profile, Evidence Inventory, Chain of Custody, Scan Coverage, Detailed Findings, Application Usage, Browser History, Deleted & Hidden Files, Persistence, USB, Network, UTC Timeline, Limitations, Hash Manifest, Examiner Declaration).

| Export Option | Output File | Purpose & Compatible Tools |
| :--- | :--- | :--- |
| **HTML (Full Report)** | `macshield_report.html` | Offline self-contained report with built-in **Print / Save PDF**, JSON/CSV/TXT client downloads, Red Cross deleted & Light Grey hidden tables |
| **Asset Audit HTML** | `mac_forensics_asset_audit.html` | Single-page Belarc-style offline hardware, BIOS, drive serials, software install dates, patches & LAN inventory |
| **TXT / Markdown** | `macshield_report.txt` / `.md` | Clean text and Markdown documentation exports |
| **JSON** | `macshield_report.json` | Complete machine-readable bundle of all 12 engines, findings, and timeline |
| **Findings CSV** | `macshield_alerts.csv` | Spreadsheet-ready findings table with severity, confidence, MITRE ATT&CK, and remediation |
| **Timeline CSV** | `macshield_timeline.csv` | Chronological UTC event stream across files, browsers, apps, and logs |
| **Case Vault ZIP** | `<CASE_ID>_case_archive.zip` | Portable case bundle containing case metadata, Chain of Custody ledger, and `chmod 0444` working copies |
| **Magnet AXIOM / Oxygen** | `macshield_axiom_oxygen_manifest.json` | Interoperability manifest for Magnet AXIOM and Oxygen Forensic Detective |
| **DFXML (Autopsy)** | `macshield_artifacts.dfxml` | Digital Forensics XML file object inventory (`sha256`, `sha1`, `md5`, sizes, `mtime`) |
| **STIX 2.1** | `macshield_stix21_bundle.json` | Threat intelligence bundle with MITRE ATT&CK references and SHA-256 indicators |
| **Timesketch JSONL** | `macshield_timesketch.jsonl` | Normalized `datetime` JSON Lines timeline ready for Timesketch import |
| **SQLite / mac_apt DB** | `macshield_artifacts.sqlite` | Portable relational DB (`metadata`, `alerts`, `timeline_events`, `persistence_items`, `installed_apps`, `usb_devices`, `access_limitations`) |

---

## Complete CLI Usage Reference

Every feature can also be executed headlessly via `python3 macshield.py`:

### Workbench & Full Audit
```bash
# Run full 12-stage audit + save HTML, MD, JSON, CSV reports
python3 macshield.py audit --scan-mode quick --max-files 1500 --report-dir ./reports

# Deep audit mode with raw JSON output
python3 macshield.py --json audit --scan-mode deep --max-files 4000

# Launch interactive web UI or native macOS Desktop GUI
python3 macshield.py serve --host 127.0.0.1 --port 8765
python3 macshield.py gui
```

### Individual Forensic Engines
```bash
# 1. Hardware, CPU, GPU, RAM, Battery, Thermal
python3 macshield.py device

# 2. Belarc-style Hardware, Software, Users, Patches & LAN Audit (+ standalone HTML)
python3 macshield.py assets --html-out ./reports/asset_audit.html

# 3. SIP, FileVault, Gatekeeper, Firewall & TCC Permissions
python3 macshield.py privacy

# 4. APFS Containers, Snapshots, Mounted Volumes & FSEvents
python3 macshield.py fs

# 5. Universal File Scanner (quick | home | deep, custom paths, incremental checkpoint)
python3 macshield.py scan --mode deep --path ~/Downloads --path ~/Desktop --max-files 3000 --workers 4 --incremental

# 6. Malware, LaunchAgents/Daemons, Code Signing & Running Processes
python3 macshield.py malware

# 7. Unified Logs, Login Sessions, pmset Power Events, Shell History & Crash Reports
python3 macshield.py logs

# 8. Network Sockets, Ports, DNS, Firewall (+ read-only .pcap inspection)
python3 macshield.py network --pcap /path/to/capture.pcap

# 9. Multi-Browser History, App Usage (Spotlight + KnowledgeC + Running etime), USB & Bluetooth
python3 macshield.py browsers

# 10. Granular Artifacts (Trash, RecentItems, SharedFileList, nettop usage + TSV export)
python3 macshield.py artifacts --tsv-dir ./reports/tsv

# 11. iOS Backups, iCloud Drive, Mail/Messages Visibility & Swap Encryption
python3 macshield.py ecosystem
```

### Incident Response, Carving, RAM, Hunting & Case Management
```bash
# Rapid Live Forensic Triage Pack (CSV / TSV / JSON)
python3 macshield.py triage --out-dir ./reports/triage

# Raw Disk Image Signature Carving (JPG, PNG, PDF, ZIP) + Keyword Search
python3 macshield.py carve --image /path/to/disk.dd --keyword "password" --out-dir ./reports/carved

# Volatile Memory (RAM) Forensics (live process tree or raw RAM dump file)
python3 macshield.py ram
python3 macshield.py ram --dump /path/to/memory.raw

# Live Threat Hunting across local/registered endpoints (+ CSV output)
python3 macshield.py hunt --query curl --csv-out ./reports/hunt.csv

# Real-Time Process, Persistence, /Volumes & Mass File Change Monitor
python3 macshield.py monitor --duration 15 --interval 3

# Case Management & Read-Only Evidence Acquisition
python3 macshield.py case create --title "Malware Triage 01" --examiner "Himanshu" --notes "Initial intake"
python3 macshield.py case list
python3 macshield.py case show <CASE_ID>
python3 macshield.py case note <CASE_ID> "Confirmed unsigned LaunchAgent binary"
python3 macshield.py acquire --case-id <CASE_ID> --source ~/Downloads/suspect.bin --examiner "Himanshu"

# Export Reports From Latest Completed Audit
python3 macshield.py report --out-dir ./reports
```

---

## Native C Core Usage

The compiled Universal Binary (`native_core/macforensics_core`) can also be called standalone for high-speed `CommonCrypto` hashing, `Mach-O` header classification, `lstat()` metadata, `listxattr()` attributes, and `libproc` process enumeration:

```bash
# Inspect file metadata, SHA-256, Mach-O magic, UTC timestamps & xattrs (JSON output)
./native_core/macforensics_core inspect /Applications/Safari.app/Contents/MacOS/Safari

# Fast hardware-accelerated CommonCrypto SHA-256 hash
./native_core/macforensics_core hash /path/to/evidence.bin

# Enumerate all live PIDs, PPIDs, UIDs & executable paths via libproc (JSON output)
./native_core/macforensics_core procs
```

---

## Forensic Integrity & Read-Only Guarantees

1. **Non-Destructive Inspection:** File reads use read-only descriptors; SQLite databases (`History.db`, Chrome `History`, `places.sqlite`, `knowledgeC.db`, `TCC.db`) are copied into isolated temporary directories with `-wal`/`-shm` sidecars and queried strictly via `?mode=ro`.
2. **Evidence Vault Protection:** Files acquired into a Case Vault are copied, hashed (`SHA-256` + `SHA-512`), locked read-only (`chmod 0444`), and recorded in an append-only Chain of Custody ledger.
3. **Full Transparency (`Scanned / Skipped / Failed`):** Every engine reports exact counts and lists macOS TCC/SIP restrictions rather than skipping silently.

---

## Build From Source & Run Tests

Requirements on macOS: **Xcode Command Line Tools** (`clang`, `swiftc`, `lipo`, `codesign`) and **Python 3.9+**.

```bash
# 1. Run full unit & integration test suite (9 tests, zero third-party deps)
python3 -m unittest discover -s tests -v

# 2. Rebuild Universal C core + Universal Swift .app bundles (x86_64 + arm64)
chmod +x build_app.sh
./build_app.sh

# 3. Build closed-source macOS Universal DMG installer (zero .py/.c/.swift source inside)
chmod +x build_dmg.sh
./build_dmg.sh
```

---

## Project Structure

```text
MAC-FORENSIC/
├── MAC FORENSICS.app/             # Pre-built Universal macOS Desktop Software (included with files)
├── MACSHIELD.app/                 # Pre-built Companion Universal macOS App bundle
├── Launch_MACSHIELD_GUI.command   # Double-click launcher for desktop app
├── Launch_Web_Dashboard.command # Double-click launcher for browser workbench
├── macshield.py                   # CLI & workbench entrypoint script
├── build_app.sh                   # Universal Binary build script (clang + swiftc + lipo + codesign)
├── .gitignore                     # Excludes local runtime caches/reports while preserving bundled apps
├── README.md                      # Complete user, examiner & CLI documentation
├── docs/images/                   # Architecture, workflow, usage & capability diagrams
├── macos_app/
│   └── MacshieldApp.swift         # Native Swift Cocoa + WKWebView + NSSavePanel desktop wrapper
├── native_core/
│   ├── macforensics_core.c        # Universal C source (CommonCrypto, libproc, Mach-O, lstat, xattr)
│   └── macforensics_core          # Pre-built Universal Binary (x86_64 + arm64)
├── macshield/
│   ├── __init__.py                # App metadata (__app_name__, __version__)
│   ├── cli.py                     # CLI subcommand router
│   ├── orchestrator.py            # 12-stage progressive audit & live progress tracker
│   ├── core/
│   │   ├── models.py              # Findings, accounting, limitations & UTC data models
│   │   └── utils.py               # Native C bridge, ?mode=ro SQLite copier, timestamp decoders
│   ├── engines/                   # 21 specialized DFIR, acquisition, lab & export engines
│   └── ui/
│       ├── desktop_gui.py         # Tkinter fallback GUI launcher
│       └── web_dashboard.py       # Interactive Dark/Light EN/HI workbench server & UI
├── reports/                       # Output directory (.gitkeep tracked, local outputs gitignored)
└── tests/
    └── test_macshield.py          # Automated unit & integration test suite
```
