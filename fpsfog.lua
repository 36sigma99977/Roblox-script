-- Фиолетовый туман + FPS Boost + GUI

local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
ScreenGui.Name = "VisualTweaksUI"
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 200, 0, 120)
Frame.Position = UDim2.new(0, 20, 0, 20)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true

local UICorner = Instance.new("UICorner", Frame)

local function createButton(text, position, callback)
    local button = Instance.new("TextButton", Frame)
    button.Size = UDim2.new(0, 180, 0, 40)
    button.Position = position
    button.Text = text
    button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.SourceSansBold
    button.TextSize = 16
    button.BorderSizePixel = 0
    local corner = Instance.new("UICorner", button)
    button.MouseButton1Click:Connect(callback)
end

local function applyPurpleFog()
    Lighting.FogColor = Color3.fromRGB(128, 0, 255)
    Lighting.FogStart = 0
    Lighting.FogEnd = 100
    Lighting.Brightness = 1
    Lighting.OutdoorAmbient = Color3.fromRGB(64, 0, 128)
    local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
    if atmosphere then
        atmosphere:Destroy()
    end
end

local function boostFPS()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Texture") or v:IsA("Decal") then
            v:Destroy()
        elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
            v:Destroy()
        elseif v:IsA("MeshPart") or v:IsA("BasePart") then
            v.Material = Enum.Material.SmoothPlastic
            v.Reflectance = 0
            v.CastShadow = false
        end
    end
    pcall(function()
        game:GetService("UserSettings"):GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)
end

createButton("💜 Фиолетовый туман", UDim2.new(0, 10, 0, 10), applyPurpleFog)
createButton("🚀 FPS Boost", UDim2.new(0, 10, 0, 60), boostFPS)
