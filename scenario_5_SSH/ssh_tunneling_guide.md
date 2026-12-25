# SSH Tunneling and Port Forwarding

## 1. Local Port Forwarding

Local Port Forwarding allows us to access a remote service through a local port on our computer.

Command:

```bash
ssh -L 8080:localhost:80 user@server
```

Explanation:

- `-L`: Enables Local Port Forwarding.
- `8080`: Local port on our computer.
- `localhost:80`: Destination address and port from the server's side.
- `user@server`: Remote SSH server.

After connecting, we can open:

```text
http://localhost:8080
```

The connection is forwarded through SSH to port 80 on the remote server.

### Real-World Use Case

Accessing a web application running on a remote server that is not directly accessible from the internet.

---

## 2. Remote Port Forwarding

Remote Port Forwarding allows a remote server to access a service running on our local computer.

Command:

```bash
ssh -R 9000:localhost:3000 user@server
```

Explanation:

- `-R`: Enables Remote Port Forwarding.
- `9000`: Port opened on the remote server.
- `localhost:3000`: Local service running on our computer.
- `user@server`: Remote SSH server.

After connecting, users on the remote server can access the forwarded service through:

```text
localhost:9000
```

### Real-World Use Case

A developer runs a web application on their local computer and wants to make it accessible from a remote server for testing.

---

## 3. Dynamic Port Forwarding (SOCKS Proxy)

Dynamic Port Forwarding creates a SOCKS proxy through an SSH connection.

Command:

```bash
ssh -D 1080 user@server
```

Explanation:

- `-D`: Enables Dynamic Port Forwarding.
- `1080`: Local port used by the SOCKS proxy.
- `user@server`: Remote SSH server.

Applications configured to use this SOCKS proxy can send their network traffic through the SSH server.

### Real-World Use Case

A developer wants to route browser traffic through a remote server to access internal resources available from that server.

---

## 4. Comparison

- Local Forwarding: Accesses a remote service through a local port.
- Remote Forwarding: Makes a local service accessible through a remote server.
- Dynamic Forwarding: Creates a SOCKS proxy to route application traffic through an SSH server.

## Conclusion

SSH Tunneling provides secure ways to forward network connections.

Local, Remote and Dynamic Port Forwarding are useful for remote access, application testing and routing network traffic through SSH connections.