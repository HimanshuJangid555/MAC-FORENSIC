<p align="center">
  <img src="docs/images/mac_forensics_banner.png" alt="MAC FORENSICS Banner" width="100%" />
</p>

# MAC FORENSICS (MACSHIELD Forensics & Guard)

[![Platform](https://img.shields.io/badge/Platform-macOS%20Intel%20%26%20Apple%20Silicon-0A84FF.svg)](https://www.apple.com/macos/)
[![Stack](https://img.shields.io/badge/Stack-Swift%20%2B%20C%20(CommonCrypto%2Flibproc)%20%2B%20Python%203-2EA043.svg)](#architecture)
[![Offline](https://img.shields.io/badge/Mode-100%25%20Offline%20%7C%20Zero%20API%20Keys-FF9F0A.svg)](#forensic-principles)

**MAC FORENSICS (MACSHIELD Forensics & Guard)** is a Mac-native digital forensics, incident response (DFIR), live asset audit, and security examination workbench built for forensic students, incident responders, and security analysts.

- **100% Offline & Self-Contained:** Zero API keys, zero cloud telemetry, and zero third-party pip dependencies required.
- **Zero Pre-Loaded Data:** Starts completely clean on every machine until the examiner initiates a scan.
- **Universal Binary (Intel `x86_64` + Apple Silicon `arm64`):** Native Swift desktop app (`MAC FORENSICS.app`) backed by a compiled Universal C forensic core (`macforensics_core`) and 12 modular Python DFIR engines.

---

## System Architecture

<p align="center">
  <img src="docs/images/architecture_workflow.png" alt="MAC FORENSICS Architecture and Workflow" width="100%" />
</p>

| Layer | Technology | Purpose |
| :--- | :--- | :--- |
| **Desktop App** | **Swift** (`Cocoa` + `WKWebView`, Universal `x86_64`/`arm64`) | Native macOS window, `NSSavePanel` exports, clean Dark/Light UI, Right-Click context menu, Hover cards |
| **Native Core** | **C** (`CommonCrypto`, `libproc`, `Mach-O`, `xattr`) | High-speed SHA-256 hashing, Mach-O/Fat inspection, `lstat()` timestamps, and live process enumeration |
| **DFIR Engines** | **Python 3** (stdlib + `sqlite3` `?mode=ro` snapshots) | 12 forensic examination engines, disk carver, RAM dump analyzer, browser & `knowledgeC.db` parsers |
| **Case Vault** | **SQLite** + `chmod 0444` read-only locks | Case templates, SHA-256 + SHA-512 verification, Chain of Custody ledger, portable `.zip` case archives |

---

## How to Use MAC FORENSICS (Step-by-Step)

<p align="center">
  <img src="docs/images/howto_usage_guide.png" alt="How to Use MAC FORENSICS" width="100%" />
</p>

### 1. Launch the Desktop Application (No Terminal Required)
1. Open the **`MACSHIELD`** folder and double-click **`MAC FORENSICS.app`** (or **`MACSHIELD.app`**).
2. On first launch, macOS may ask to verify the local ad-hoc signed app — if prompted, Right-Click `MAC FORENSICS.app` → **Open**.
3. *(Optional, Recommended for Full macOS Visibility)* Click **Full Disk Access Settings** in the top toolbar and add **`MAC FORENSICS.app`** under **System Settings → Privacy & Security → Full Disk Access** to unlock Safari `History.db`, `knowledgeC.db` Screen Time app durations, Apple Messages (`chat.db`), Mail, and `TCC.db`.

### 2. Run an Examination
- **1. Quick Scan:** Runs all 12 forensic engines across user-accessible paths, hardware, privacy posture, browsers, applications, logs, network sockets, and persistence.
- **2. Full Deep Audit:** Performs deep hashing, script/Mach-O/archive inspection, and extended directory examination.
- **3. Scan Folder...:** Pick any folder or code repository via Finder for targeted scanning (with optional incremental SQLite checkpoints).
- **4. Rapid Artifact Pack:** Collects high-value macOS artifacts into a read-only (`chmod 0444`) timestamped pack with `CSV`, `TSV`, and `JSON` manifests.
- **5. Live Watch (15s):** Monitors new process launches, new `LaunchAgents`/`LaunchDaemons`, `/Volumes` mounts, and mass file modification/ransomware indicators.

### 3. Interactive File Inspection (Right-Click & Hover)
- **Hover over any file, app, process, or vault row** to view a quick-info popover (path, metadata, timestamps).
- **Right-click any row** to open the forensic context menu:
  - **Reveal in Finder (Go to Path)** — jumps straight to the file in macOS Finder
  - **Inspect File Forensics (Native C)** — displays hardware-accelerated SHA-256, Mach-O type, permissions, Created/Modified/Accessed UTC, extended attributes (`xattrs`), and a read-only preview
  - **Open File / Application**
  - **Acquire to Case Vault (SHA-256 + SHA-512)** — copies the file read-only into your active forensic case with Chain of Custody logging
  - **Copy Full Path**

### 4. Command-Line Usage (Optional)
```bash
# Run full 12-engine audit and export reports
python3 macshield.py audit --scan-mode quick --report-dir ./my_reports

# Individual forensic modules
python3 macshield.py device                  # Hardware, CPU, RAM, disk, battery, thermal
python3 macshield.py assets --html-out a.html # Belarc-style offline HTML Asset & Patch Audit
python3 macshield.py privacy                 # SIP, FileVault, Gatekeeper, Firewall, TCC
python3 macshield.py fs                      # APFS containers, snapshots, /Volumes
python3 macshield.py scan --mode deep --path ~/Downloads
python3 macshield.py malware                 # LaunchAgents/Daemons, processes, codesign, IOCs
python3 macshield.py logs                    # Unified logs, login history, shell history, crashes
python3 macshield.py network                 # Sockets, ports, DNS, PF firewall (--pcap file.pcap)
python3 macshield.py browsers                # Safari/Chrome/Brave/Edge/Arc/Firefox + App Usage + USB/BT
python3 macshield.py artifacts               # Trash, RecentItems, SharedFileList, nettop app usage
python3 macshield.py triage                  # Rapid artifact collection (CSV/TSV/JSON)
python3 macshield.py carve --image disk.dd   # Raw binary signature carving + keyword search
python3 macshield.py ram --dump mem.raw      # Volatile memory process tree / RAM dump analyzer
python3 macshield.py hunt --query python     # Fleet/local live threat hunting
python3 macshield.py serve --port 8765       # Launch browser UI directly
```

---

## Complete Capabilities Breakdown

<p align="center">
  <img src="docs/images/features_overview.png" alt="MAC FORENSICS Features Overview" width="100%" />
</p>

### Key Forensic & Educational Modules
1. **Browsers & Complete App Usage (`Browsers & App Usage`):**
   - Multi-browser inspection for **Safari, Google Chrome, Brave, Microsoft Edge, Arc, and Firefox** (History, Downloads, Bookmarks, Cookies metadata, Extensions).
   - **Application Usage Forensics:** Scans `/Applications`, `/System/Applications`, `/System/Applications/Utilities`, and `~/Applications` with Spotlight `Last Used (UTC)`, `Use Count`, `knowledgeC.db` Screen Time start/end/duration sessions, and live running app elapsed runtimes (`etime`).
2. **Belarc-Style Hardware, Asset & Privacy Audit (`Hardware, Assets & Privacy`):**
   - Logic board ID, BootROM/iBoot, physical drive models & serials, local user/admin accounts, software installation history, pending updates, LAN ARP neighbors, SIP, FileVault, Gatekeeper, Firewall, and TCC database visibility.
3. **Files, APFS, Carving & EXIF (`Files, APFS & Carving`):**
   - APFS containers & snapshots, Mach-O vs. extension masquerading detection, `com.apple.quarantine` provenance, duplicate SHA-256 detection, raw disk signature carving (`JPG`, `PNG`, `PDF`, `ZIP`), keyword search, and EXIF/PDF metadata extraction.
4. **System Logs & Anti-Forensics (`System Logs & Tampering`):**
   - Bounded Unified Logs, `last` login sessions, `pmset` sleep/wake/shutdown logs, crash reports, and anti-forensics indicators (empty shell history, log-clearing/wiping/timestomping patterns, future/`mtime < birthtime` anomalies).
5. **Malware, Persistence & RAM (`Persistence, Processes & RAM`):**
   - Third-party `LaunchAgents`/`LaunchDaemons` with `codesign` verification, live process tree, custom SHA-256 IOC rules, YARA/ClamAV integration, and raw RAM dump offset/URL/IP/secret extraction (+ Volatility 3 detection).
6. **Network, PCAP & Fleet Hunting (`Network, PCAP & Fleet`):**
   - Listening ports, established connections, DNS resolvers, PF firewall status, pure-Python `.pcap` reader, and remote HTTP node live hunting.
7. **Forensic Laboratory & Reporting (`Timeline & Link Graph`, `Parser Validation Lab`, `Reports & Export`):**
   - Interactive SVG **Evidence Relationship Graph**, **Evidence Coverage Map**, **Report Quality Checker**, 10-fixture **Parser Validation Lab**, and **32-Section Reports** exportable to **HTML (Print-to-PDF), TXT, Markdown, JSON, CSV, Case ZIP, Magnet AXIOM/Oxygen Manifest, DFXML, STIX 2.1, Timesketch JSONL, and SQLite DB**.

---

## Forensic Principles

1. **Non-Destructive Examination:** SQLite databases are copied to temporary isolated snapshots (`?mode=ro`) before querying; original timestamps and files are never modified.
2. **Evidence Integrity:** Acquired evidence files are locked read-only (`chmod 0444`) and verified with `SHA-256` and `SHA-512` inside a Chain of Custody ledger.
3. **Transparent Access Boundaries:** Never claims access where macOS SIP or TCC blocks it; every skipped or restricted artifact (`TCC.db`, `knowledgeC.db`, `Safari`, `Messages`, `.fseventsd`) is explicitly logged with remediation guidance.
4. **Full Scan Accounting:** Every engine reports `scanned`, `skipped`, and `failed` counts and reasons.

---

## Build From Source & Run Tests

```bash
# 1. Run the full unit & integration test suite (8 tests)
python3 -m unittest discover -s tests -v

# 2. Rebuild Universal C core + Universal Swift .app bundles (Intel + Apple Silicon)
chmod +x build_app.sh
./build_app.sh
```

---

## Project Structure

```text
MACSHIELD/
├── MAC FORENSICS.app/          # Self-contained Universal macOS Desktop App (double-click to run)
├── MACSHIELD.app/              # Companion Universal macOS App bundle
├── native_core/
│   └── macforensics_core.c     # Universal C forensic binary (CommonCrypto, libproc, Mach-O)
├── macos_app/
│   └── MacshieldApp.swift      # Native Swift Cocoa + WKWebView wrapper + NSSavePanel handler
├── macshield/
│   ├── cli.py                  # Command-line interface
│   ├── orchestrator.py         # 12-stage progressive audit & live telemetry tracker
│   ├── core/                   # Models & read-only forensic utilities
│   ├── engines/                # 12+ DFIR, carving, RAM, hunt, lab, case & reporting engines
│   └── ui/                     # Localhost workbench server & macOS desktop UI
├── docs/images/                # README architecture & usage guide diagrams
├── tests/                      # Unit & integration test suite
├── build_app.sh                # One-command Universal Binary build script
└── README.md
```

---

## Publishing to GitHub

```bash
cd ~/Desktop/MACSHIELD
git init
git add .
git commit -m "Initial release: MAC FORENSICS (MACSHIELD) macOS DFIR & Security Suite"
git branch -M main
git remote add origin https://github.com/<your-username>/mac-forensics.git
git push -u origin main
```
