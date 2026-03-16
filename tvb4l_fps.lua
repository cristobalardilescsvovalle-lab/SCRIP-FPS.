--// TVB4L HUB FPS ⚡

local KEY = "TVB4L999"

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "TVB4LHUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- BOTON TOGGLE (abajo)
local toggle = Instance.new("TextButton")
toggle.Parent = gui
toggle.Size = UDim2.new(0,140,0,35)
toggle.Position = UDim2.new(0.5,-70,1,-50)
toggle.Text = "TVB4L HUB"
toggle.BackgroundColor3 = Color3.fromRGB(0,120,255)
toggle.TextColor3 = Color3.new(1,1,1)

-- FRAME PRINCIPAL
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,330,0,220)
frame.Position = UDim2.new(0.5,-165,0.5,-110)
frame.BackgroundColor3 = Color3.fromRGB(0,120,255)
frame.Visible = false

frame.Active = true
frame.Draggable = true

-- TITULO
local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,40)
title.Text = "TVB4L HUB FPS ⚡"
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true

-- KEY FRAME
local keyFrame = Instance.new("Frame")
keyFrame.Parent = frame
keyFrame.Size = UDim2.new(1,0,1,-40)
keyFrame.Position = UDim2.new(0,0,0,40)
keyFrame.BackgroundTransparency = 1

-- KEY BOX
local keyBox = Instance.new("TextBox")
keyBox.Parent = keyFrame
keyBox.Size = UDim2.new(0.8,0,0,35)
keyBox.Position = UDim2.new(0.1,0,0.2,0)
keyBox.PlaceholderText = "Ingresa la key"

-- BOTON KEY
local keyBtn = Instance.new("TextButton")
keyBtn.Parent = keyFrame
keyBtn.Size = UDim2.new(0.6,0,0,35)
keyBtn.Position = UDim2.new(0.2,0,0.4,0)
keyBtn.Text = "VERIFICAR"

-- MENU FPS
local menuFrame = Instance.new("Frame")
menuFrame.Parent = frame
menuFrame.Size = UDim2.new(1,0,1,-40)
menuFrame.Position = UDim2.new(0,0,0,40)
menuFrame.BackgroundTransparency = 1
menuFrame.Visible = false

-- FPS BOOST
local fpsBtn = Instance.new("TextButton")
fpsBtn.Parent = menuFrame
fpsBtn.Size = UDim2.new(0.8,0,0,35)
fpsBtn.Position = UDim2.new(0.1,0,0.2,0)
fpsBtn.Text = "FPS BOOST"

-- ULTRA FPS
local ultraBtn = Instance.new("TextButton")
ultraBtn.Parent = menuFrame
ultraBtn.Size = UDim2.new(0.8,0,0,35)
ultraBtn.Position = UDim2.new(0.1,0,0.4,0)
ultraBtn.Text = "ULTRA FPS"

-- TOGGLE ABRIR / CERRAR
toggle.MouseButton1Click:Connect(function()
frame.Visible = not frame.Visible
end)

-- KEY SYSTEM
keyBtn.MouseButton1Click:Connect(function()

if keyBox.Text == KEY then
keyFrame.Visible = false
menuFrame.Visible = true
else
keyBtn.Text = "KEY INCORRECTA"
end

end)

-- FUNCION CARTOON
local function CartoonGraphics()

for _,v in pairs(workspace:GetDescendants()) do

if v:IsA("BasePart") then
v.Material = Enum.Material.Plastic
v.Reflectance = 0
end

if v:IsA("Texture") or v:IsA("Decal") then
v:Destroy()
end

if v:IsA("MeshPart") then
v.TextureID = ""
end

end

Lighting.GlobalShadows = false
Lighting.Brightness = 2
Lighting.OutdoorAmbient = Color3.fromRGB(150,150,150)

end

-- FPS BOOST
fpsBtn.MouseButton1Click:Connect(function()
CartoonGraphics()
end)

-- ULTRA FPS
ultraBtn.MouseButton1Click:Connect(function()

CartoonGraphics()

for _,v in pairs(workspace:GetDescendants()) do

if v:IsA("ParticleEmitter")
or v:IsA("Smoke")
or v:IsA("Fire")
or v:IsA("Sparkles")
or v:IsA("Trail") then
v:Destroy()
end

end

-- quitar sombras totalmente
Lighting.GlobalShadows = false
Lighting.ShadowSoftness = 0
Lighting.FogEnd = 100000

end)
