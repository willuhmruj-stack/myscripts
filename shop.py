from flask import Flask, request, render_template_string, session, redirect, url_for
import os, json, time

app = Flask(__name__)
app.secret_key = "im_ultimate_pro_system_2025"

# กำหนด Path พื้นฐาน
BASE_DIR = os.path.expanduser("~/storage/shared/Download/Server_Im_Orders")
DB_DIR = os.path.join(os.getcwd(), "system_db")
os.makedirs(BASE_DIR, exist_ok=True)
os.makedirs(DB_DIR, exist_ok=True)

KEYS_FILE = os.path.join(DB_DIR, "keys.json")
STATUS_FILE = os.path.join(DB_DIR, "order_status.json")

def db_op(file, data=None):
    if data is None:
        if not os.path.exists(file): return {}
        try:
            with open(file, "r", encoding="utf-8") as f: return json.load(f)
        except: return {}
    else:
        with open(file, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=4, ensure_ascii=False)

# UI HTML & CSS
HTML_TEMPLATE = '''
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Kanit:wght@300;400;600&display=swap');
        body { font-family: 'Kanit', sans-serif; background: #0d1117; color: #c9d1d9; margin: 0; padding: 20px; }
        .container { max-width: 450px; margin: 40px auto; background: #161b22; padding: 30px; border-radius: 15px; border: 1px solid #30363d; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
        h1 { color: #58a6ff; text-align: center; }
        input, textarea { width: 100%; padding: 12px; margin: 10px 0; border-radius: 8px; border: 1px solid #30363d; background: #0d1117; color: white; box-sizing: border-box; }
        .btn { width: 100%; padding: 15px; background: #238636; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; font-size: 16px; transition: 0.3s; }
        .btn:hover { background: #2ea043; transform: translateY(-2px); }
        .status-card { background: #21262d; padding: 15px; border-radius: 10px; border-left: 5px solid #1f6feb; margin-top: 25px; }
        .footer { text-align: center; margin-top: 20px; font-size: 13px; color: #8b949e; }
        .ig-link { color: #ff7b72; text-decoration: none; font-weight: 600; }
    </style>
    <title>IM SERVER HOSTING</title>
</head>
<body>
    <div class="container">{{ content | safe }}</div>
</body>
</html>
'''

@app.route('/', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        ukey = request.form.get('key')
        if ukey in db_op(KEYS_FILE):
            session['ukey'] = ukey
            return redirect(url_for('dashboard'))
        return render_template_string(HTML_TEMPLATE, content='''<h2 style="color:#ff7b72;">❌ คีย์ไม่ถูกต้อง</h2><a href="/" class="btn" style="text-decoration:none; display:block; text-align:center;">ลองอีกครั้ง</a>''')
    
    content = '''
    <h1>🔐 LOGIN</h1>
    <p style="text-align:center; color:#8b949e;">กรุณากรอกคีย์เพื่อเข้าสู่ระบบจัดการงาน</p>
    <form method="POST">
        <input type="text" name="key" placeholder="กรอกรหัสคีย์ของคุณ" required>
        <button class="btn">เข้าสู่ระบบ</button>
    </form>
    <div class="footer">ยังไม่มีคีย์? ติดต่อ <a class="ig-link" href="https://www.instagram.com/russk56" target="_blank">IG: russk56</a></div>
    '''
    return render_template_string(HTML_TEMPLATE, content=content)

@app.route('/dashboard', methods=['GET', 'POST'])
def dashboard():
    if 'ukey' not in session: return redirect(url_for('login'))
    ukey = session['ukey']
    
    if request.method == 'POST':
        p_name = request.form.get('p_name')
        file = request.files.get('file')
        u_dir = os.path.join(BASE_DIR, f"Order_{ukey}")
        os.makedirs(u_dir, exist_ok=True)
        file.save(os.path.join(u_dir, "index.html"))
        
        # บันทึกข้อมูลรายละเอียด
        with open(os.path.join(u_dir, "customer_info.txt"), "w", encoding="utf-8") as f:
            f.write(f"โปรเจกต์: {p_name}\nผู้สั่ง: {request.form.get('owner')}\nเวลาเช่า: {request.form.get('dur')}\nโน้ต: {request.form.get('note')}\nส่งเมื่อ: {time.ctime()}")

        db = db_op(STATUS_FILE)
        db[ukey] = {"p_name": p_name, "status": "⌛ รอแอดมินติดตั้ง", "link": "", "upd": time.strftime('%H:%M')}
        db_op(STATUS_FILE, db)
        return render_template_string(HTML_TEMPLATE, content='''<h2 style="color:#2ea043;">✅ ส่งงานสำเร็จ!</h2><p style="text-align:center;">แอดมินได้รับข้อมูลแล้ว กรุณารอสักครู่</p><a href="/dashboard" class="btn" style="text-decoration:none; display:block; text-align:center;">ตกลง</a>''')

    st = db_op(STATUS_FILE).get(ukey, {})
    status_html = ""
    if st:
        status_html = f'''
        <div class="status-card">
            <h3 style="margin-top:0;">📊 สถานะล่าสุด</h3>
            <p>โปรเจกต์: <b>{st['p_name']}</b></p>
            <p>สถานะ: <span style="color:#f1e05a;">{st['status']}</span></p>
            <p>ลิงก์เว็บ: <a href="{st['link']}" style="color:#58a6ff;" target="_blank">{st['link'] if st['link'] else 'กำลังสร้างลิงก์...'}</a></p>
        </div>
        '''

    content = f'''
    <h1>🚀 อัปโหลดงาน</h1>
    <form method="POST" enctype="multipart/form-data">
        <input type="text" name="p_name" placeholder="ชื่อโปรเจกต์" required>
        <input type="text" name="owner" placeholder="ชื่อเล่นคุณ" required>
        <input type="text" name="dur" placeholder="ระยะเวลา (เช่น 1 เดือน)" required>
        <textarea name="note" placeholder="รายละเอียดเพิ่มเติมถึงแอดมิน"></textarea>
        <p style="font-size:12px; color:#8b949e; margin-bottom:0;">อัปโหลดเฉพาะไฟล์ index.html:</p>
        <input type="file" name="file" accept=".html" required>
        <button class="btn">ยืนยันการส่งงาน</button>
    </form>
    {status_html}
    <p style="text-align:center;"><a href="/logout" style="color:gray; font-size:12px; text-decoration:none;">ออกจากระบบ</a></p>
    '''
    return render_template_string(HTML_TEMPLATE, content=content)

@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('login'))

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)

