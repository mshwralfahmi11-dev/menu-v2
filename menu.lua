-- Simple Menu v2 🔥

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()

-- GUI
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
ScreenGui.Parent = game.CoreGui
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 200, 0, 250)
Frame.Position = UDim2.new(0.1, 0, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.BorderSizePixel = 0

-- Drag
Frame.Active = true
Frame.Draggable = true

-- Invisible Button
local ButtonInvisible = Instance.new("TextButton")
ButtonInvisible.Parent = Frame
ButtonInvisible.Size = UDim2.new(1,0,0.2,0)
ButtonInvisible.Position = UDim2.new(0,0,0,0)
ButtonInvisible.BackgroundColor3 = Color3.fromRGB(50,50,50)
ButtonInvisible.TextColor3 = Color3.fromRGB(255,255,255)
ButtonInvisible.Text = "Invisible 👻"

local invisible = false
ButtonInvisible.MouseButton1Click:Connect(function()
    invisible = not invisible
    for _, v in pairs(char:GetDescendants()) do
        if v:IsA("BasePart") then
            v.LocalTransparencyModifier = invisible and 1 or 0
        end
    end
end)

-- Speed Button
local ButtonSpeed = Instance.new("TextButton")
ButtonSpeed.Parent = Frame
ButtonSpeed.Size = UDim
