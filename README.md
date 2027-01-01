 <div align="center">

# LINUX BACKUP GUARDIAN

### Automated Linux Backup & File Change Detection System

**Detect. Backup. Protect.**

</div>

## Project Overview

Linux Backup Guardian is a Bash-based Linux backup automation project designed to detect file changes, create timestamp-based backups, verify backup integrity, and maintain backup history.

It uses SHA256 checksums to identify modifications and Cron to schedule automatic monitoring.

## Key Features

- Automated backup creation
- File change detection using SHA256
- Timestamp-based backup versioning
- Automatic backup when a file is modified
- Backup integrity verification
- Backup retention policy
- Failure alert logging
- Cron-based scheduled execution

## System Architecture

```text
             Source File
                  |
                  v
          Change Detection
                  |
             File Modified?
              /       \
            No         Yes
            |           |
        No Backup    Auto Backup
                         |
                         v
                  Create TAR Archive
                         |
                         v
                  Generate SHA256
                         |
                         v
                   Log Result
                         |
                         v
                  Failure Handling
                         |
                         v
                    Alert Log
```

## Technology Stack

| Technology | Purpose |
|---|---|
| Bash | Automation and scripting |
| Linux | Operating environment |
| tar | Compressed backup creation |
| SHA256 | Integrity verification |
| Cron | Scheduled execution |
| Git & GitHub | Version control |

## Project Structure

```text
linux-backup-guardian/
├── backups/
├── config/
├── docs/
├── logs/
├── scripts/
│   ├── alert.sh
│   ├── auto_backup.sh
│   ├── backup.sh
│   ├── cleanup_backups.sh
│   └── detect_changes.sh
├── source/
│   └── important.conf
├── .gitignore
└── README.md
```

## How It Works

1. The system checks the monitored configuration file.
2. SHA256 checksum comparison detects file modifications.
3. If a change is detected, the automatic backup script runs.
4. A timestamp-based TAR archive is created.
5. A SHA256 checksum is generated for the backup.
6. Backup results and failures are recorded in log files.
7. Cron runs the automatic check every five minutes.

## Backup Retention

The cleanup script maintains a maximum of five backup archives by deleting older archives and their matching checksum files.

The cleanup script can currently be executed manually.

## Scheduling

Cron is configured to execute the automatic backup check every five minutes.

```cron
*/5 * * * * /home/mahek/linux-backup-guardian/scripts/auto_backup.sh >> /home/mahek/linux-backup-guardian/logs/cron.log 2>&1
```

## Future Improvements

- Implement backup restoration functionality.
- Support multiple files and directories.
- Add email notifications for backup failures.
- Integrate automatic backup cleanup with Cron.


## Screenshots

### Project Structure
![Project Structure](screenshots/project-structure.png)

### Backup Creation
![Backup Creation](screenshots/backup-created.png)

### SHA256 Integrity Verification
![SHA256 Verification](screenshots/checksum-verification.png)

### Cron Automation
![Cron Automation](screenshots/cron-automation.png)

### System Architecture
![Linux Backup Guardian Architecture](screenshots/architecture.png)


## Author

**Mahek Gupta**

Cloud & DevOps Engineering

- LinkedIn: https://www.linkedin.com/in/mahek-gupta-b834a8338/

