# MACSHIELD FORENSICS & GUARD

All-in-one pure-Python Apple Digital Forensics, Incident Response (DFIR), File Scanning, Hardware Intelligence, and Security Monitoring platform.

## Forensic Principles Enforced
1. **Access Transparency:** Never claims to scan an area blocked by macOS SIP/TCC; explicitly logs `AccessLimitation` records.
2. **Non-Destructive Examination:** Strictly read-only inspection; SQLite databases are copied safely into temporary snapshots before `?mode=ro` queries, and original files/timestamps are never altered.
3. **Evidence & Confidence:** Every finding carries `severity`, `confidence`, `evidence`, `evidence_source`, and optional MITRE ATT&CK mappings.
4. **Simple-Language Explanations:** Every technical finding includes a plain-English `simple_explanation` and actionable `what_to_check_next`.
5. **Full Scan Accounting:** Every engine reports `scanned_count`, `skipped_count`, `failed_count`, and reasons.

## Quick Usage
### Easy Graphical Interface (Double-Click or CLI)
- Double-click **`MACSHIELD.app`** or **`Launch_MACSHIELD_GUI.command`** in Finder
- Or run in Terminal:
  ```bash
  python3 macshield.py gui
  ```
- Or launch the browser Web Dashboard directly (`Launch_Web_Dashboard.command` or `python3 macshield.py serve --port 8765`).

### Terminal Commands
```bash
# Run full unified DFIR & security audit + export reports
python3 macshield.py audit --report-dir ./reports

# Individual engines
python3 macshield.py device
python3 macshield.py privacy
python3 macshield.py fs
python3 macshield.py scan --mode quick
python3 macshield.py malware
python3 macshield.py logs
python3 macshield.py network
python3 macshield.py browsers
python3 macshield.py ecosystem

# Real-time monitoring (15s)
python3 macshield.py monitor --duration 15 --interval 3

# Offline Evidence-Backed AI Assistant
python3 macshield.py ask "Summarize security status and any suspicious files or persistence"

# Case Management & Read-Only Evidence Acquisition
python3 macshield.py case create --title "Incident 001" --examiner "analyst"
python3 macshield.py acquire --case-id CASE-XXXX --source /path/to/suspicious.bin

# Launch Interactive Localhost Web Dashboard
python3 macshield.py serve --port 8765
```
