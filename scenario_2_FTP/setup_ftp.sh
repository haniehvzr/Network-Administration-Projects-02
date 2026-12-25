#!/bin/bash

# Check root privileges
if [[ $EUID -ne 0 ]]; then
    echo "Please run this script with sudo."
    exit 1
fi

echo "===== FTP Server Setup ====="

# 1. Install vsftpd if not installed
if ! command -v vsftpd &> /dev/null; then
    echo "Installing vsftpd..."
    apt update
    apt install -y vsftpd

    if [[ $? -ne 0 ]]; then
        echo "Installation failed!"
        exit 1
    fi
else
    echo "vsftpd is already installed."
fi

# 2. Create FTP configuration for anonymous access
echo "Creating FTP configuration..."

# Backup existing configuration
if [[ -f /etc/vsftpd.conf ]]; then
    cp /etc/vsftpd.conf "/etc/vsftpd.conf.backup.$(date +%F-%H%M%S)"
fi

cat > /etc/vsftpd.conf <<'EOF'
listen=NO
listen_ipv6=YES

anonymous_enable=YES
no_anon_password=YES
anon_root=/srv/ftp
anon_upload_enable=NO
anon_mkdir_write_enable=NO

local_enable=YES
write_enable=YES
local_umask=022

chroot_local_user=YES
allow_writeable_chroot=NO
user_sub_token=$USER
local_root=/home/$USER/ftp

xferlog_enable=YES
connect_from_port_20=YES
EOF

# Create anonymous FTP directory
mkdir -p /srv/ftp/pub
chown -R root:root /srv/ftp
chmod 755 /srv/ftp
chmod 755 /srv/ftp/pub

# 3. Create dedicated FTP user
read -rp "Enter FTP username: " FTP_USER

if [[ ! "$FTP_USER" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
    echo "Invalid username!"
    exit 1
fi

if id "$FTP_USER" &>/dev/null; then
    echo "User already exists!"
    exit 1
fi

adduser --disabled-password --gecos "" "$FTP_USER"

if [[ $? -ne 0 ]]; then
    echo "User creation failed!"
    exit 1
fi

echo "Set password for FTP user:"
passwd "$FTP_USER"

# Create FTP user's directory
mkdir -p "/home/$FTP_USER/ftp/files"

chown root:root "/home/$FTP_USER/ftp"
chmod 755 "/home/$FTP_USER/ftp"

chown "$FTP_USER:$FTP_USER" "/home/$FTP_USER/ftp/files"
chmod 755 "/home/$FTP_USER/ftp/files"

# 4. Start and enable service
systemctl enable --now vsftpd

if systemctl is-active --quiet vsftpd; then
    echo "FTP server started successfully!"
else
    echo "FTP server failed to start."
    systemctl status vsftpd --no-pager
    exit 1
fi

echo
echo "===== Setup Completed ====="
echo "FTP User: $FTP_USER"
echo "Anonymous directory: /srv/ftp/pub"
echo "User directory: /home/$FTP_USER/ftp/files"

echo
echo "Service commands:"
echo "Start:   sudo systemctl start vsftpd"
echo "Stop:    sudo systemctl stop vsftpd"
echo "Restart: sudo systemctl restart vsftpd"
echo "Status:  sudo systemctl status vsftpd"