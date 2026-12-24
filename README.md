# Linux System Diagnostics

## Description

This project is a Bash script that helps Linux users
collect system information and perform basic diagnostics. 

## Features

- CPU diagnostics
- RAM diagnostics
- Network information
- Disk usage information
- System logs with error severity and above
- System information
- Failed systemd services

## Requirements

- Linux with systemd
- Bash
- procps
- coreutils
- iproute2

## Installation

Clone the repository:

```bash
git clone https://github.com/ggarikkkk/linux-system-diagnostics.git
cd linux-system-diagnostics
```

## Usage

Run the script:

```bash
bash diagnostics.sh
```

Alternatively, run it directly:

```bash
./diagnostics.sh
```

Some diagnostic information may require elevated privileges.

## Compatibility

Tested on Ubuntu 24.04 LTS (WSL2).
