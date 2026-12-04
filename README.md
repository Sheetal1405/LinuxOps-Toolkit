# Linux System Administration & Automation Toolkit

**Course:** MCA Semester I  
**Lab:** Linux System & Shell Scripting Lab (SECSE002)  
**Academic Year:** 2026-27

## 1. Problem statement
Design and develop a Linux-based administration toolkit that automates system management and monitoring operations.

## 2. Modules
1. File backup and restoration (`backup.sh`)
2. Live system monitoring and log analysis (`monitor.sh`, `log_analyzer.sh`)
3. Process, service and disk analysis (`process_monitor.sh`, dashboard option 6)
4. Safe automated maintenance and validation (`maintenance.sh`)
5. Integrated menu-driven dashboard (`dashboard.sh`)

## 3. Requirements
- Ubuntu Linux, or WSL with supported Linux utilities
- Bash
- `tar`, `gzip`, `procps`, `coreutils`, `grep`, `awk`, `find`, `sort`, `df`, `du`
- Optional: `systemctl` for service-state checks, `git` for version control

Install common utilities on Ubuntu:
```bash
sudo apt update
sudo apt install -y tar gzip procps coreutils grep gawk findutils util-linux git
```

## 4. Setup
```bash
cd Linux_Admin_Toolkit
chmod +x *.sh
bash dashboard.sh
```

Run individual modules:
```bash
bash backup.sh
bash monitor.sh
bash log_analyzer.sh
bash process_monitor.sh
bash maintenance.sh
bash system_report.sh
```

## 5. Sample inputs
- Backup source: `sample_data/StudentFiles`
- Sample log: `sample_data/sample_log.txt`
- Maintenance scan: `temp_demo/` (only project-created demo files are eligible)

## 6. Safety
- Restore always extracts into a new timestamped subfolder under `restored/` by default.
- Maintenance only scans the project's `temp_demo/` directory and moves confirmed files into `review/`; it does not run unrestricted deletion.
- Do not use this toolkit to modify system files or data you do not own or have permission to access.
- Service monitoring is read-only.

## 7. Output locations
- Archives: `backups/`
- Restored data: `restored/`
- Reports: `reports/`
- Activity log: `logs/activity.log`

## 8. Testing
See `tests/TEST_CASES.md`. Record actual observed results and capture your own screenshots. Do not submit fabricated output values.

## 9. Limitations
- CPU utilization is sampled over one second from `/proc/stat`; Linux is required.
- Service checks depend on `systemctl` and the host's service manager. Some WSL environments may not expose systemd.
- Disk and process results vary by machine.

## 10. GitHub submission
Create a public repository or otherwise grant faculty access. Commit each module separately with meaningful messages. Never upload passwords, tokens, or private system logs.
