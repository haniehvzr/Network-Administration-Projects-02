# SSH Connection Timeout Troubleshooting

## Scenario
An SSH connection to a remote server times out.

## 1. Possible Causes and Solutions

### Cause 1: Firewall Blocking

Diagnostic Commands:
```bash
sudo ufw status
nc -zv -w 5 SERVER_IP 22
```

Problem:
The firewall may block incoming SSH connections on port 22.

Solution:
Allow SSH traffic through the firewall:
```bash
sudo ufw allow 22/tcp
```

### Cause 2: Wrong IP Address or Port

Diagnostic Commands:
```bash
ip addr
nc -zv -w 5 SERVER_IP 22
```

Problem:
The server IP address or SSH port may be incorrect.

Solution:
Check the correct server IP address and SSH port.

### Cause 3: Network Routing Issue

Diagnostic Commands:
```bash
ip route
ping -c 4 SERVER_IP
```

Problem:
The network may not have a valid route to the server.

Solution:
Check the default gateway and routing configuration.

### Cause 4: Server Down

Diagnostic Commands:
```bash
ping -c 4 SERVER_IP
nc -zv -w 5 SERVER_IP 22
```

Problem:
The remote server may be turned off or unavailable.

Solution:
Check the server status and restart it if necessary.

### Cause 5: DNS Resolution Failure

Diagnostic Commands:
```bash
nslookup SERVER_NAME
```

```bash
dig SERVER_NAME
```

Problem:
The server hostname may not resolve to an IP address.

Solution:
Check DNS settings or use the correct server IP address.

## 2. SSH Timeout Test

Command:
```bash
timeout 5 ssh -o ConnectTimeout=5 user@SERVER_IP
```

This command stops the SSH connection attempt after five seconds.

## 3. Conclusion

SSH connection timeouts can be caused by firewall restrictions, incorrect IP addresses or ports, routing problems, server unavailability or DNS failures.

Network diagnostic commands help identify the cause and select the appropriate solution.