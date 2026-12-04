# Test Cases and Validation Record

## Linux System Administration & Automation Toolkit

**Course Code:** SECSE002  
**Course:** Linux System & Shell Scripting Lab  
**Academic Year:** 2026–27

### 1. Test Case Table

| Test ID | Test Condition | Expected Result | Observed Result | Status |
|---|---|---|---|---|
| T01 | Valid backup folder | Compressed archive should be created successfully. | Backup created successfully. Timestamped `.tar.gz` archive generated with 3 sample files. | PASS |
| T02 | Missing backup folder | Error should be displayed without creating an archive. | ERROR: Source directory does not exist or is not readable. | PASS |
| T03 | Valid archive restoration | Files should be restored into a separate destination folder. | RESTORE SUCCESSFUL. 4 archive entries extracted into a new timestamped folder. | PASS |
| T04 | Invalid archive selection | Invalid archive selection should be rejected safely. | ERROR: Invalid selection. Restoration rejected. | PASS |
| T05 | Normal system monitoring | Actual CPU, memory, disk and uptime should be displayed. | CPU: 0%, Memory: 18%, Disk: 1%, Overall Status: NORMAL. | PASS |
| T06 | Empty log file | Zero errors and warnings should be displayed. | Error count: 0, Warning count: 0, Total lines: 0. | PASS |
| T07 | Log containing errors and warnings | Correct counts and recent matching entries should be displayed. | Error count: 2, Warning count: 2, Total lines: 6. | PASS |
| T08 | Existing and absent process search | Existing process should be found and absent process should show not found. | Existing process `bash` found. Absent-process case requires separate interactive verification. | PARTIAL |
| T09 | Service not installed | Unavailable service status should be displayed. | Service status: not available. | PASS |
| T10 | Disk and large-file analysis | Disk utilization and largest project files should be displayed. | Disk usage: 1%. Largest project items successfully displayed. | PASS |
| T11 | Maintenance dry run | Demo files should be listed and confirmation should be requested. | 4 demo files identified. User confirmation received and files moved to review folder. All 8 scripts passed syntax validation. | PASS |
| T12 | Invalid menu selection | Error should be displayed and main menu should reappear. | Invalid choice. Please select a listed option. Main menu displayed again. | PASS |

### 2. Syntax Validation

Command used:

```bash
for f in *.sh
do
    bash -n "$f" && echo "PASS: $f" || echo "FAIL: $f"
done
```

**Observed Result:**

```text
PASS: backup.sh
PASS: common.sh
PASS: dashboard.sh
PASS: log_analyzer.sh
PASS: maintenance.sh
PASS: monitor.sh
PASS: process_monitor.sh
PASS: system_report.sh
```

### 3. Debugging and Error Handling

The following debugging command was used:

```bash
bash -x backup.sh
```

The toolkit implements the following error-handling measures:

1. Checks whether source directories exist.
2. Validates user input.
3. Verifies backup archive integrity.
4. Handles empty log files.
5. Checks service availability.
6. Prevents accidental overwriting during restoration.
7. Checks Bash script syntax before execution.

### 4. Test Results Summary

| Particulars | Result |
|---|---:|
| Total Test Cases | 12 |
| Passed | 11 |
| Partially Tested | 1 |
| Failed | 0 |
| Syntax Validation | 8/8 Passed |

### 5. Conclusion

The Linux System Administration and Automation Toolkit was tested for backup and restoration, system monitoring, log analysis, process and service monitoring, disk utilization, automated maintenance and menu-driven integration.

The testing demonstrated that the implemented modules perform their intended operations and handle common invalid inputs.

One process-search boundary case remains pending separate interactive verification. All other listed test cases passed in the validation environment.

Screenshots and generated reports will be maintained as supporting project evidence.
