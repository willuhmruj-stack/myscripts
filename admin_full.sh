#!/data/data/com.termux/files/usr/bin/bash

HOST_DIR=~/host
USERS_DIR=$HOST_DIR/users

mkdir -p $USERS_DIR

# --- ฟังก์ชันสร้าง user ---
create_user() {
    read -p "ใส่ชื่อ user: " uname
    read -p "ใส่พอร์ต (เช่น 8001): " uport
    read -p "ใส่ลิงก์ต้นทาง (เช่น http://127.0.0.1:8001/): " origin
    read -p "ใส่วันหมดอายุ (YYYY-MM-DD): " expire

    mkdir -p $USERS_DIR/$uname/web
    echo "$uport" > $USERS_DIR/$uname/port.txt
    echo "OFF" > $USERS_DIR/$uname/status.txt
    echo "$expire" > $USERS_DIR/$uname/expire.txt
    echo "$origin" > $USERS_DIR/$uname/origin.txt
    echo "<h1>User $uname</h1>" > $USERS_DIR/$uname/web/index.html
    touch $USERS_DIR/$uname/link.txt

    echo "สร้าง user $uname เรียบร้อย"
}

# --- ฟังก์ชัน Start server ---
start_user() {
    read -p "ใส่ชื่อ user ที่จะเริ่ม: " uname
    USER_DIR=$USERS_DIR/$uname
    PORT=$(cat $USER_DIR/port.txt 2>/dev/null)
    STATUS=$(cat $USER_DIR/status.txt 2>/dev/null || echo "OFF")

    if [ "$STATUS" == "ON" ]; then
        echo "$uname กำลังรันอยู่แล้ว"
        return
    fi

    cd $USER_DIR/web
    nohup python -m http.server $PORT > /dev/null 2>&1 &
    nohup bash -c "cloudflared tunnel --url http://127.0.0.1:$PORT --loglevel=info | grep -o 'https://[a-z0-9-]*\.trycloudflare\.com' > $USER_DIR/link.txt" &

    echo "ON" > $USER_DIR/status.txt
    echo "STARTED $uname ที่ port $PORT"
}

# --- ฟังก์ชัน Stop server ---
stop_user() {
    read -p "ใส่ชื่อ user ที่จะหยุด: " uname
    USER_DIR=$USERS_DIR/$uname
    PORT=$(cat $USER_DIR/port.txt 2>/dev/null)

    pkill -f "python.*$USER_DIR/web"
    pkill -f "cloudflared.*127.0.0.1:$PORT"

    echo "OFF" > $USER_DIR/status.txt
    echo "" > $USER_DIR/link.txt
    echo "STOPPED $uname"
}

# --- ฟังก์ชันแก้ไขค่า user ---
edit_user() {
    read -p "ใส่ชื่อ user: " uname
    USER_DIR=$USERS_DIR/$uname

    if [ ! -d "$USER_DIR" ]; then
        echo "ไม่พบ user $uname"
        return
    fi

    echo "แก้ไขค่า user $uname:"
    echo "1) พอร์ต"
    echo "2) ลิงก์ต้นทาง"
    echo "3) วันหมดอายุ"
    read -p "เลือกตัวเลือก (1-3): " opt

    case $opt in
        1) read -p "ใส่พอร์ตใหม่: " uport; echo "$uport" > $USER_DIR/port.txt ;;
        2) read -p "ใส่ลิงก์ต้นทางใหม่: " origin; echo "$origin" > $USER_DIR/origin.txt ;;
        3) read -p "ใส่วันหมดอายุใหม่ (YYYY-MM-DD): " expire; echo "$expire" > $USER_DIR/expire.txt ;;
        *) echo "เลือกไม่ถูกต้อง" ;;
    esac
    echo "แก้ไขเสร็จเรียบร้อย"
}

# --- ฟังก์ชันดูสถานะ ---
status_all() {
    echo "=== สถานะ user ทั้งหมด ==="
    for u in $USERS_DIR/*; do
        uname=$(basename $u)
        status=$(cat $u/status.txt 2>/dev/null)
        port=$(cat $u/port.txt 2>/dev/null)
        link=$(cat $u/link.txt 2>/dev/null)
        expire=$(cat $u/expire.txt 2>/dev/null)
        echo "$uname | PORT: $port | STATUS: $status | LINK: $link | EXPIRE: $expire"
    done
}

# --- เมนูหลัก ---
while true; do
clear
echo "=== Admin Panel Termux เต็มรูปแบบ ==="
echo "A) สร้าง user / server ใหม่"
echo "B) เริ่ม server user"
echo "C) หยุด server user"
echo "D) แก้ไขค่า user"
echo "E) ดูสถานะทั้งหมด"
echo "Q) ออก"
read -p "เลือกตัวเลือก: " choice

case $choice in
    [Aa]) create_user ;;
    [Bb]) start_user ;;
    [Cc]) stop_user ;;
    [Dd]) edit_user ;;
    [Ee]) status_all ;;
    [Qq]) echo "ออกจากระบบ"; break ;;
    *) echo "เลือกไม่ถูกต้อง";;
esac
read -p "กด Enter เพื่อกลับเมนู..."
done
