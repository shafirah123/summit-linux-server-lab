
# Summit Administration - Server Architecture

## Overview

Summit Administration is a virtual business environment built using Ubuntu Server. The server manages employee accounts, department files, security, and automated backups.

## Lab Environment

| Component | Configuration |
|---|---|
| Operating System | Ubuntu Server |
| Virtualization | UTM |
| Host Machine | macOS |
| Server Name | summitsvr01 |
| Server IP | 192.168.64.4 |
| Administrator | summitadmin |
| Departments | 5 |
| Employee Accounts | 10 |

## Network Architecture

```mermaid
flowchart TD
    A[Mac Computer] -->|SSH| B[Ubuntu Server]
    B --> C[Users and Groups]
    B --> D[Department Files]
    B --> E[Security]
    B --> F[Backups]
```

The Ubuntu server is hosted on a Mac using UTM. Remote administration is performed through a secure SSH connection.

## Department Structure

| Department | Group | Directory |
|---|---|---|
| IT | summit_it | /srv/summit/it |
| HR | summit_hr | /srv/summit/hr |
| Finance | summit_finance | /srv/summit/finance |
| Operations | summit_operations | /srv/summit/operations |
| Marketing | summit_marketing | /srv/summit/marketing |

Each department contains two employees. Group permissions are used to restrict access to department files.

## Security Configuration

| Tool | Purpose |
|---|---|
| SSH | Secure remote access |
| UFW | Firewall protection |
| Fail2Ban | Protection against repeated authentication failures |
| Unattended Upgrades | Automatic security updates |
| Linux Permissions | Department access control |

## Backup Configuration

| Component | Configuration |
|---|---|
| Backup Source | /srv/summit |
| Backup Location | /backup/summit |
| Backup Script | backup.sh |
| Backup Schedule | Daily at 2:00 AM |
| Automation Tool | Cron |

Department files are backed up using a Bash script. File recovery was tested to verify that missing files could be restored.

## Lab Limitations

This project uses fictional employee data and local backup storage for educational purposes.

---

[Return to README](../README.md)

