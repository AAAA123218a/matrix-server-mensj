local lighting = game:GetService("Lighting")
lighting.Ambient = Color3.fromRGB(255, 0, 0)
lighting.OutdoorAmbient = Color3.fromRGB(255, 0, 0)
lighting.ColorShift_Top = Color3.fromRGB(255, 0, 0)

for _, child in pairs(lighting:GetChildren()) do
    if child:IsA("Sky") then child:Destroy() end
end

local newSky = Instance.new("Sky")
newSky.SkyboxBk = "rbxassetid://6039267138"
newSky.SkyboxDn = "rbxassetid://6039267138"
newSky.SkyboxFt = "rbxassetid://6039267138"
newSky.SkyboxLf = "rbxassetid://6039267138"
newSky.SkyboxRt = "rbxassetid://6039267138"
newSky.SkyboxUp = "rbxassetid://6039267138"
newSky.Parent = lighting

local baseplate = workspace:FindFirstChild("Baseplate")
if baseplate then
    baseplate.Color = Color3.fromRGB(255, 0, 0)
    baseplate.Material = Enum.Material.Concrete
end

local sound = Instance.new("Sound")
sound.Name = "BackgroundMusic"
sound.SoundId = "rbxassetid://1837874720"
sound.Volume = 1
sound.Looped = true
sound.Parent = workspace
sound:Play()

