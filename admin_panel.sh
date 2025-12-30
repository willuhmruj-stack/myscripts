#!/data/data/com.termux/files/usr/bin/bash

HOST_DIR=~/host
USERS_DIR=$HOST_DIR/users

# ฟังก์ชันสร้าง user ใหม่
create_user() {
    read -p "ใส่ชื่อ user (เช่น u9): " uname
    read -p "ใส่พอร์ต (เช่น 8010): " uport
    mkdir -p $USERS_DIR/$uname/web
    echo "$uport" > $USERS_DIR/$uname/port.txt
    echo "OFF" > $USERS_DIR/$uname/status.txt
    echo "2099-12-31 23:59" > $USERS_DIR/$uname/expire.txt
    echo "<h1>User $uname</h1>" > $USERS_DIR/$uname/web/index.html
    touch $USERS_DIR/$uname/link.txt
    echo "User $uname ถูกสร้างเรียบร้อย"
}

# ฟังก์ชัน start server
start_user() {
    read -p "ใส่ชื่อ user ที่จะเริ่ม: " uname
    bash $HOST_DIR/start_user.sh $uname
}

# ฟังก์ชัน stop server
stop_user() {
    read -p "ใส่ชื่อ user ที่จะหยุด: " uname
    bash $HOST_DIR/stop_user.sh $uname
}

# ฟังก์ชันแก้ไขลิงก์
edit_link() {
    read -p "ใส่ชื่อ user: " uname
    read -p "ใส่ลิงก์ใหม่: " link
    echo "$link" > $USERS_DIR/$uname/link.txt
    echo "ลิงก์ของ $uname ถูกอัปเดตเรียบร้อย"
}

# ฟังก์ชันดูสถานะ
status_all() {
    echo "สถานะ user ทั้งหมด:"
    for u in $USERS_DIR/*; do
        uname=$(basename $u)
        status=$(cat $u/status.txt 2>/dev/null)
        port=$(cat $u/port.txt 2>/dev/null)
        link=$(cat $u/link.txt 2>/dev/null)
        echo "$uname | PORT: $port | STATUS: $status | LINK: $link"
    done
}

# --- เมนูหลัก ---
while true; do
clear
echo "=== Admin Panel Termux ==="
echo "A) สร้าง user / server ใหม่"
echo "B) เริ่ม server user"
echo "C) หยุด server user"
echo "D) แก้ไขลิงก์ Cloudflare"
echo "E) ดูสถานะทั้งหมด"
echo "Q) ออก"
read -p "เลือกตัวเลือก: " choice

case $choice in
    [Aa]) create_user ;;
    [Bb]) start_user ;;
    [Cc]) stop_user ;;
    [Dd]) edit_link ;;
    [Ee]) status_all ;;
    [Qq]) echo "ออกจากระบบ"; break ;;
    *) echo "เลือกไม่ถูกต้อง";;
esac
read -p "กด Enter เพื่อกลับเมนู..."
done
