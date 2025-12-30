#!/data/data/com.termux/files/usr/bin/bash
USER=$1
PORT=$(cat users/$USER/port.txt)

pkill -f "http.server.*$PORT"
pkill -f "cloudflared.*$PORT"

echo "STOPPED $USER"
