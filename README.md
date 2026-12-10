
# Summit Administration | Linux Server Administration & Security Hardening

## Project Overview

Summit Administration is a virtual corporate Linux server environment designed to demonstrate practical system administration, security, access management, system monitoring, and backup automation.

The project replicates a small business IT infrastructure consisting of five departments and ten employee accounts. The environment was configured, secured, monitored, and tested using Ubuntu Server.

## Project Objectives

- Deploy and configure an Ubuntu Server using UTM.
- Manage employee accounts and departmental security groups.
- Implement role based access control and file permissions.
- Configure secure remote administration using SSH.
- Protect the server using UFW and Fail2Ban.
- Configure automatic security updates.
- Monitor system resources and manage services.
- Automate backups using Bash and Cron.
- Perform backup restoration and recovery testing.

## Technologies Used

| Technology | Purpose |
|---|---|
| Ubuntu Server | Linux operating system |
| UTM | Virtualization |
| Bash | Scripting/automation |
| OpenSSH | Secure remote administration |
| UFW | Firewall management |
| Fail2Ban | Intrusion prevention |
| Cron | Task scheduling |
| Htop | System monitoring |
| Systemd | Service management |
| Unattended Upgrades | Automatic security updates |
| Tar | Backup compression and recovery |
| GitHub | Project documentation |

## Lab Environment

| Component | Configuration |
|---|---|
| Organization | Summit Administration |
| Operating System | Ubuntu Server 26.04.1 LTS |
| Architecture | ARM64 |
| Hostname | summitsvr01 |
| Administrator | summitadmin |
| Server IP Address | 192.168.64.4 |
| Client | macOS |
| Virtualization Platform | UTM |
| Departments | 5 |
| Employee Accounts | 10 |

## Organizational Structure

| Department | Security Group | Employees |
|---|---|---|
| Information Technology | summit_it | 2 |
| Human Resources | summit_hr | 2 |
| Finance | summit_finance | 2 |
| Operations | summit_operations | 2 |
| Marketing | summit_marketing | 2 |

Each department was assigned a Linux security group and a restricted directory to prevent unauthorized access to other departments.

## Project Implementation

### Part 1 - Ubuntu Server Installation

- Installed Ubuntu Server using UTM.
- Configured the server hostname and administrative account.
- Verified operating system and network configuration.

### Part 2 - Initial Server Configuration

- Installed system updates.
- Verified network connectivity.
- Configured and verified the SSH service.
- Reviewed system hardware and available resources.

### Part 3 - User and Group Management

- Created five departmental security groups.
- Created ten employee accounts.
- Assigned employees to their respective departments.
- Configured and tested administrative privileges.

### Part 4 - File and Directory Permissions

- Created dedicated departmental directories.
- Configured group ownership and file permissions.
- Implemented the SetGID permission.
- Tested authorized and unauthorized file access.

### Part 5 - SSH Configuration and Security

- Configured remote access from macOS.
- Implemented SSH key-based authentication.
- Disabled root login and password authentication.
- Configured authentication attempt limits.
- Verified secure remote access.

### Part 6 - Firewall Configuration

- Configured the UFW firewall.
- Implemented default-deny incoming traffic policies.
- Allowed authorized SSH traffic.
- Tested permitted and blocked network connections.

### Part 7 - Security Hardening

- Installed and configured Fail2Ban.
- Configured SSH authentication monitoring.
- Tested manual IP banning and unbanning.
- Configured automatic security updates.
- Reviewed authentication and security logs.

### Part 8 - System Monitoring and Service Management

- Monitored CPU, memory, and disk utilization.
- Installed and utilized Htop.
- Identified and managed running processes.
- Simulated and recovered from a service outage.
- Performed disk usage analysis.

### Part 9 - Backup and Recovery Automation

- Created a secure backup directory.
- Developed a Bash backup script.
- Generated timestamped compressed backup archives.
- Automated daily backups using Cron.
- Configured backup execution logging.
- Tested file restoration and data integrity.

## Security Controls

| Security Control | Implementation |
|---|---|
| Access Control | Department-based security groups |
| File Security | Linux ownership and permissions |
| Privilege Management | Restricted sudo access |
| Remote Access | SSH key-based authentication |
| Root SSH Login | Disabled |
| SSH Password Authentication | Disabled |
| Firewall | UFW |
| Intrusion Prevention | Fail2Ban |
| Patch Management | Unattended Upgrades |
| Backup Security | Restricted backup directory |

## Project Documentation

- [Server Architecture](documentation/server-architecture.md)
- [Implementation](documentation/implementation.md)
- [Security Hardening](documentation/security.md)
- [Troubleshooting](documentation/troubleshooting.md)

## Scripts and Configurations

- [Bash Backup Script](scripts/backup.sh)
- [SSH Hardening Configuration](configurations/ssh-hardening.conf)
- [Fail2Ban Configuration](configurations/fail2ban-jail.local)
- [Backup Cron Schedule](configurations/backup-crontab.txt)

## Project Screenshots

The project includes 33 screenshots documenting server configuration, security implementation, administrative testing, system monitoring, and backup recovery.

[View Project Screenshots](screenshots/)

## Skills Demonstrated

- Linux System Administration
- User and Group Management
- Role-Based Access Control
- File and Directory Permissions
- Network Troubleshooting
- SSH Administration
- Firewall Configuration
- Security Hardening
- System Monitoring
- Service Management
- Bash Scripting
- Task Automation
- Backup and Recovery
- Technical Documentation
- Technical Troubleshooting

## Project Outcome

Successfully implemented a functional Linux server environment with departmental access controls, secure remote administration, firewall protection, security monitoring, and automated backup capabilities.

This project strengthened my understanding of Linux administration, infrastructure security, troubleshooting, and automation through hands-on implementation and testing.

## Lab Limitations

This environment was developed for educational and portfolio purposes. Backups are stored locally, and the infrastructure uses simulated organizational data rather than production resources.

## Author

**Shafirah Lamerique**

Information Technology | Linux System Administration | IT Infrastructure

University of Massachusetts Boston

- [LinkedIn](https://www.linkedin.com/in/shafirah-lamerique-a35465242)
- [GitHub](https://github.com/shafirah123)
