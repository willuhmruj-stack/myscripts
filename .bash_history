cloudflared tunnel --url http://localhost:3000 2>&1 | grep trycloudflare.com
cloudflared tunnel --url http://localhost:3000
npm install express ejs sqlite3
pkg update && pkg upgrade
mkdir myvideo
cd myvideo
mkdir views uploads thumbnails public
nano server.js
index.ejs
mkdir views
nano views/index.ejs
ls views
npm install express ejs sqlite3
node server.js
npm install express ejs sqlite3 multer
node -v
npm -v
npm install express ejs sqlite3
node server.js
pkg install nodejs-lts
npm install express ejs sqlite3
node server.js
cat server.js
nano server.js
node server.js
ls
nano server.js
node server.js
cd ~
rm -rf myvideo
cd ~
rm -rf myvideo
mkdir manga-web
cd manga-web
mkdir views public
mkdir public/manga_titles  # ไว้เก็บรูปปกเรื่อง
mkdir public/manga_pages   # ไว้เก็บรูปภาพในแต่ละตอน
npm install express ejs sqlite3
mkdir -p public/manga
nano server.js
server.js
nano server.js
node server.js
nano server.js
node server.js
npm install express sqlite3 body-parser
node server.js
npm install express sqlite3 body-parser ejs
node server.js
npm install express sqlite3 body-parser ejs
node server.js
npm init -y
npm install express sqlite3 body-parser ejs
node server.js
npm init -y 
node server.js
cd ~/manga-web
rm -rf node_modules package-lock.json
npm init -y
npm install express sqlite3 body-parser
pkg install python make clang
npm install express sqlite3 body-parser
node server.js
pkg install python make clang
npm install express sqlite3 body-parser
pkg install nodejs-lts
npm install sqlite3 --build-from-source --sqlite=/usr
node server.js
npm install express body-parser
npm install sqlite3@5.1.6 --save-bundle
node server.js
const express = require('express');
const fs = require('fs');
const app = express();
const DATA_FILE = './manga_data.json';
// อ่านข้อมูลจากไฟล์ JSON
app.get('/', (req, res) => {
});
app.listen(3000, () => console.log('Web Running on 3000'));
npm install express body-parser
node server.js
npm install express body-parser
node server.js
nano server.js
node server.js
nano server.js
node server.js
nano server.js
nano server.jsnode server.js
node server.js
nano server.js
node server.js
cd ~/manga-web
node server.js
nano server.js
node server.js
nano server.js
node server.js
npm install express-session body-parser
nano server.js
node server.js
nano server.js
node server.js
nano server.js
node server.js
nano server.js
node server.js
rm users.json
nano server.js
node server.js
nano server.js
node server.js
nano server.js
node server.js
npm install compression
npm install express body-parser express-session compression
node server.js
nano server.js
node server.js
nano server.js
node server.js
ls
nano server.js
node server.js
python3 admin.py
sqlite3 manga_v3.db
admin.js
nano admin.js
nano views/admin.ejs
admin.js
nano views/admin.ejs
admin.js
node admin.js
nano admin.js
admin.js
node admin.js
admin.js
nano views/admin.ejs
nano admin.js
node admin.js
nano server.js
nano admin.js
node admin.js
cd ~/manga-web
node admin.js
nano admin.js
admin.js
node admin.js
nano admin.js
node admin.js
echo "[]" > shop_data.json
nano admin.js
node admin.js
nano admin.js
node admin.js
nano admin.js
node admin.js
nano admin.js
node admin.js
nano admin.js
node admin.js
nano admin.js
node admin.js
nano admin.js
node admin.js
[1] K | เงิน: 45฿ | PIN: kanyapak20
[S] เสกเงิน/หักเงิน [P] แก้รหัส/PIN [H] ประวัติการซื้อ [D] ลบไอดี [B] กลับ
nano admin.js
node admin.js
node -c admin.js
nano admin.js
node admin.js
const fs = require('fs');
const readline = require('readline');
const crypto = require('crypto');
// 📂 ต้องตรงกับใน server.js
const DB_FILES = {
};
const rl = readline.createInterface({ input: process.stdin, output: process.stdout });
const clear = () => process.stdout.write('\x1Bc');
const c = {
};
const loadData = (path) => {
};
const saveData = (path, data) => fs.writeFileSync(path, JSON.stringify(data, null, 2));
function mainMenu() {     clear();
}
// --- โหมดจัดการสินค้า (แก้ไขให้โชว์ในเว็บแน่นอน) ---
function productMenu() {     clear();
}
// --- โหมดจัดการสมาชิก ---
function userMenu() {     clear();
}
// --- โหมดจัดการคีย์ ---
function keyMenu() {     clear();
}
// เริ่มระบบ
mainMenu();
nano admin.js
node admin.js
pwd
ls
mkdir my_lab
touch memo.txt
pkg install nano
cp target.txt ~/storage/downloads/
pwd
touch myfile.txt
nano hello.py
ls
termux-setup-storage
pwd
pkg upgrade
pkg install python -y
pkg install python
pkg install sqlmap
pkg update && pkg upgrade
pkg install sqlmap
termux-change-repo
pkg install git python -y
git clone --depth 1 https://github.com/sqlmapproject/sqlmap.git
cd sqlmap
python sqlmap.py
whoami
cat /proc/cpuinfo
free -h
id
ip addr
pkg install iproute2 -y
ip addr
pkg install net-tools -y
ifconfig
nmap -sn 10.113.126.0/24
pkg install nmap -y
nmap -sn 10.113.126.0/24
nmap -A 10.113.126.41
nano CVE-2017-14495.py
python2 exploit.py 10.113.126.41 53
pkg install python2 -y
python2 exploit.py 10.113.126.41 53
ully installed pip-19.2.3 setuptools-41.2.0
~/sqlmap $ python2 exploit.py 10.113.126.41 53
python2: can't open file 'exploit.py': [Errno 2] No such file or directorynano exploit.py
nano exploit.py
nano exploit.py
ls -l exploit.py
python2 exploit.py 10.113.126.41 53
pkg update && pkg upgrade
pkg install cloudflared
mkdir -p ~/host/{panel,users}
while true; do   for u in users/*; do     expire=$(cat $u/expire.txt);     user=$(basename $u);     now=$(date "+%Y-%m-%d %H:%M");     if [[ "$now" > "$expire" ]]; then       ./stop_user.sh $user;     fi;   done;   sleep 300; done
nano start_user.sh
nano stop_user.sh
chmod +x start_user.sh stop_user.sh
for i in {1..8}; do   mkdir -p users/u$i/web;   echo $((8000+i)) > users/u$i/port.txt;   echo "OFF" > users/u$i/status.txt;   echo "2099-12-31 23:59" > users/u$i/expire.txt;   echo "<h1>User u$i</h1>" > users/u$i/web/index.html; done
./start_user.sh u1
touch users/u1/link.txt
for i in {1..8}; do   mkdir -p users/u$i;   touch users/u$i/link.txt; done
nano start_user.sh
chmod +x start_user.sh
./start_user.sh u1
cd ~/host
ls
cd ~/host
nano start_user.sh
chmod +x start_user.sh
./start_user.sh u1
ls users/u1
mkdir -p users/u1/web
echo 8001 > users/u1/port.txt
echo OFF > users/u1/status.txt
echo 2099-12-31 > users/u1/expire.txt
echo "<h1>USER u1 ONLINE</h1>" > users/u1/web/index.html
ls users/u1
ls users/u1/web
./start_user.sh u1
cat users/u1/link.txt
cd ~/host
nano start_user.sh
chmod +x start_user.sh
nano stop_user.sh
chmod +x stop_user.sh
nano panel.py
ls users
find users -type f | wc -l
cd ~/host
for i in {1..8}; do   mkdir -p users/u$i/web;   echo $((8000+i)) > users/u$i/port.txt;   echo OFF > users/u$i/status.txt;   echo 2099-12-31 > users/u$i/expire.txt;   echo "<h1>USER u$i ONLINE</h1>" > users/u$i/web/index.html;   touch users/u$i/link.txt; done
chmod +x start_user.sh stop_user.sh
python panel.py
cat users/u1/link.txt | grep "https://" | tail -n1
cd ~/host
mkdir -p users
for i in {1..8}; do   mkdir -p users/u$i/web;   echo $((8000+i)) > users/u$i/port.txt;   echo "OFF" > users/u$i/status.txt;   echo "2099-12-31 23:59" > users/u$i/expire.txt;   echo "<h1>User u$i</h1>" > users/u$i/web/index.html;   touch users/u$i/link.txt; done
nano start_user.sh
nano stop_user.sh
mkdir -p panel
nano panel/index.html
cd panel
python -m http.server 9000
cd ~
rm -rf ~/host
bash setup_host.sh
cd ~
nano setup_host.sh
bash setup_host.sh
cd ~/host/panel
python -m http.server 9000
cd ~
nano setup_full.sh
cd ~
rm -rf ~/host
cd ~
nano setup_full.sh
bash ~/setup_full.sh
cd ~/host/panel
python -m http.server 9000
cd ~
rm -rf host
cd ~/host
nano admin_panel.sh
chmod +x admin_panel.sh
./admin_panel.sh
cd ~
nano admin_full.sh
chmod +x admin_full.sh
./admin_full.sh
#!/data/data/com.termux/files/usr/bin/bash
USER=$1
USER_DIR=~/host/users/$USER
PORT=$(cat $USER_DIR/port.txt)
STATUS_FILE="$USER_DIR/status.txt"
LINK_FILE="$USER_DIR/link.txt"
# เช็กสถานะ
STATUS=$(cat $STATUS_FILE 2>/dev/null || echo "OFF")
if [ "$STATUS" == "ON" ]; then     echo "$USER กำลังรันอยู่แล้ว";     exit; fi
cloudflared tunnel --url http://localhost:8080
exit
Running on all addresses (0.0.0.0)
pkg install cloudflared -y
cloudflared tunnel --url http://localhost:8080
exit
cd ~/host
nano stop_user.sh
chmod +x start_user.sh stop_user.sh admin_full.sh
exit
nano admin_full.sh
./admin_full.sh
chmod +x start_user.sh stop_user.sh admin_full.sh
./admin_full.sh
Running on all addresses (0.0.0.0)
exit
pkg update
pkg install cloudflaredcloudflared tunnel --url http://127.0.0.1:8080/
pkg update
pkg install cloudflared
cloudflared tunnel --url http://127.0.0.1:8080
cd ~
mkdir -p host/users
cd host
touch start_user.sh stop_user.sh
# ไปที่ home
cd ~
# สร้างโฟลเดอร์ host และ users
mkdir -p host/users
# เข้าไปโฟลเดอร์ host
cd host
# สร้างไฟล์สคริปต์หลัก
touch start_user.sh stop_user.sh admin_full.sh
# ไปที่ home
cd ~
# สร้างโฟลเดอร์ host และ users
mkdir -p host/users
# เข้าไปโฟลเดอร์ host
cd host
# สร้างไฟล์สคริปต์หลัก
touch start_user.sh stop_user.sh admin_full.sh
nano start_user.sh
./stop_user.sh u1
cd ~/host
chmod +x start_user.sh stop_user.sh admin_full.sh
./stop_user.sh u1
cd ~/host/users
mkdir -p u1/web
# ตั้งค่าไฟล์พื้นฐาน
echo "8001" > u1/port.txt
echo "OFF" > u1/status.txt
echo "2099-12-31" > u1/expire.txt
echo "http://127.0.0.1:8001/" > u1/origin.txt
touch u1/link.txt
echo "<h1>User u1</h1>" > u1/web/index.html
cd ~/host
./start_user.sh u1
which cloudflared
cloudflared --version
cat ~/host/users/u1/link.txt
./start_user.sh u1
./stop_user.sh u1
rm -rf ~/host
ls
rm ~/host/*.sh
cloudflared tunnel --url http://127.0.0.1:8888 2>/dev/null | grep -o 'https://.*trycloudflare.com'
termux-wake-lock
# อัปเดตระบบ
pkg update && pkg upgrade
app.py
apt autoremove
apt clean
apt autoclean
pkg list-installed
df -h
cd ~
pwd
# ลบ cache และไฟล์ติดตั้งที่ค้างอยู่
pkg clean
apt autoremove
# ถ้าคุณลง Node.js ไว้แต่ไม่ได้ใช้ ให้ลบออกเพื่อคืนพื้นที่
pkg uninstall nodejs -y
du -hs * | sort -rh
# ลบเครื่องมือสแกนและสคริปต์ hack ต่างๆ
rm -rf sqlmap myhack manga-web
# ลบไฟล์ Log และไฟล์ตัวอย่าง
rm nohup.out myfile.txt memo.txt hello.py
# อัปเดตแพ็กเกจที่ค้างอยู่ (จากที่คุณแจ้งว่ามี 2 อันที่ยังไม่ได้อัปเกรด)
pkg upgrade -y
mkdir converter_server
cd converter_server
mkdir uploads converted
# 1. สร้างโฟลเดอร์โปรเจกต์และเข้าไปข้างใน
mkdir my_server && cd my_server
# 2. สร้างโฟลเดอร์ย่อยสำหรับเก็บไฟล์ที่คนส่งมา และไฟล์ที่แปลงเสร็จแล้ว
mkdir uploads downloads
# 3. ติดตั้ง Flask (ตัวทำเว็บ) และ Pillow (ตัวจัดการไฟล์ภาพ)
pip install flask pillow
pkg install nano
nano server.py
python server.py
pip install flask pillow
pip list | grep Flask
python server.py
# 1. ติดตั้ง Flask โดยใช้คำสั่ง python -m เพื่อความชัวร์
python -m pip install flask pillow
# 2. เช็คอีกครั้งว่ามันเข้าไปอยู่ในเครื่องหรือยัง
pkg install clang make python-ndk-sysroot libjpeg-turbo libpng -y
pip install flask pillow
pkg install clang make python-ndk-sysroot libjpeg-turbo libpng -y
LDFLAGS="-L${PREFIX}/lib" CPPFLAGS="-I${PREFIX}/include" pip install pillow
pkg install python-pillow -y
pip install flask
python -c "import PIL; import flask; print('Ready to go')"
python server.py
exit
nano manage.py
python manage.py
6exit
exit
cloudflared tunnel --url http://localhost:8080
exit
pip install flask
nano admin_server.py
pip install flask
python admin_server.py
nano admin_server.py
python server_shop.py
python admin_server.py
pip install flask
pkg install psmisc lsof
python admin_server.py
nano admin_server.py
python im_server.py
python admin_server.py
exit
cloudflared tunnel --url http://localhost:8082
exit
cloudflared tunnel --url http://localhost:8081
exit
mkdir -p ~/my_hosting/customer1
termux-setup-storage
cd ~/storage/shared/Download
ls
python -m http.server 8080
cd ~/storage/shared/Download
python -m http.server 8080
python -m http.server 8081
cd ~
mkdir -p my_hosting/site1
cd ~
mkdir Server_Im
cd Server_Im
mkdir site1
cd Server_Im
mkdir site1
cp ~/storage/shared/Download/index.html ~/Server_Im/site1/
cd ~/Server_Im/site1
python -m http.server 8081
cd ~/storage/shared/Download
ls
python -m http.server 8082
exit
python admin.py
exit
