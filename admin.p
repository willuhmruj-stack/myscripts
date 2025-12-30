import os, json, subprocess, time

# Path Configuration
DB_DIR = os.path.join(os.getcwd(), "system_db")
KEYS_FILE = os.path.join(DB_DIR, "keys.json")
STATUS_FILE = os.path.join(DB_DIR, "order_status.json")
STORAGE_PATH = os.path.expanduser("~/storage/shared/Download/Server_Im_Orders")

def db_op(file, data=None):
    if data is None:
        if not os.path.exists(file): return {}
        with open(file, "r", encoding="utf-8") as f: return json.load(f)
    else:
        with open(file, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=4, ensure_ascii=False)

def clear(): os.system('clear')

def main():
    while True:
        clear()
        print("="*50)
        print("      🛰️  IM SERVER ULTIMATE CONTROL PANEL")
        print("="*50)
        print(" [1] 📂 ตรวจดูงานใหม่ & ข้อมูลลูกค้า")
        print(" [2] 🚀 สั่งรันพอร์ตลูกค้า (Local)")
        print(" [3] 🛑 ดูพอร์ตที่รันอยู่ & ปิดพอร์ต")
        print(" [4] 🔗 สร้างลิงก์ออนไลน์ (Cloudflare Tunnel)")
        print(" [5] 🔑 จัดการคีย์ (สร้าง/ลบ/ดู)")
        print(" [6] 📤 อัปเดตลิงก์คืนหน้า Dashboard")
        print(" [0] ออกจากโปรแกรม")
        print("="*50)
        choice = input("เลือกเมนู: ")

        if choice == '1':
            clear()
            print("--- รายการงานลูกค้า ---\n")
            if os.path.exists(STORAGE_PATH):
                for folder in os.listdir(STORAGE_PATH):
                    print(f"📦 โฟลเดอร์: {folder}")
                    info = os.path.join(STORAGE_PATH, folder, "customer_info.txt")
                    if os.path.exists(info):
                        with open(info, "r", encoding="utf-8") as f: print(f.read())
                    print("-" * 20)
            input("\nกด Enter เพื่อกลับ...")

        elif choice == '2':
            fld = input("\nใส่ชื่อโฟลเดอร์ลูกค้า: ")
            pt = input("ตั้งพอร์ตที่จะรัน: ")
            path = os.path.join(STORAGE_PATH, fld)
            if os.path.exists(path):
                subprocess.Popen(['python', '-m', 'http.server', pt], cwd=path, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                print(f"✅ รันพอร์ต {pt} เรียบร้อยแล้ว")
            else: print("❌ ไม่พบโฟลเดอร์")
            input("Enter...")

        elif choice == '3':
            clear()
            print("--- รายการพอร์ตที่กำลังรันอยู่ ---")
            os.system("netstat -ltnp | grep python")
            print("-" * 30)
            pt = input("ใส่พอร์ตที่ต้องการปิด (Enter เพื่อออก): ")
            if pt:
                os.system(f"fuser -k {pt}/tcp")
                print(f"🛑 ปิดพอร์ต {pt} แล้ว")
            input("Enter...")

        elif choice == '4':
            pt = input("\nระบุพอร์ตลูกค้า (เช่น 9001): ")
            print("\n⚠️  ก๊อปปี้ลิงก์ HTTPS แล้วกด Ctrl+C เพื่อกลับแอดมิน")
            time.sleep(1)
            try:
                subprocess.run(["cloudflared", "tunnel", "--url", f"http://localhost:{pt}"])
            except KeyboardInterrupt:
                print("\n✅ ระบบทำงานเบื้องหลังแล้ว")
            input("Enter...")

        elif choice == '5':
            while True:
                clear()
                keys = db_op(KEYS_FILE)
                print(f"--- จัดการคีย์ (ทั้งหมด {len(keys)}) ---")
                for k in keys: print(f" • {k}")
                print("\n[A] เพิ่ม [D] ลบ [B] กลับ")
                act = input("> ").lower()
                if act == 'a':
                    nk = input("ชื่อคีย์ใหม่: ")
                    keys[nk] = {"created": time.ctime()}
                    db_op(KEYS_FILE, keys)
                elif act == 'd':
                    dk = input("คีย์ที่จะลบ: ")
                    if dk in keys: del keys[dk]; db_op(KEYS_FILE, keys)
                elif act == 'b': break

        elif choice == '6':
            db = db_op(STATUS_FILE)
            key = input("\nใส่ Key ลูกค้า: ")
            if key in db:
                ln = input("วางลิงก์ HTTPS: ")
                db[key].update({"link": ln, "status": "✅ ออนไลน์เรียบร้อย", "upd": time.strftime('%H:%M')})
                db_op(STATUS_FILE, db)
                print("✅ ส่งลิงก์สำเร็จ")
            else: print("❌ ไม่พบคีย์")
            input("Enter...")

        elif choice == '0': break

if __name__ == '__main__':
    main()


