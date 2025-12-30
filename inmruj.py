from flask import Flask, render_template_string, request, send_file
import io

app = Flask(__name__)

# หน้าตาเว็บแบบ Modern UI
HTML_TEMPLATE = """
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Code Generator by eyexay337</title>
    <link href="https://fonts.googleapis.com/css2?family=Fira+Code:wght@400;500&family=Kanit:wght@300;400&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #00d2ff;
            --secondary: #3a7bd5;
            --bg: #0f172a;
            --card: rgba(30, 41, 59, 0.7);
        }
        body {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            color: #f8fafc;
            font-family: 'Kanit', sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px;
            margin: 0;
        }
        .container {
            background: var(--card);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 20px;
            width: 100%;
            max-width: 700px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
        }
        h2 { text-align: center; color: var(--primary); margin-bottom: 5px; }
        p.subtitle { text-align: center; font-size: 0.9em; opacity: 0.7; margin-bottom: 25px; }
        
        label { display: block; margin-bottom: 8px; font-weight: 400; }
        input, textarea {
            width: 100%;
            background: rgba(15, 23, 42, 0.8);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: #fff;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-family: 'Fira Code', monospace;
            box-sizing: border-box;
        }
        textarea { resize: vertical; min-height: 250px; }
        
        .suggestions { margin-bottom: 20px; display: flex; gap: 8px; flex-wrap: wrap; }
        .tag {
            background: rgba(0, 210, 255, 0.1);
            border: 1px solid var(--primary);
            color: var(--primary);
            padding: 4px 12px;
            border-radius: 20px;
            cursor: pointer;
            font-size: 0.85em;
            transition: 0.3s;
        }
        .tag:hover { background: var(--primary); color: #000; }

        button {
            width: 100%;
            padding: 15px;
            background: linear-gradient(to right, var(--primary), var(--secondary));
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 1.1em;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            box-shadow: 0 4px 15px rgba(0, 210, 255, 0.3);
        }
        button:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(0, 210, 255, 0.5); }
        
        footer {
            margin-top: 30px;
            text-align: center;
            font-size: 0.85em;
            opacity: 0.6;
        }
        footer a { color: var(--primary); text-decoration: none; }
    </style>
</head>
<body>

<div class="container">
    <h2>🛠 File Generator</h2>
    <p class="subtitle">สร้างโค้ดและดาวน์โหลดไฟล์ง่ายๆ ในคลิกเดียว</p>
    
    <form method="POST">
        <label>แนะนำนามสกุลไฟล์:</label>
        <div class="suggestions">
            <span class="tag" onclick="setName('index.html')">HTML</span>
            <span class="tag" onclick="setName('script.py')">Python</span>
            <span class="tag" onclick="setName('style.css')">CSS</span>
            <span class="tag" onclick="setName('bot.js')">JavaScript</span>
            <span class="tag" onclick="setName('note.txt')">Text</span>
        </div>

        <label>ชื่อไฟล์:</label>
        <input type="text" id="filename" name="filename" placeholder="เช่น myproject.html" required>
        
        <label>โค้ดหรือข้อความ (ไม่จำกัด):</label>
        <textarea name="content" placeholder="วางโค้     ดของคุณที่นี่..." required></textarea>
        
        <button type="submit">🚀 สร้างและดาวน์โหลดไฟล์</button>
    </form>
</div>

<footer>
    สร้างโดย <strong>eyexay337</strong> | ติดต่องาน: <a href="mailto:eyexay337@gmail.com">eyexay337@gmail.com</a>
</footer>

<script>
    function setName(val) {
        document.getElementById('filename').value = val;
    }
</script>

</body>
</html>
"""

@app.route('/', methods=['GET', 'POST'])
def index():
    if request.method == 'POST':
        filename = request.form.get('filename')
        content = request.form.get('content')
        
        # สร้าง Buffer ในหน่วยความจำเพื่อส่งไฟล์
        proxy = io.BytesIO()
        proxy.write(content.encode('utf-8'))
        proxy.seek(0)
        
        return send_file(
            proxy,
            as_attachment=True,
            download_name=filename,
            mimetype='application/octet-stream'
        )
    return render_template_string(HTML_TEMPLATE)

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8082)

