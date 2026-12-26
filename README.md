# WinDiag_Toolkit.bat
This interactive menu script automates common Level 1 Desktop Support tasks—flushing DNS, renewing IPs, checking connectivity, clearing temporary files, and generating a system health report on the user's Desktop.

# Windows Support Diagnostics & Cleanup Toolkit

A lightweight, menu-driven Batch script built for Level 1 Desktop Support technicians to automate routine troubleshooting, network resets, temporary file cleanup, and system health reporting.

## Features
- **One-Click Network Repair:** Flushes DNS cache and releases/renews DHCP IP leases.
- **Connectivity & DNS Verification:** Tests raw IP connectivity (`8.8.8.8`) vs. DNS resolution (`google.com`) to isolate ISP or DNS outages.
- **Safe Temp Cleanup:** Clears user and Windows temporary directories to free up disk space and resolve application caching glitches.
- **Automated Health Report:** Exports OS version, system uptime, RAM, IP configuration, and disk space to a `.txt` file on the user's Desktop for easy ticket attachment.

## How to Run
1. Download `WinDiag_Toolkit.bat`.
2. Right-click the file and select **Run as administrator** (required for IP renewal and SFC scans).
3. Enter a number (`1–6`) from the menu to execute the diagnostic task.

<img width="867" height="464" alt="Screenshot 2026-12-26 171037" src="https://github.com/user-attachments/assets/75466082-e5ec-4c0e-bfcc-b9ae34ff632a" />

<img width="867" height="464" alt="Screenshot 2026-12-26 171054" src="https://github.com/user-attachments/assets/8db92018-04b2-40b5-bb76-96200ff92966" />
