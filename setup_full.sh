#!/data/data/com.termux/files/usr/bin/bash

# --- ลบ host เก่า ---
rm -rf ~/host
mkdir -p ~/host/users
mkdir -p ~/host/panel
cd ~/host

# --- สร้าง start_user.sh ---
cat > start_user.sh << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
USER=$1
USER_DIR="users/$USER"
PORT_FILE="$USER_DIR/port.txt"
STATUS_FILE="$USER_DIR/status.txt"
LINK_FILE="$USER_DIR/link.txt"

if [ ! -f "$PORT_FILE" ]; then
  echo "ERROR: $PORT_FILE not found!"
  exit 1
fi

PORT=$(cat $PORT_FILE)
mkdir -p "$USER_DIR/web"
touch "$LINK_FILE"

STATUS=$(cat $STATUS_FILE 2>/dev/null || echo "OFF")
if [ "$STATUS" == "ON" ]; then
    echo "$USER already started"
    exit
fi

cd "$USER_DIR/web"
nohup python -m http.server $PORT > /dev/null 2>&1 &
nohup bash -c "cloudflared tunnel --url http://127.0.0.1:$PORT --loglevel=info | grep -o 'https://[a-z0-9-]*\.trycloudflare\.com' > $LINK_FILE" &

echo "ON" > $STATUS_FILE
echo "STARTED $USER at port $PORT"
EOF

# --- สร้าง stop_user.sh ---
cat > stop_user.sh << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
USER=$1
USER_DIR="users/$USER"
STATUS_FILE="$USER_DIR/status.txt"
LINK_FILE="$USER_DIR/link.txt"
PORT_FILE="$USER_DIR/port.txt"

if [ ! -f "$PORT_FILE" ]; then
  echo "ERROR: $PORT_FILE not found!"
  exit 1
fi

pkill -f "python.*users/$USER/web"
pkill -f "cloudflared.*127.0.0.1:$(cat $PORT_FILE)"

echo "OFF" > "$STATUS_FILE"
echo "" > "$LINK_FILE"
echo "STOPPED $USER"
EOF

# --- สร้าง user 8 คน ---
for i in {1..8}; do
  mkdir -p users/u$i/web
  echo $((8000+i)) > users/u$i/port.txt
  echo "OFF" > users/u$i/status.txt
  echo "2099-12-31 23:59" > users/u$i/expire.txt
  echo "<h1>User u$i</h1>" > users/u$i/web/index.html
  touch users/u$i/link.txt
done

# --- สร้าง panel/index.html ---
cat > panel/index.html << 'EOF'
<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8">
<title>Panel ผู้ใช้</title>
<style>
body { font-family: sans-serif; margin: 20px; }
.user { margin-bottom: 20px; padding: 10px; border: 1px solid #ccc; border-radius: 5px; }
a.button { padding: 5px 10px; background: #4CAF50; color: white; text-decoration: none; border-radius: 5px; margin-right: 5px;}
a.button.stop { background: #dc3545; }
span.link { font-weight: bold; }
</style>
</head>
<body>
<h1>แผงควบคุมผู้ใช้</h1>
<div id="users"></div>
<script>
const users = ['u1','u2','u3','u4','u5','u6','u7','u8'];
const container = document.getElementById('users');
users.forEach(u => {
  const div = document.createElement('div');
  div.className = 'user';
  div.innerHTML = `
    <strong>${u}</strong> | 
    <a class="button" href="/start?user=${u}">START</a>
    <a class="button stop" href="/stop?user=${u}">STOP</a>
    <br>
    ลิงก์ Cloudflare: <span id="${u}-link" class="link">Loading...</span>
  `;
  container.appendChild(div);
});
function loadLinks() {
  users.forEach(u => {
    fetch(`/users/${u}/link.txt`)
      .then(r => r.text())
      .then(txt => {
        document.getElementById(u+'-link').innerText = txt.trim() || 'ยังไม่ได้สร้าง';
      });
  });
}
loadLinks();
setInterval(loadLinks, 5000);
</script>
</body>
</html>
EOF

# --- ให้สิทธิ์รัน ---
chmod +x start_user.sh stop_user.sh

echo "Setup Complete! Users u1-u8, start_user.sh, stop_user.sh, panel/index.html created."
