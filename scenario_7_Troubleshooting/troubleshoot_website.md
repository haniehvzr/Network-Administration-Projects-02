# Website Access Troubleshooting Guide

## Scenario
A user cannot access example.com.

## 1. Check Physical Connection

Command:
```bash
ip link
```

Check whether the network interface is UP.

Possible Causes:
- Network cable is disconnected.
- Wi-Fi is disabled.
- Network interface is down.

Solutions:
- Connect the network cable.
- Enable Wi-Fi.
- Enable the network interface if it is down.

## 2. Check IP Configuration

Command:
```bash
ip addr
```

Check whether the device has a valid IP address.

Possible Causes:
- No IP address assigned.
- Incorrect IP configuration.
- DHCP server is unavailable.

Solutions:
- Renew the IP address using DHCP.
- Check the network configuration.
- Check the DHCP server.

## 3. Check DNS Resolution

Command:
```bash
nslookup example.com
```

Alternative:
```bash
dig example.com
```

Check whether the domain name resolves to an IP address.

Possible Causes:
- DNS server is unavailable.
- Incorrect DNS configuration.
- DNS cache contains incorrect information.

Solutions:
- Check the DNS server address.
- Try another DNS server.
- Clear the DNS cache if necessary.

## 4. Check Routing

Command:
```bash
ip route
```

Test connectivity to an external IP:
```bash
ping -c 4 1.1.1.1
```

Possible Causes:
- Default gateway is missing.
- Router is unavailable.
- Incorrect routing configuration.

Solutions:
- Check the default gateway.
- Restart the router if necessary.
- Correct the routing configuration.

## 5. Check Firewall

Command:
```bash
sudo ufw status
```

Possible Causes:
- Firewall blocks outgoing connections.
- Required ports are blocked.

Solutions:
- Review firewall rules.
- Allow required traffic if it is blocked.

## 6. Check Application and Website

Commands:
```bash
curl -I https://example.com
```

```bash
nc -zv example.com 443
```

Possible Causes:
- Web server is unavailable.
- HTTPS port 443 is blocked.
- Browser or application has a problem.
- SSL/TLS connection error.

Solutions:
- Check whether the website server is running.
- Check access to port 443.
- Try another browser.
- Check the system date and SSL/TLS configuration.

## Conclusion

Website troubleshooting should be performed step by step.

First, check the physical connection and IP configuration.
Then, check DNS, routing and firewall settings.
Finally, test the website and application.

This process helps identify the root cause of website connection problems.