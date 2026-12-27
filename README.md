# Automated Linux Log Analyzer & SSH Security Monitor

<p align="center">
  <strong>A Bash-based Linux automation project for system log analysis, SSH security monitoring, automated reporting, and CI/CD.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Linux-Ubuntu-E95420?logo=ubuntu&logoColor=white" alt="Ubuntu">
  <img src="https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white" alt="Bash">
  <img src="https://img.shields.io/badge/Cloud-AWS%20EC2-FF9900?logo=amazonaws&logoColor=white" alt="AWS EC2">
  <img src="https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white" alt="GitHub Actions">
</p>

---

## Overview

The **Automated Linux Log Analyzer** is a hands-on DevOps project developed to automate Linux log analysis, monitor SSH authentication failures, and generate system activity reports.

Built using Bash scripting and deployed on an Ubuntu Linux environment hosted on **AWS EC2**, the project processes log files, identifies errors and warnings, detects repeated failed SSH login attempts, and generates timestamped reports.

The solution uses Linux Cron for scheduled execution and GitHub Actions for automated syntax validation and testing.

This project was developed to gain practical experience with Linux administration, shell scripting, cloud infrastructure, log processing, automation, version control, and Continuous Integration (CI).

## Project Highlights

- Automated analysis of Linux log files.
- Error, warning, and failed SSH login counting.
- IP-based SSH authentication failure detection.
- Configurable threshold-based security alerts.
- Automated timestamped report generation.
- Daily scheduled execution using Cron.
- Input validation for missing and empty log files.
- Bash-based automated testing.
- GitHub Actions CI workflow for syntax checks and test execution.
- Deployment and hands-on testing on AWS EC2 Ubuntu.

## Project Architecture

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
             sample.log            ssh_test.log
                 |                     |
                 v                     v
          Error / Warning        SSH Failure Analysis
              Analysis              by IP Address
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
├── docs/
│   └── images/
│       ├── log-analysis-output.png
│       └── github-actions-success.png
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

| Technology | Application |
|---|---|
| Ubuntu Linux | Linux execution environment |
| AWS EC2 | Cloud-hosted Ubuntu instance |
| Bash | Automation and scripting |
| AWK | Log parsing and IP extraction |
| grep | Pattern matching and filtering |
| sort / uniq | IP aggregation and counting |
| Cron | Scheduled report generation |
| Git | Version control |
| GitHub | Source-code hosting |
| GitHub Actions | Continuous Integration |

---

## Core Components

### 1. Error and Warning Analyzer

**Script:** `scripts/error_counter.sh`

Processes log files and extracts:

- Total log entries.
- Number of ERROR messages.
- Number of WARNING messages.
- Number of failed SSH authentication attempts.

Includes input validation to detect missing and empty log files.

Execute:

```bash
bash scripts/error_counter.sh
```

You can also provide a different log file:

```bash
bash scripts/error_counter.sh logs/empty_test.log
```

### 2. SSH Failure Detection

**Script:** `scripts/ssh_failure_detector.sh`

Analyzes failed SSH authentication attempts and groups them by source IP address.

It uses AWK associative arrays to count failed attempts and compares the results against an alert threshold.

Example output:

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

Execute:

```bash
bash scripts/ssh_failure_detector.sh
```

### 3. Centralized Log Analysis

**Script:** `scripts/log_analyzer.sh`

Acts as the central orchestration script, executing the individual analysis scripts and combining their outputs into one workflow.

Execute:

```bash
bash scripts/log_analyzer.sh
```

### 4. Automated Report Generation

**Script:** `scripts/daily_report.sh`

Generates timestamped reports containing the results of the analysis.

The script:

1. Identifies the project directories.
2. Generates a timestamp.
3. Creates the reports directory if necessary.
4. Executes the central analyzer.
5. Saves the analysis output.
6. Records the report generation status.

Execute manually:

```bash
bash scripts/daily_report.sh
```

Example report filename:

```text
report_2026-12-27_14-25-01.txt
```

### 5. Scheduled Automation Using Cron

