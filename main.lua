local OrionLib = loadstring(game:HttpGet(("https://raw.githubusercontent.com/shlexware/Orion/main/source")))()
local Window = OrionLib:MakeWindow({Name = "Rujggg Hub", HidePremium = false, SaveConfig = true})

-- สร้างแท็บเมนู
local Tab = Window:MakeTab({Name = "ฟังก์ชันหลัก"})

-- 1. ปุ่มปรับความเร็ว (Slider)
Tab:AddSlider({
    Name = "ความเร็ว (WalkSpeed)",
    Min = 16,
    Max = 300,
    Default = 16,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "Speed",
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end    
})

-- 2. ปุ่มกระโดดสูง (Toggle)
Tab:AddToggle({
    Name = "กระโดดสูงไม่จำกัด",
    Default = false,
    Callback = function(Value)
        _G.InfJump = Value
    end
})

-- ระบบรองรับการกระโดด
game:GetService("UserInputService").JumpRequest:Connect(function()
    if _G.InfJump then
        game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

-- 3. ปุ่มกดเพื่อวาร์ปไปจุดเกิด
Tab:AddButton({
    Name = "กลับจุดเกิด (Reset Pos)",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)
    end    
})

OrionLib:Init()

