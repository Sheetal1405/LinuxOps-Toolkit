# Test Cases and Validation Record

Run each test yourself and fill the **Observed result** and **Pass/Fail** columns. Attach screenshots in your final report.

| ID | Test condition | Expected result | Observed result | Status |
|---|---|---|---|---|
| T01 | Backup valid `sample_data/StudentFiles` | Timestamped `.tar.gz` created and verified | Fill after run | |
| T02 | Enter a missing source folder | Clear error; no archive created | Fill after run | |
| T03 | Restore a valid generated archive | Files extracted into a new timestamped folder | Fill after run | |
| T04 | Select an invalid archive / invalid number | Restore safely rejected or invalid selection shown | Fill after run | |
| T05 | Run monitoring dashboard | Actual CPU, memory, disk, hostname and uptime displayed | Fill after run | |
| T06 | Analyze an empty file | Error count 0, warning count 0; no crash | Fill after run | |
| T07 | Analyze sample log with matches | Correct error/warning counts and recent matches | Fill after run | |
| T08 | Search for existing and absent process | Found and not-found cases handled | Fill after run | |
| T09 | Check unavailable service | Unavailable/inactive state clearly displayed | Fill after run | |
| T10 | Run disk analysis | Usage and largest project items displayed | Fill after run | |
| T11 | Maintenance dry run | Demo files listed; confirmation required before moving | Fill after run | |
| T12 | Enter invalid main-menu option | Error shown and menu reappears | Fill after run | |

## Syntax validation
```bash
for f in *.sh; do bash -n "$f" && echo "PASS: $f" || echo "FAIL: $f"; done
```

## Debugging
Use `bash -x script_name.sh` to trace commands when diagnosing a problem. Record one real error encountered during development, its cause, and the correction made.
