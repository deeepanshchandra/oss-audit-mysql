# The Open Source Audit: MySQL

**Author:** Deepansh Chandra | VIT Bhopal  
**Repository:** `oss-audit-[rollnumber]`  

## Project Overview
This repository contains the technical artifacts for "The Open Source Audit," a comprehensive capstone project analyzing the system architecture, historical evolution, and open-source philosophy of **MySQL**. 

The project bridges the gap between high-level application development and system-level architecture by exploring how enterprise daemons operate within a Linux ecosystem, manage process isolation, and handle data persistence securely.

## The Shell Scripts
This repository includes five functional Bash scripts designed to automate the system auditing process for a MySQL deployment on a Linux environment.

| Script Name | Purpose | Execution |
| :--- | :--- | :--- |
| `01_system_identity.sh` | Displays host OS distribution, kernel version, active user, uptime, and OS license. | Standard user |
| `02_package_inspector.sh` | Uses a case statement to verify the installation of core LAMP stack packages (MySQL, Apache, PHP). | Standard user |
| `03_disk_auditor.sh` | Loops through critical MySQL directories (`/var/lib/mysql`, etc.) to audit storage sizes and strict ownership/permissions. | Requires `sudo` |
| `04_log_analyzer.sh` | Parses the active MySQL error log (`/var/log/mysql/error.log`) to count specific system errors. | Requires `sudo` |
| `05_manifesto_gen.sh` | An interactive script that gathers user input to generate a personalized Open Source Manifesto text file. | Standard user |

## Execution Instructions

**1. Clone the repository to your local Linux environment:**
```bash
git clone [https://github.com/yourusername/oss-audit-](https://github.com/yourusername/oss-audit-)[rollnumber].git
cd oss-audit-[rollnumber]