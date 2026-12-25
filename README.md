# Network Administration Project 02

A practical Linux and Network Administration project covering seven core areas: SSL/TLS, FTP, HTTP, DNS, SSH, Network Monitoring, and Troubleshooting.

This project was developed as part of the Daneshkar Network Administration coursework. It includes Bash scripts, configuration files, test reports, and technical documentation.

## Project Overview

| Scenario | Description | Main Technologies |
|---|---|---|
| 01 - SSL/TLS | HTTPS testing, certificate generation and validation | OpenSSL, curl, Python |
| 02 - FTP | FTP server configuration and file transfer operations | vsftpd, Bash |
| 03 - HTTP | HTTP methods, headers and server configuration | curl, Nginx |
| 04 - DNS | DNS records, query analysis and DNS server configuration | dig, BIND9 |
| 05 - SSH | SSH configuration, tunneling and security | OpenSSH |
| 06 - Monitoring | Network statistics, connection monitoring and log analysis | Bash, ip, ss |
| 07 - Troubleshooting | Network performance diagnostics and timeout analysis | ping, dig, traceroute, nc |

## Project Structure

```text
HaniehVaziri_network_02/
│
├── scenario_1_SSL/
│   ├── certs/
│   │   ├── myapp.key
│   │   └── myapp.crt
│   ├── ssl_generation.txt
│   ├── test_https.sh
│   ├── https_test_report.txt
│   ├── https_server.py
│   ├── https_server_test.txt
│   └── ssl_best_practices.md
│
├── scenario_2_FTP/
│   ├── setup_ftp.sh
│   ├── vsftpd.conf
│   ├── ftp_setup_guide.txt
│   ├── ftp_operations.sh
│   ├── ftp_operations_guide.txt
│   └── file_transfer_comparison.md
│
├── scenario_3_HTTP/
│   ├── nginx_config.conf
│   ├── http_server_guide.txt
│   ├── test_http_methods.sh
│   ├── http_methods_report.txt
│   └── http_headers_analysis.txt
│
├── scenario_4_DNS/
│   ├── dns_records_explained.md
│   ├── dns_analyzer.sh
│   ├── dns_analysis_report.txt
│   ├── cdn_explanation.md
│   ├── named.conf.local
│   ├── db.example.local
│   └── bind_explanation.txt
│
├── scenario_5_SSH/
│   ├── ssh_keys_guide.txt
│   ├── ssh_config_sample
│   ├── ssh_tunneling_guide.md
│   ├── sshd_config_hardened
│   └── ssh_security_guide.txt
│
├── scenario_6_Monitoring/
│   ├── network_monitor.sh
│   ├── monitoring_log.txt
│   ├── analyze_logs.sh
│   ├── log_analysis_report.txt
│   ├── dashboard.sh
│   └── dashboard_screenshot.txt
│
├── scenario_7_Troubleshooting/
│   ├── troubleshoot_website.md
│   ├── diagnose_slow_network.sh
│   ├── network_performance_diagnosis.txt
│   ├── timeout_troubleshooting.md
│   └── timeout_test.sh
│
├── commands_history.txt
├── README.md
└── .gitignore
```

## Requirements

### Operating System

- Ubuntu Linux or another Debian-based distribution.
- Bash shell.
- Internet connection for installing packages and testing external services.

### Base Dependencies

The following tools are used across the project:

- `bash`
- `curl`
- `openssl`
- `python3`
- `iproute2`
- `iputils-ping`
- `dnsutils`
- `procps`
- `netcat-openbsd`
- `traceroute`
- `openssh-client`

### Installation

Update the package lists:

```bash
sudo apt update
```

Install the base dependencies:

```bash
sudo apt install -y \
    curl \
    openssl \
    python3 \
    iproute2 \
    iputils-ping \
    dnsutils \
    procps \
    netcat-openbsd \
    traceroute \
    openssh-client
```

### Optional Server Packages

Some scenarios require local server services. Install the relevant packages when needed:

```bash
sudo apt install -y vsftpd nginx bind9 bind9-utils openssh-server
```

## Getting Started

Clone the repository:

```bash
git clone git@github.com:haniehvzr/Network-Administration-Projects-02.git
```

Enter the project directory:

```bash
cd Network-Administration-Projects-02
```

Make the scripts executable if necessary:

```bash
find . -type f \( -name "*.sh" -o -name "*.py" \) -exec chmod +x {} +
```

## Running the Scripts

Run scripts from the project root directory.

Examples:

**SSL/TLS Testing**

```bash
bash scenario_1_SSL/test_https.sh
```

**FTP Setup**

```bash
bash scenario_2_FTP/setup_ftp.sh
```

**HTTP Methods Testing**

```bash
bash scenario_3_HTTP/test_http_methods.sh
```

**DNS Analysis**

```bash
bash scenario_4_DNS/dns_analyzer.sh
```

**Network Monitoring**

```bash
bash scenario_6_Monitoring/network_monitor.sh
```

**Log Analysis**

```bash
bash scenario_6_Monitoring/analyze_logs.sh
```

**Network Troubleshooting**

```bash
bash scenario_7_Troubleshooting/diagnose_slow_network.sh
```

Some scripts may require administrative privileges or running services. Review their instructions before execution.

## Documentation and Reports

Each scenario includes relevant configuration files, documentation, test scripts, and generated reports.

The `commands_history.txt` file contains the command history associated with the project.

## Security Notes

- The SSL certificate and private key included in the SSL scenario are intended for coursework and local testing only.
- Do not reuse demonstration credentials or private keys in production environments.
- Review server configuration files before applying them to a real system.
- Some operations may modify system services or configuration.

## Project Objectives

The main objectives of this project are:

- Understanding Linux network administration.
- Working with SSL/TLS certificates.
- Configuring and testing network services.
- Analyzing DNS and HTTP behavior.
- Understanding SSH security and tunneling.
- Monitoring network activity.
- Diagnosing common network problems.

---

**Course:** Daneshkar Network Administration  
**Project:** Network Administration Project 02  
**Author:** Hanieh Vaziri
