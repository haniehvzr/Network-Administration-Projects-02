# File Transfer Protocol Comparison

## 1. Introduction

FTP, SFTP, and SCP are protocols used to transfer files between computers over a network. They differ in security, functionality, and usage.

## 2. FTP (File Transfer Protocol)

**Default Port:** 21

FTP is a standard protocol used to transfer files between a client and a server. It does not encrypt transmitted data.

**Advantages:**
- Easy to use and configure.
- Supported by many FTP clients and servers.
- Suitable for basic file transfer in trusted networks.

**Disadvantages:**
- Does not encrypt usernames or passwords.
- Transferred files are not encrypted.
- Not recommended for production environments.

## 3. SFTP (SSH File Transfer Protocol)

**Default Port:** 22

SFTP is a secure file transfer protocol that uses SSH to encrypt communication between the client and server.

**Advantages:**
- Encrypts data during transmission.
- Supports secure authentication.
- Allows uploading, downloading, and remote file management.
- Uses SSH infrastructure.

**Disadvantages:**
- Requires an SSH server.
- Configuration may be more complex than FTP.
- Encryption can introduce some processing overhead.

## 4. SCP (Secure Copy Protocol)

**Default Port:** 22

SCP is a protocol used to securely copy files between computers through SSH.

**Advantages:**
- Encrypts transferred data.
- Simple command-line usage.
- Supports file and directory copying.
- Uses SSH authentication.

**Disadvantages:**
- Mainly designed for copying files.
- Does not provide interactive remote file management like SFTP.
- Requires SSH access to the remote server.

## 5. Recommended Protocol for Each Scenario

**Scenario 1: Basic file transfer in a trusted local network**

Recommended: FTP

Reason: It is simple to configure and use when security is not a major concern.

**Scenario 2: Secure file transfer over the Internet**

Recommended: SFTP

Reason: It encrypts communication and supports secure authentication.

**Scenario 3: Copying files between Linux servers**

Recommended: SCP

Reason: It provides a simple command for securely copying files.

**Scenario 4: Automated server backups**

Recommended: SFTP or SCP

Reason: Both provide encrypted file transfers.

**Scenario 5: Production environments**

Recommended: SFTP

Reason: It provides secure communication and remote file management. Traditional FTP is generally not recommended because it does not encrypt transmitted data.

## 6. Command Examples

### FTP

Connect to an FTP server:

```bash
ftp ftp.ubuntu.com
```

Login information:

Username: anonymous

Password: Leave empty (press Enter)

Download a file:

```bash
get filename
```

### SFTP

Connect to a remote server:

```bash
sftp username@192.168.1.100
```

Download a file:

```bash
get remote_file.txt
```

Upload a file:

```bash
put local_file.txt
```

Exit:

```bash
exit
```

### SCP

Copy a local file to a remote server:

```bash
scp file.txt username@192.168.1.100:/home/username/
```

Copy a remote file to the local computer:

```bash
scp username@192.168.1.100:/home/username/file.txt .
```

Copy a directory:

```bash
scp -r my_folder username@192.168.1.100:/home/username/
```

## 7. Conclusion

FTP, SFTP, and SCP are useful protocols for transferring files, but they have different purposes.

- FTP is suitable for basic file transfers in trusted networks.
- SFTP is recommended for secure file transfer and remote file management.
- SCP is suitable for simple and secure file copying between computers.

For production environments, SFTP and SCP are preferred over traditional FTP because they encrypt transmitted data.