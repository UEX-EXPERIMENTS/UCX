-- Unnamed Cracked X
-- Hecho desde cero (sin Rayfield, Orion, etc.)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UnnamedCrackedX"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

--// Main Frame
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 620, 0, 380)
Main.Position = UDim2.new(0.5, -310, 0.5, -190)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Visible = false
Main.Parent = ScreenGui

local UICorner = Instance.new("UICorner", Main)
UICorner.CornerRadius = UDim.new(0, 14)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(80, 140, 255)
Stroke.Thickness = 1.8
Stroke.Transparency = 0.4

-- Título
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "Unnamed Cracked X"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold

-- Tabs
local TabHolder = Instance.new("Frame", Main)
TabHolder.Size = UDim2.new(1, 0, 0, 40)
TabHolder.Position = UDim2.new(0, 0, 0, 50)
TabHolder.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
TabHolder.BorderSizePixel = 0

local Tabs = {"Player", "Visuals", "Misc", "Config"}
local TabButtons = {}
local Pages = {}

for i, tabName in ipairs(Tabs) do
    local TabBtn = Instance.new("TextButton")
    TabBtn.Size = UDim2.new(1/#Tabs, 0, 1, 0)
    TabBtn.Position = UDim2.new((i-1)/#Tabs, 0, 0, 0)
    TabBtn.BackgroundTransparency = 1
    TabBtn.Text = tabName
    TabBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
    TabBtn.Font = Enum.Font.GothamSemibold
    TabBtn.TextSize = 16
    TabBtn.Parent = TabHolder
    
    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, -20, 1, -110)
    Page.Position = UDim2.new(0, 10, 0, 100)
    Page.BackgroundTransparency = 1
    Page.ScrollBarThickness = 5
    Page.Visible = false
    Page.Parent = Main
    
    local List = Instance.new("UIListLayout", Page)
    List.Padding = UDim.new(0, 8)
    List.SortOrder = Enum.SortOrder.LayoutOrder
    
    TabButtons[tabName] = TabBtn
    Pages[tabName] = Page
    
    TabBtn.MouseButton1Click:Connect(function()
        for _, page in pairs(Pages) do page.Visible = false end
        Page.Visible = true
        
        for _, btn in pairs(TabButtons) do
            btn.TextColor3 = Color3.fromRGB(180, 180, 180)
        end
        TabBtn.TextColor3 = Color3.fromRGB(80, 140, 255)
    end)
end

-- Abrir con Insert
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Insert then
        Main.Visible = not Main.Visible
    end
end)

-- Función para crear toggles
local function CreateToggle(parent, text, default, callback)
    local Toggle = Instance.new("TextButton")
    Toggle.Size = UDim2.new(1, -10, 0, 45)
    Toggle.BackgroundColor3 = Color3.fromRGB(28, 28, 35)
    Toggle.Text = "   " .. text
    Toggle.TextColor3 = Color3.fromRGB(220, 220, 220)
    Toggle.TextXAlignment = Enum.TextXAlignment.Left
    Toggle.Font = Enum.Font.GothamSemibold
    Toggle.TextSize = 15
    Toggle.Parent = parent
    
    local Corner = Instance.new("UICorner", Toggle)
    Corner.CornerRadius = UDim.new(0, 10)
    
    local Enabled = default or false
    
    local function Update()
        if Enabled then
            Toggle.BackgroundColor3 = Color3.fromRGB(40, 80, 160)
        else
            Toggle.BackgroundColor3 = Color3.fromRGB(28, 28, 35)
        end
        callback(Enabled)
    end
    
    Toggle.MouseButton1Click:Connect(function()
        Enabled = not Enabled
        Update()
    end)
    
    Update()
    return Toggle
end

-- Función para crear botón
local function CreateButton(parent, text, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -10, 0, 42)
    Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    Btn.Font = Enum.Font.GothamSemibold
    Btn.TextSize = 15
    Btn.Parent = parent
    
    local c = Instance.new("UICorner", Btn)
    c.CornerRadius = UDim.new(0, 10)
    
    Btn.MouseButton1Click:Connect(callback)
end

-- ==================== TABS ====================

-- PLAYER TAB
local PlayerPage = Pages["Player"]
CreateToggle(PlayerPage, "Silent Aim", false, function(v) 
    -- Aquí va tu silent aim logic
    print("Silent Aim:", v)
end)

CreateToggle(PlayerPage, "Aimbot", false, function(v) end)
CreateToggle(PlayerPage, "Ragebot", false, function(v) end)
CreateToggle(PlayerPage, "Trigger Bot", false, function(v) end)
CreateToggle(PlayerPage, "Auto Shoot", false, function(v) end)
CreateToggle(PlayerPage, "Resolver", false, function(v) end)

CreateButton(PlayerPage, "Force Headshot", function()
    print("Force Headshot activado")
end)

-- VISUALS TAB
local VisualsPage = Pages["Visuals"]

CreateToggle(VisualsPage, "ESP Box", false, function(v) end)
CreateToggle(VisualsPage, "ESP Name", false, function(v) end)
CreateToggle(VisualsPage, "ESP Health", false, function(v) end)
CreateToggle(VisualsPage, "Tracers", false, function(v) end)
CreateToggle(VisualsPage, "Skeleton", false, function(v) end)

CreateButton(VisualsPage, "Unlock All Emotes + Skins + Wraps", function()
    -- Unlock All (solo cosméticos)
    warn("Unlock All Cosmetics Activado (Emotes, Skins, Wraps)")
    -- Aquí iría el código de unlock (normalmente cambia valores en ReplicatedStorage o PlayerData)
end)

-- MISC TAB
local MiscPage = Pages["Misc"]
CreateToggle(MiscPage, "Infinite Jump", false, function(v) end)
CreateToggle(MiscPage, "Speed Hack", false, function(v) end)
CreateToggle(MiscPage, "Fly", false, function(v) end)
CreateToggle(MiscPage, "Noclip", false, function(v) end)
CreateToggle(MiscPage, "Anti Aim", false, function(v) end)

-- CONFIG TAB
local ConfigPage = Pages["Config"]
CreateButton(ConfigPage, "Save Config", function() print("Config guardada") end)
CreateButton(ConfigPage, "Load Config", function() print("Config cargada") end)
CreateButton(ConfigPage, "Unload Script", function()
    ScreenGui:Destroy()
end)

-- Abrir primera tab por defecto
Pages["Player"].Visible = true
TabButtons["Player"].TextColor3 = Color3.fromRGB(80, 140, 255)

print("Unnamed Cracked X cargado correctamente | Presiona INSERT")
