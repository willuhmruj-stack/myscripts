-- [[ ruj56 Hub - Version 1.0 ]]
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()
local Player = game.Players.LocalPlayer

-- 1. ระบบแจ้งเตือนตอนรันสคริปต์
OrionLib:MakeNotification({
    Name = "ruj56 Hub",
    Content = "ยินดีต้อนรับท่านแอดมิน: " .. Player.Name,
    Image = "rbxassetid://4483345998",
    Time = 5
})

-- 2. ระบบคัดลอกลิงก์ YouTube NyaAnalyzer อัตโนมัติ (ไว้ซัพพอร์ตช่องคุณ)
setclipboard("https://www.youtube.com/@NyaAnalyzer")

-- 3. สร้างหน้าต่างเมนูหลัก
local Window = OrionLib:MakeWindow({
    Name = "ruj56 Hub | NyaAnalyzer", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "ruj56Config",
    IntroEnabled = true,
    IntroText = "ruj56 Hub"
})

-- 4. แท็บ: ปรับแต่งตัวละคร
local Tab1 = Window:MakeTab({
    Name = "🏃 ตัวละคร",
    Icon = "rbxassetid://4483345998"
})

Tab1:AddSlider({
    Name = "ความเร็ว (WalkSpeed)",
    Min = 16, Max = 500, Default = 16,
    Color = Color3.fromRGB(0, 170, 255),
    Increment = 1, ValueName = "Speed",
    Callback = function(Value)
        Player.Character.Humanoid.WalkSpeed = Value
    end    
})

Tab1:AddToggle({
    Name = "กระโดดไม่จำกัด (Inf Jump)",
    Default = false,
    Callback = function(Value)
        _G.InfJump = Value
    end
})

-- ระบบรองรับ Inf Jump
game:GetService("UserInputService").JumpRequest:Connect(function()
    if _G.InfJump and Player.Character then
        Player.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

-- 5. แท็บ: ระบบอื่นๆ
local Tab2 = Window:MakeTab({
    Name = "⚙️ ระบบ",
    Icon = "rbxassetid://4483345998"
})

Tab2:AddButton({
    Name = "ปิดสคริปต์ (Destroy)",
    Callback = function()
        OrionLib:Destroy()
    end    
})

-- 6. ระบบไอคอนตัว R ลอยได้ (Floating Button)
-- กดที่ตัว R เพื่อเปิด/ปิดเมนูสคริปต์
local ScreenGui = Instance.new("ScreenGui")
local ImageButton = Instance.new("ImageButton")

ScreenGui.Parent = game:GetService("CoreGui")
ImageButton.Parent = ScreenGui
ImageButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
ImageButton.Position = UDim2.new(0.1, 0, 0.2, 0)
ImageButton.Size = UDim2.new(0, 50, 0, 50)
ImageButton.Image = "rbxassetid://6031094678" -- ไอคอนตัว R
ImageButton.Draggable = true

-- ทำให้ลากได้บนมือถือ
local Drag = ImageButton
local gs = game:GetService("GuiService")

ImageButton.MouseButton1Click:Connect(function()
    -- จำลองการกดปุ่ม RightControl เพื่อเปิด/ปิดเมนู Orion
    game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.RightControl, false, game)
end)

OrionLib:Init()

