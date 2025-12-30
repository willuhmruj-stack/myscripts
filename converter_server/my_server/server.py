from flask import Flask, request, send_from_directory, render_template_string
from PIL import Image
import os

app = Flask(__name__)
UPLOAD_FOLDER = 'uploads'
DOWNLOAD_FOLDER = 'downloads'

# หน้าเว็บง่ายๆ ให้คนมากดอัปโหลด
HTML_TEMPLATE = '''
<!doctype html>
<html>
<head><title>File Converter Server</title></head>
<body>
    <h2>ส่งไฟล์รูปมาแปลงเป็น PNG ที่นี่!</h2>
    <form method="post" enctype="multipart/form-data" action="/convert">
      <input type="file" name="file">
      <input type="submit" value="Upload and Convert">
    </form>
</body>
</html>
'''

@app.route('/')
def index():
    return HTML_TEMPLATE

@app.route('/convert', methods=['POST'])
def convert_file():
    file = request.files['file']
    if file:
        # 1. บันทึกไฟล์ที่ส่งมา
        img_path = os.path.join(UPLOAD_FOLDER, file.filename)
        file.save(img_path)
        
        # 2. ทำการแปลงไฟล์ (ตัวอย่าง: แปลงอะไรก็ตามเป็น PNG)
        img = Image.open(img_path)
        new_filename = os.path.splitext(file.filename)[0] + ".png"
        output_path = os.path.join(DOWNLOAD_FOLDER, new_filename)
        img.save(output_path, "PNG")
        
        # 3. ส่งไฟล์ที่แปลงเสร็จแล้วกลับไปให้คนอัปโหลด
        return send_from_directory(DOWNLOAD_FOLDER, new_filename, as_attachment=True)

if __name__ == '__main__':
    # รันที่ Port 8080
    app.run(host='0.0.0.0', port=8080)

