# Open Source Software Audit: Git (VCS)
### Capstone Project | OSS NGMC Course (Units 1-5)
**Student:** Akshat Sharma  
**Registration Number:** 24BSA10007
**Institution:** Vellore Institute of Technology (VIT) Bhopal  
**Specialization:** Cloud Computing and Automation  

---

## 1. Project Overview
This repository contains the technical artifacts for "The Open Source Audit" capstone project. The objective of this audit is to conduct a structured evaluation of **Git**, a distributed version control system. This project explores the intersection of open-source philosophy, Linux system integration, and automation through shell scripting.

The audit covers:
* **A. Origin & Philosophy:** Analysis of the GPL v2 license and the "Four Freedoms."
* **B. Linux Footprint:** Documentation of Git's integration within the Ubuntu Filesystem Hierarchy Standard (FHS).
* **C. The FOSS Ecosystem:** Mapping dependencies and Git’s role in modern DevOps.
* **D. Comparison:** A critical analysis of Git versus proprietary alternatives like Perforce.

---

## 2. Shell Script Specifications (40 Marks)
Following the "Automation and Transparency" requirements of the project, five functional bash scripts have been developed. These scripts demonstrate practical Linux skills and an understanding of how open-source tools interact with the command line.

### [Script 1] System Identity Report
* **Filename:** `script1.sh`
* **Logic:** Uses command substitution to pull live metadata from the kernel and OS distribution.
* **Key Commands:** `uname -r`, `lsb_release`, `whoami`, `uptime`.

### [Script 2] FOSS Package Inspector
* **Filename:** `script2.sh`
* **Logic:** Interfaces with the `dpkg` package manager to verify installation status and provides a philosophical context for the software choice using a `case` statement.
* **Key Commands:** `dpkg -s`, `dpkg-query`.

### [Script 3] Directory & Permission Auditor
* **Filename:** `script3.sh`
* **Logic:** Implements a `for` loop to iterate through system directories (`/etc`, `/usr/bin`, etc.), auditing permissions and disk usage to ensure compliance with the Principle of Least Privilege.
* **Key Commands:** `ls -ld`, `awk`, `du -sh`.

### [Script 4] Log File Analyzer
* **Filename:** `script4.sh`
* **Logic:** Uses a `while-read` loop to parse system logs for specific keywords (e.g., "error" or "commit") without high memory overhead.
* **Key Commands:** `while read`, `grep`, `tail`.

### [Script 5] Open Source Manifesto Generator
* **Filename:** `script5.sh`
* **Logic:** An interactive script using `read` to capture user input and `>` redirection to generate a persistent, dated manifesto file in `.txt` format.

---

## 3. Installation & Usage
To audit these scripts on a Linux environment (Ubuntu recommended):

1.  **Clone the Repository:**
    ```bash
    git clone <your-repository-url>
    cd <repository-name>
    ```

2.  **Make Scripts Executable:**
    ```bash
    chmod +x *.sh
    ```

3.  **Run Scripts:**
    ```bash
    ./script1.sh
    ./script2.sh
    ./script3.sh
    ./script4.sh /var/log/syslog error
    ./script5.sh
    ```

---

## 4. Technical Audit Details
* **Target Software:** Git
* **License:** GNU GPL v2 (Copyleft)
* **Environment:** Ubuntu 22.04 LTS / Linux Kernel
* **Shell:** GNU Bash 5.0+

---

## 5. Submission Compliance Checklist
As per the **VITyarthi** evaluation pipeline:
- [x] **Project Report:** 12-16 page PDF follows the Section 3 structure.
- [x] **Plagiarism Check:** All text is original writing; no content is copied from external sources.
- [x] **Functional Scripts:** All 5 scripts are tested and include "over-the-top" commenting for maximum marks.
- [x] **README:** This file is present in the root directory.
- [x] **Repository Status:** Set to **Public** for evaluator access.

---

## 6. License
The code in this repository is shared under the **MIT License**. The written report remains the intellectual property of the author for academic submission.

---
*Project for the OSS NGMC Course Capstone Project - March 2026*