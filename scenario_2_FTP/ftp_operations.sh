#!/bin/bash

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

FTP_HOST="ftp.ubuntu.com"

echo -e "${CYAN}==============================${NC}"
echo -e "${GREEN}       FTP OPERATIONS${NC}"
echo -e "${CYAN}==============================${NC}"

echo -e "${YELLOW}Server: $FTP_HOST${NC}"
echo -e "${GREEN}Username: anonymous${NC}"
echo -e "${GREEN}Password: Leave empty (press Enter)${NC}"

echo
echo -e "${CYAN}Available commands:${NC}"
echo -e "${YELLOW}ls${NC}       - List files"
echo -e "${YELLOW}get${NC}      - Download a file"
echo -e "${YELLOW}put${NC}      - Upload a file"
echo -e "${YELLOW}bye${NC}      - Exit FTP"

echo
echo -e "${GREEN}Connecting to FTP server...${NC}"

ftp "$FTP_HOST"

echo -e "${GREEN}FTP session finished.${NC}"