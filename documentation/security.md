
# Summit Administration - Overall Security

## Overview

During this project, I encountered several technical issues while configuring the Linux server. This document explains the problems, how I identified their causes, and the steps I took to resolve them.


## 1. User Access Control

- Created individual employee accounts.
- Assigned employees to department security groups.
- Restricted administrative privileges to authorized users.
- Configured department based file permissions.

These measures help prevent employees from accessing unauthorized department resources.

## 2. SSH Security

SSH was configured to provide secure remote administration.

| Setting | Configuration |
|---|---|
| Root Login | Disabled |
| Password Authentication | Disabled |
| Public Key Authentication | Enabled |
| Maximum Authentication Attempts | 3 |
| Empty Passwords | Disabled |
| SSH Port | 22 |

Successfully tested SSH key authentication and verified that password based authentication was rejected.

## 3. Firewall Protection

UFW was configured to control incoming and outgoing network traffic.

| Rule | Configuration |
|---|---|
| Incoming Traffic | Deny |
| Outgoing Traffic | Allow |
| SSH (Port 22) | Allow |

Firewall testing confirmed that SSH connections were allowed while an unauthorized connection to port 8080 was blocked.

## 4. Fail2Ban

Fail2Ban was installed to monitor SSH authentication failures and temporarily block IP addresses following repeated matching failures.

| Setting | Configuration |
|---|---|
| Maximum Retries | 3 |
| Ban Duration | 10 minutes |
| Monitoring Period | 10 minutes |
| Protected Service | SSH |

Manual IP banning and unbanning were successfully tested.

## 5. Automatic Security Updates

Unattended Upgrades was configured to automatically install security updates and reduce exposure to known vulnerabilities.

## 6. Security Monitoring

System and authentication logs were reviewed to monitor server activity.

Commands used:

```bash
sudo journalctl -u ssh
sudo fail2ban-client status sshd
sudo tail /var/log/fail2ban.log
last
```

## 7. Backup Security

- Restricted backup directory access to root.
- Configured backup directory permissions to 700.
- Automated daily backups using Cron.
- Tested file restoration and recovery.

## Security Testing Results

| Security Test | Result |
|---|---|
| Authorized Department Access | Passed |
| Unauthorized Department Access Denied | Passed |
| SSH Key Authentication | Passed |
| SSH Password Authentication Denied | Passed |
| Firewall Access Testing | Passed |
| Manual Fail2Ban IP Ban and Unban | Passed |
| Backup File Recovery | Passed |

## Conclusion

The implemented security measures improved server protection, restricted unauthorized access, and provided practical experience with Linux security administration.

---

[Return to README](../README.md)