Cron is configured to execute the daily reporting script automatically at **9:00 AM IST**.

Cron expression:

```bash
30 3 * * * /bin/bash /home/ubuntu/linux-practice/02-automated-log-analyzer/scripts/daily_report.sh >> /home/ubuntu/linux-practice/02-automated-log-analyzer/reports/cron_execution.log 2>&1
```

The EC2 instance uses UTC, so 03:30 UTC corresponds to 09:00 IST.

Verify the scheduled job:

```bash
crontab -l
```

Inspect execution logs:

```bash
cat reports/cron_execution.log
```

**Note:** The EC2 instance must be running at the scheduled execution time.

---

## Project Execution

The following screenshot demonstrates the log analyzer executing on an Ubuntu EC2 instance, including log analysis and SSH security monitoring.

![Log Analysis Output](docs/images/log-analysis-output.png)

---

## Automated Testing

The project includes a Bash-based test suite in `tests/test_logs.sh`.

The current automated suite validates seven conditions:

| Test case | Expected result |
|---|---|
| Total log entries | 10 |
| Error count | 3 |
| Warning count | 2 |
| Failed SSH attempts | 3 |
| Suspicious IP detection | Correct IP and count |
| Security alert detection | Alert generated |
| Normal IP detection | Normal status identified |

Run the tests:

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

The test script uses exit codes:

- `0` – All tests passed.
- `1` – One or more tests failed.

Missing-file and empty-file validation have also been manually verified.

## Continuous Integration – GitHub Actions

The project integrates GitHub Actions to automate Bash syntax validation and test execution.

**Workflow file:** `.github/workflows/ci.yml`

The workflow is triggered by:

- Push events.
- Pull request events.

It performs the following operations:

1. Checks out the repository.
2. Runs Bash syntax checks on project scripts.
3. Executes the automated test suite.
4. Reports the workflow status.

### Successful CI Execution

The following screenshot shows a successful GitHub Actions workflow run triggered after pushing the project to GitHub.

![GitHub Actions CI Success](docs/images/github-actions-success.png)

---

## Running the Project Locally

### Prerequisites

- Ubuntu Linux or another compatible Linux distribution.
- Bash.
- Git.
- Standard Linux utilities such as grep, awk, sort, and uniq.
- AWS EC2 is optional if running locally.

### Clone the repository

```bash
git clone https://github.com/Asphane/Automated-log-analyzer.git
```

Navigate into the project:

```bash
cd Automated-log-analyzer
```

Run the central analyzer:

```bash
bash scripts/log_analyzer.sh
```

Generate a report:

```bash
bash scripts/daily_report.sh
```

Execute automated tests:

```bash
bash tests/test_logs.sh
```

---

## Key Learnings

Through this project, I gained practical experience in:

- Linux command-line operations and filesystem management.
- Bash scripting, variables, functions, conditional statements, and exit codes.
- Log processing using grep, AWK, sort, and uniq.
- SSH authentication failure analysis and IP-based monitoring.
- Linux Cron scheduling and task automation.
- AWS EC2 provisioning and SSH connectivity.
- Input validation and error handling.
- Automated testing and debugging.
- Git version control and GitHub repository management.
- GitHub Actions and CI workflow implementation.

## Future Enhancements

Potential improvements include:

- Analyze actual Linux authentication logs such as `/var/log/auth.log`.
- Support configurable log paths and alert thresholds.
- Implement email or notification alerts for suspicious SSH activity.
- Add log rotation and report retention policies.
- Expand automated testing for malformed and unexpected log entries.
- Generate structured JSON reports.
- Integrate monitoring dashboards and additional security checks.

---

## Author

**Bisakh Patra**

- GitHub: [@Asphane](https://github.com/Asphane)
- Repository: [Automated Linux Log Analyzer](https://github.com/Asphane/Automated-log-analyzer)

---

<p align="center">
  <strong>Built with Bash, Linux, AWS EC2, and GitHub Actions.</strong>
  <br>
  <sub>A hands-on project in Linux automation and DevOps engineering.</sub>
</p>
