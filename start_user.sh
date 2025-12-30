#!/data/data/com.termux/files/usr/bin/bash

USER=$1
PORT=$(cat users/$USER/port.txt)

# สร้างไฟล์ link.txt ไว้ก่อน
mkdir -p users/$USER
touch users/$USER/link.txt

# เปิดเว็บ
cd users/$USER/web
nohup python -m http.server $PORT > /dev/null 2>&1 &

# เปิด Cloudflare (เขียนลิงก์กลับไปโฟลเดอร์ user)
cd ~/host
nohup cloudflared tunnel --url http://127.0.0.1:$PORT > users/$USER/link.txt 2>&1 &

echo "STARTED $USER"
