# Server Performance Stats

A lightweight Bash script (`server-stats.sh`) that analyzes and displays basic server performance metrics on any Linux machine.

Built as a solution for the [roadmap.sh Server Performance Stats](https://roadmap.sh/projects/server-stats) project.

## Features

### Core Stats
- **Total CPU Usage** — Current active CPU utilization percentage
- **Total Memory Usage** — Used vs. free RAM in MB and percentage
- **Total Disk Usage** — Used vs. free storage on the root (`/`) filesystem with percentage
- **Top 5 Processes by CPU** — PID, PPID, CPU%, MEM%, and command
- **Top 5 Processes by Memory** — PID, PPID, MEM%, CPU%, and command

### Stretch Goals (Bonus Info)
- OS version and hostname
- System uptime and load average
- Number of currently logged-in users
- Failed login attempts (automatically checks `/var/log/auth.log`, `/var/log/secure`, or `lastb`)

## Prerequisites

- Any Linux distribution (Ubuntu, Debian, CentOS, RHEL, Amazon Linux, etc.)
- Standard CLI utilities: `bash`, `top`, `free`, `df`, `ps`, `awk`, `grep`, `who`, `uptime`

## Usage

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/your-username/your-repo-name.git](https://github.com/your-username/your-repo-name.git)
   cd your-repo-name
