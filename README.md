# Application Health Checker

A simple Bash script to monitor the uptime and health of a web application by checking its HTTP status codes. The script can determine whether an application is **UP** (functioning correctly) or **DOWN** (unavailable or not responding) and logs the results with timestamps.

---

## Features

- Checks the health of a web application via HTTP status codes.
- Detects **UP** (HTTP 200–299) or **DOWN** (other codes or no response).
- Logs results to a file with timestamps.
- Configurable application URL and timeout.
- Easy to run manually or schedule via cron.

---

## Prerequisites

- Linux system
- Bash shell (`#!/bin/bash`)
- `curl` installed (standard on most Linux distributions)

---

## Usage

1. Save the script as `app_health_check.sh`.

2. Make the script executable:

```bash
chmod +x app_health_check.sh
```
3. Run the script with a URL:
```bash
# Check a specific application URL
./app_health_check.sh http://example.com
```
4. By default its run localhost:8080
```bash
./app_health_check.sh
```
5. View the log file
```bash
cat ~/application_health.log

```
