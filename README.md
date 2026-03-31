 # Open Source Audit — Python

**Course:** Open Source Software Technologies  
**Institute:** VITyarthi  
**Student Name:** Debadrita Pal 
**Roll Number:** 24BCE10579 
**GitHub:** https://github.com/DebTheDevV/oss-audit-24BCE10579

---

## Chosen Software

**Python (CPython)**  
- **License:** Python Software Foundation License (PSF)  
- **Category:** General-Purpose Programming Language  
- **First Released:** 1991 by Guido van Rossum  
- **Current Version:** Python 3.12  
- **Official Site:** https://www.python.org  

Python was chosen because it is one of the most widely used open-source programming languages in the world . it is governed by non profit foundation and follows the four pillars of freedom

---

## Repository Structure

```
open-source-audit/
├── README.md                        ← You are here
├── script1_system_identity.sh       ← System Identity Report
├── script2_package_inspector.sh     ← FOSS Package Inspector
├── script3_disk_auditor.sh          ← Disk and Permission Auditor
├── script4_log_analyzer.sh          ← Log File Analyzer
└── script5_manifesto_generator.sh   ← Open Source Manifesto Generator
```

---

## Dependencies

All scripts are written in **Bash** and use only standard Linux utilities.  
No additional software needs to be installed beyond a base Ubuntu system.

---

## How to Run — Step by Step

### Step 0 — Clone  repository

```bash
git clone https://github.com/DebTheDevV/oss-audit-24BCE10579.git
cd open-source-audit
```

### Step 1 — Make all scripts executable
Do this once after cloning:

```bash
chmod +x script1.sh
chmod +x script2.sh
chmod +x script3.sh
chmod +x script4.sh
chmod +x script5.sh
```

Or all at once:

```bash
chmod +x *.sh
```

---

### Script 1—System Identity Report

**File:** `script1.sh`

**Description:**  
Displays a welcome screen showing key information about the Linux system ,the OS distribution name, kernel version, currently logged-in user, home directory, system uptime, and current date and time. Also prints a message stating which open-source license covers the OS and Python.

**Shell concepts used:** variables, `echo`, command substitution `$()`, output formatting

**Run:**
```bash
bash script1.sh
```

---

### Script 2 — FOSS Package Inspector

**File:** `script2.sh`

**Description:**  
Checks whether Python 3 is installed on the system using `dpkg`. If installed, it displays the version, install path, and package metadata. Uses a `case` statement to print a short open-source philosophy note about the package. Handles the case where Python is not installed by showing install instructions.

**Shell concepts used:** `if-then-else`, `case` statement, `dpkg -l`, pipe `|`, `grep`

**Run:**
```bash
bash script2.sh
```

**No arguments needed.** The package name (`python3`) is set inside the script.

---

### Script 3 — Disk and Permission Auditor

**File:** `script3.sh`

**Description:**  
Loops through a predefined list of important Linux system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, `/usr/lib`) and reports the permissions, owner, and disk usage of each one. Also searches for Python-specific directories and reports their details. Uses `ls -ld` and `awk` to extract permission fields, and `du -sh` for disk usage.

**Shell concepts used:** `for` loop, `ls -ld`, `awk`, `cut`, `du -sh`, `if-then-else`

**Run:**
```bash
bash script3.sh
```

**No arguments needed.**

---

### 🔍 Script 4 — Log File Analyzer

**File:** `script4.sh`

**Description:**  
Reads a log file line by line using a `while read` loop and counts how many lines contain a specified keyword (default: `error`). Prints a summary with the total count and the last 5 matching lines. If no log file is provided as an argument, the script automatically searches for a readable system log on Ubuntu (`/var/log/syslog`, `/var/log/auth.log`, etc.). If none is found, it creates a sample log file at `/tmp/python_audit_sample.log` to demonstrate functionality.

**Shell concepts used:** `while read` loop, `if-then` inside loop, counter variables, command-line arguments `$1`, `tail`, `grep`

**Run (auto-detect log file):**
```bash
bash script4.sh
```

**Run (specify your own log file):**
```bash
bash script4.sh /var/log/syslog
```

**Run (specify log file AND keyword):**
```bash
bash script4.sh /var/log/syslog warning
```

> 💡 **Note:** Reading `/var/log/syslog` may require `sudo` on some Ubuntu systems:
> ```bash
> sudo bash script4_log_analyzer.sh /var/log/syslog error
> ```

---

###Script 5 — Open Source Manifesto Generator

**File:** `script5.sh`

**Description:**  
An interactive script that asks the user three questions about open-source software, then composes a personalised open-source philosophy statement using their answers and saves it to a `.txt` file named `manifesto_[username].txt`. Demonstrates the `read` command for user input, string concatenation, writing to files with `>` and `>>`, and the `date` command. The alias concept is demonstrated and explained inside the script's comments.

**Shell concepts used:** `read` for user input, string concatenation, `>` and `>>` file writing, `date` command, alias concept

**Run:**
```bash
bash script5.sh
```

**The script will ask you three questions interactively:**
```
1. Name one open-source tool you use every day:
2. In one word, what does 'freedom' mean to you?
3. Name one thing you would build and share freely:
```

**Output file:** `manifesto_[your-username].txt` is saved in the current directory.  
**View it anytime with:**
```bash
cat manifesto_$(whoami).txt
```

---
---

##  Notes

- All scripts were written for **Ubuntu Linux** (Debian-based systems)
- Scripts use `dpkg` — they will not work unmodified on RHEL/Fedora (which uses `rpm`)
- Every script is fully commented — each section explains what it does and which concept it uses
- The report PDF/DOCX is submitted separately and is not included in this repository

---

## 📜 License

This project is submitted as coursework for the Open Source Software Technologies course of VITyarthi at VIt Bhopal.  
The shell scripts are original work by `Debadrita Pal` (`[24BCE10579]`).

The software audited — **Python** — is licensed under the  
[Python Software Foundation License (PSF)](https://www.python.org/psf/license/)

