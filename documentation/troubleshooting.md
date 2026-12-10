
# Summit Administration - Troubleshooting

## Overview

During the Summit Linux server, there were technicalities encountered and resolved. This document highlights the problems, solutions, and lessons learned throughout the project.

## Issue 1 - Department File Permissions

**Problem:**  
Attempting to modify multiple department files resulted in an error.

**Cause:**  
The current user did not have permission to access the restricted directories before the command was executed with sudo.

**Solution:**  
Used sudo with individual file paths to modify the permissions.

**Result:**  
Successfully configured department file permissions.

## Issue 2 - SSH Key Authentication

**Problem:**  
The SSH connection failed because the private key  was not located.

**Cause:**  
The SSH command was executed from the Ubuntu server instead of the Mac computer where the private key was stored.

**Solution:**  
Executed the SSH command from the macOS terminal using the correct private key.

**Result:**  
Successfully established a secure SSH connection.


## Lessons Learned

- Verify command syntax before execution.
- Understand Linux file ownership and permissions.

## Conclusion

Troubleshooting these issues improved my understanding of Linux administration, security, scripting, and problem-solving.

---

[Return to README](../README.md)
