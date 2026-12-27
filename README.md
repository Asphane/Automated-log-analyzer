# Automated Linux Log Analyzer & SSH Security Monitor

**A Bash-based Linux automation project for log analysis, SSH authentication monitoring, automated reporting, and continuous integration.**

![Linux](https://img.shields.io/badge/Linux-Ubuntu-E95420?logo=ubuntu&logoColor=white)
![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white)
![AWS](https://img.shields.io/badge/Cloud-AWS%20EC2-FF9900?logo=amazonaws&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue)

## Overview

The **Automated Linux Log Analyzer** is a hands-on Linux and DevOps project developed to automate system log analysis and identify suspicious SSH authentication activity.

The project uses Bash scripting to process log files, count errors and warnings, detect repeated failed SSH login attempts, and generate timestamped reports automatically.

It runs on an Ubuntu Linux environment hosted on **AWS EC2**, with Cron handling scheduled execution and GitHub Actions providing automated syntax checks and testing.

The primary objective was to build a practical automation workflow while developing hands-on experience with Linux administration, shell scripting, log processing, cloud infrastructure, scheduling, version control, and CI/CD.

## Key Features

- **Automated Log Analysis:** Extracts and counts total log entries, errors, warnings, and failed SSH authentication attempts.
- **SSH Security Monitoring:** Identifies IP addresses associated with repeated failed login attempts.
- **Configurable Alert Threshold:** Flags suspicious IP addresses when failed authentication attempts reach the configured threshold.
- **Automated Report Generation:** Generates timestamped text reports containing log-analysis results.
- **Scheduled Execution:** Uses Linux Cron to execute the reporting script automatically every day.
- **Input Validation:** Handles missing and empty log files.
- **Automated Testing:** Uses Bash test scripts to validate expected output and return appropriate exit codes.
- **Continuous Integration:** Uses GitHub Actions to check Bash syntax and execute automated tests on pushes and pull requests.

## Architecture

```text
                  AWS EC2 - Ubuntu Linux
                           |
                           v
                    Cron Scheduler
                     (9 AM IST)
                           |
                           v
                    daily_report.sh
                           |
                           v
                    log_analyzer.sh
                           |
                +----------+----------+
                |                     |
                v                     v
          error_counter.sh     ssh_failure_detector.sh
                |                     |
                v                     v
          sample.log             ssh_test.log
                |                     |
                v                     v
          Error / Warning       Failed Login
          Analysis              IP Analysis
                |                     |
                +----------+----------+
                           |
                           v
                    Timestamped Reports
                           |
                           v
                       reports/
```

## Project Structure

```text
automated-log-analyzer/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── config/
│   └── config.sh
│
├── logs/
│   ├── sample.log
│   └── ssh_test.log
│
├── reports/
│   └── .gitkeep
│
├── scripts/
│   ├── error_counter.sh
│   ├── ssh_failure_detector.sh
│   ├── log_analyzer.sh
│   └── daily_report.sh
│
├── tests/
│   └── test_logs.sh
│
├── .gitignore
└── README.md
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Operating system |
| AWS EC2 | Cloud-hosted Linux environment |
| Bash | Automation and scripting |
| AWK | Log parsing and field extraction |
| grep | Pattern matching and filtering |
| sort / uniq | IP aggregation and counting |
| Cron | Scheduled execution |
| Git | Version control |
| GitHub | Source-code hosting |
| GitHub Actions | Continuous integration |

## How It Works

### 1. Error and Warning Analysis

The `error_counter.sh` script processes the supplied log file and calculates:

- Total number of log entries.
- Number of ERROR messages.
- Number of WARNING messages.
- Number of failed SSH authentication attempts.

It also validates whether the input log file exists and contains data.

Run:

```bash
bash scripts/error_counter.sh
```

To analyze another log file:

```bash
bash scripts/error_counter.sh logs/empty_test.log
```

### 2. SSH Failure Detection

The `ssh_failure_detector.sh` script identifies failed SSH authentication attempts and groups them by source IP address.

It uses AWK associative arrays to count repeated failures and compares each IP's count against an alert threshold.

Example:

```text
======================================
       SSH SECURITY ANALYZER
======================================
Alert threshold: 3 failed attempts

IP: 192.168.1.20 | Failed attempts: 4
SECURITY ALERT: Suspicious activity detected!

IP: 192.168.1.30 | Failed attempts: 2
STATUS: Normal

IP: 192.168.1.40 | Failed attempts: 1
STATUS: Normal

======================================
       ANALYSIS COMPLETED
======================================
```

Run:

```bash
bash scripts/ssh_failure_detector.sh
```

### 3. Centralized Log Analysis

The `log_analyzer.sh` script acts as the central orchestration script.

It executes the individual analysis scripts and combines their outputs into a single analysis workflow.

Run:

```bash
bash scripts/log_analyzer.sh
```

### 4. Automated Report Generation

The `daily_report.sh` script:

1. Identifies the project directories.
2. Generates a timestamp for the report.
3. Creates the reports directory if necessary.
4. Executes the central analyzer.
5. Saves the output to a timestamped text file.
6. Records whether report generation succeeded or failed.

Run manually:

```bash
bash scripts/daily_report.sh
```

Example report filename:

```text
report_2026-12-27_14-25-01.txt
```

### 5. Scheduled Execution Using Cron

Cron automates report generation without requiring manual execution.

The project was configured to generate reports every day at **9:00 AM IST**.

Cron expression:

```bash
30 3 * * * /bin/bash /home/ubuntu/linux-practice/02-automated-log-analyzer/scripts/daily_report.sh >> /home/ubuntu/linux-practice/02-automated-log-analyzer/reports/cron_execution.log 2>&1
```

The EC2 instance uses UTC, so 03:30 UTC corresponds to 09:00 IST.

Check scheduled jobs:

```bash
crontab -l
```

Check the execution log:

```bash
cat reports/cron_execution.log
```

**Note:** The EC2 instance must be running at the scheduled execution time.

## Automated Testing

The project includes a Bash-based test suite located in `tests/test_logs.sh`.

The current suite validates seven conditions:

| Test | Expected result |
|---|---|
| Total log entries | 10 |
| Error count | 3 |
| Warning count | 2 |
| Failed SSH attempts | 3 |
| Suspicious IP detection | Correct IP and count |
| Security alert detection | Alert generated |
| Normal IP detection | Normal status identified |

Run the test suite:

```bash
bash tests/test_logs.sh
```

Expected summary:

```text
================================
           TEST SUMMARY
================================
Passed: 7
Failed: 0
RESULT: ALL TESTS PASSED
```

The script uses exit codes to communicate the result:

- `0` — All tests passed.
- `1` — One or more tests failed.

The project also implements input validation for missing and empty log files. These failure scenarios have been manually verified.

## Continuous Integration with GitHub Actions

The project includes a GitHub Actions workflow at:

```text
.github/workflows/ci.yml
```

The workflow is triggered by:

- Push events.
- Pull request events.

It performs the following checks:

1. Checks out the repository.
2. Runs Bash syntax validation on the scripts.
3. Executes the automated test suite.
4. Reports the workflow result.

This helps identify syntax errors and test failures before changes are accepted into the project.

## Running the Project

### Prerequisites

- Ubuntu Linux or another compatible Linux distribution.
- Bash.
- Git.
- AWS EC2 instance (optional if running locally).
- GitHub account (for repository hosting and CI).

### Clone the repository

```bash
git clone https://github.com/Asphane/Automated-log-analyzer.git
```

Navigate into the project:

```bash
cd Automated-log-analyzer
```

Execute the analysis:

```bash
bash scripts/log_analyzer.sh
```

Generate a report:

```bash
bash scripts/daily_report.sh
```

Run automated tests:

```bash
bash tests/test_logs.sh
```

## What I Learned

Building this project provided practical experience with:

- Linux command-line operations and filesystem management.
- Bash scripting, variables, functions, conditions, and exit statuses.
- Log processing using `grep`, `awk`, `sort`, and `uniq`.
- IP-based SSH authentication failure analysis.
- Linux process automation and Cron scheduling.
- AWS EC2 instance provisioning and SSH connectivity.
- Error handling and input validation.
- Automated testing and debugging.
- Git version control and GitHub repository management.
- GitHub Actions and CI workflow configuration.

## Future Improvements

Potential enhancements include:

- Analyze actual system authentication logs such as `/var/log/auth.log`.
- Support configurable log paths and alert thresholds through configuration files.
- Add email or notification alerts for suspicious SSH activity.
- Introduce log rotation and report retention policies.
- Expand automated tests to cover missing files, empty files, and malformed log entries.
- Add structured JSON report generation.
- Integrate monitoring dashboards and additional security checks.

## GitHub Actions – CI Pipeline

The project uses GitHub Actions to automatically validate Bash syntax and execute the automated test suite whenever code is pushed or a pull request is created.

![GitHub Actions CI Success](docs/images/github-actions-success.png)

## Author

**Bisakh Patra**

- GitHub: [@Asphane](https://github.com/Asphane)
- Project: [Automated Linux Log Analyzer](https://github.com/Asphane/Automated-log-analyzer)

---

*Built as a hands-on Linux, Bash scripting, AWS, and DevOps learning project.*
