# Log Archive Tool

This project is a command-line tool built as part of the [Log Archive Tool](https://roadmap.sh/projects/log-archive-tool) project from **roadmap.sh**. It automates the process of compressing and archiving system logs to keep the system clean while maintaining records for future reference.

## Overview

Managing logs is a critical task for system administrators. This tool simplifies the process by:
- Compressing logs into a `.tar.gz` format to save disk space.
- Organizing archives in a dedicated directory with precise timestamps.
- Maintaining an internal log file to track every archival operation.

## Prerequisites

* **Operating System**: Unix-based system (Linux or macOS).
* **Tools**: The `tar` utility (pre-installed on most systems).
* **Access**: Administrative privileges (`sudo`) are often required to read system logs like `/var/log`.

## Project Structure

* `log-archive.sh`: The main Bash script containing the archival logic.
* `archived_logs/`: A directory automatically created to store your compressed archives.
* `archive_log.txt`: A text file that records the date, time, and filename of every archive created.

## Step-by-Step Instructions

### 1. Setup
Download the `log-archive.sh` file to your machine. Before running it, you must grant execution permissions:

chmod +x log-archive.sh

### 2. Archiving Logs

To archive a specific directory (for example, the standard system logs), run the script and provide the directory path as an argument:

sudo ./log-archive.sh /var/log

Note: Ensure there is a space between the script name and the directory path.

### 3. Understanding the Output

Once the script runs successfully:

    The Archive: A file named logs_archive_YYYYMMDD_HHMMSS.tar.gz will be created inside the archived_logs folder.

    The History: The file archive_log.txt will be updated with a new entry showing the exact timestamp of the operation.
