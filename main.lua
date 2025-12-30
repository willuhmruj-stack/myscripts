local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()
local Player = game.Players.LocalPlayer
local Window = OrionLib:MakeWindow({Name = "ruj56 Hub", HidePremium = false, SaveConfig = false, IntroText = "ruj56 Hub"})
local Tab1 = Window:MakeTab({Name = "🏃 ตัวละคร", Icon = "rbxassetid://4483345998"})

Tab1:AddSlider({
    Name = "WalkSpeed",
    Min = 16, Max = 500, Default = 16,
    Callback = function(Value)
        if Player.Character and Player.Character:FindFirstChild("Humanoid") then
            Player.Character.Humanoid.WalkSpeed = Value
        end
    end    
})
OrionLib:Init()

