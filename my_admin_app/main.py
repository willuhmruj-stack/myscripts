from kivy.app import App
from kivy.uix.boxlayout import BoxLayout
from kivy.uix.button import Button
from kivy.uix.label import Label
from kivy.core.window import Window

class AdminApp(App):
    def build(self):
        # ตั้งค่าพื้นหลังสีดำเท่ๆ
        Window.clearcolor = (0.05, 0.05, 0.05, 1)
        
        layout = BoxLayout(orientation='vertical', padding=30, spacing=20)
        
        # หัวข้อแอป
        layout.add_widget(Label(
            text='IM ADMIN PANEL',
            font_size='30sp',
            bold=True,
            color=(0, 1, 0.5, 1) # สีเขียวนีออน
        ))

        # ปุ่มที่ 1: สั่งรันเว็บ (Shop)
        btn_run = Button(
            text='START SERVER',
            size_hint=(1, 0.3),
            background_color=(0.1, 0.6, 1, 1),
            background_normal=''
        )
        layout.add_widget(btn_run)

        # ปุ่มที่ 2: ปิดระบบทั้งหมด
        btn_stop = Button(
            text='STOP ALL SYSTEM',
            size_hint=(1, 0.3),
            background_color=(1, 0.2, 0.2, 1),
            background_normal=''
        )
        layout.add_widget(btn_stop)

        return layout

if __name__ == '__main__':
    AdminApp().run()

