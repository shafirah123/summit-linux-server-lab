
# Summit Administration - Implementation

## 1. Server Setup

Installed Ubuntu Server using UTM and configured the hostname, administrative account, and network connection.

Updated the server:

```bash
sudo apt update
sudo apt upgrade -y
```

Verified the server configuration:

```bash
hostnamectl
ip addr
```

## 2. User and Group Management

Created five department groups and ten employee accounts.

Example of creating a department group and employee:

```bash
sudo groupadd summit_it
sudo adduser acole
sudo usermod -aG summit_it acole
```

Verified group membership:

```bash
id acole
```

Administrative privileges were assigned to an authorized IT employee.

## 3. File and Directory Permissions

Created separate directories for each department under `/srv/summit`.

Example of configuring the IT directory:

```bash
sudo mkdir -p /srv/summit/it
sudo chown root:summit_it /srv/summit/it
sudo chmod 2770 /srv/summit/it
```

Tested department permissions to ensure employees could access authorized files but not restricted departments.

## 4. SSH Configuration

Configured secure remote access from macOS using SSH keys.

Security settings included:

- Disabled root SSH login.
- Disabled password authentication.
- Enabled public key authentication.
- Limited authentication attempts.

Verified the SSH configuration:

```bash
sudo sshd -t
sudo systemctl status ssh
```

## 5. Firewall Configuration

Configured UFW to restrict incoming network traffic while allowing SSH connections.

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw enable
```

Verified firewall rules:

```bash
sudo ufw status verbose
```

## 6. Security Hardening

Installed Fail2Ban and configured automatic security updates.

```bash
sudo apt install fail2ban -y
sudo apt install unattended-upgrades -y
```

Verified Fail2Ban:

```bash
sudo fail2ban-client status sshd
```

Reviewed SSH authentication logs:

```bash
sudo journalctl -u ssh
```

## 7. System Monitoring

Used Linux commands to monitor server performance and manage system resources.

| Command | Purpose |
|---|---|
| uptime | Check server uptime |
| free -h | Monitor memory usage |
| df -h | Monitor disk space |
| htop | Monitor running processes |
| ps aux | View running processes |
| systemctl | Manage system services |

Tested process termination and service recovery using a controlled test process and the Cron service.

## 8. Backup Automation

Created a Bash script to back up department files.

Backup location:

`/backup/summit`

Executed the backup script:

```bash
sudo /opt/summit/scripts/backup.sh
```

Configured Cron to perform daily backups at 2:00 AM.

Verified the scheduled task:

```bash
sudo crontab -l
```

Tested file recovery by restoring a missing department file from a backup archive.

## Results

- Successfully configured an Ubuntu server.
- Created five department groups and ten employee accounts.
- Implemented department-based file permissions.
- Secured remote access using SSH keys.
- Configured firewall and security monitoring.
- Monitored system resources and managed services.
- Automated backups and tested file recovery.

---

[Return to README](../README.md)
