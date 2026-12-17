-- SUSPECT UI demo for Delta
-- Visual interface only: does not change game movement, combat, teleport, or other gameplay.

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

pcall(function()
    local old = CoreGui:FindFirstChild("SUSPECT_UI")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "SUSPECT_UI"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local panel = Instance.new("Frame")
panel.Name = "Main"
panel.Size = UDim2.fromOffset(330, 390)
panel.Position = UDim2.new(0, 18, 0.5, -195)
panel.BackgroundColor3 = Color3.fromRGB(12, 10, 22)
panel.BackgroundTransparency = 0.12
panel.BorderSizePixel = 0
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 16)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(35, 115, 255)
stroke.Thickness = 2
stroke.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 48)
title.Position = UDim2.fromOffset(10, 6)
title.BackgroundTransparency = 1
title.Text = "SUSPECT"
title.TextColor3 = Color3.fromRGB(30, 125, 255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 32
title.Parent = panel

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -20, 0, 24)
subtitle.Position = UDim2.fromOffset(10, 52)
subtitle.BackgroundTransparency = 1
subtitle.Text = "SPEED CONFIGURATION"
subtitle.TextColor3 = Color3.new(1, 1, 1)
subtitle.Font = Enum.Font.GothamBold
subtitle.TextSize = 15
subtitle.Parent = panel

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -20, 1, -132)
content.Position = UDim2.fromOffset(10, 82)
content.BackgroundTransparency = 1
content.Parent = panel

local pages = {}
local function makePage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content
    pages[name] = page
    return page
end

local function row(parent, text, value, y)
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1, 0, 0, 42)
    item.Position = UDim2.fromOffset(0, y)
    item.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    item.BackgroundTransparency = 0.28
    item.BorderSizePixel = 0
    item.Text = "  " .. text .. "     " .. value
    item.TextColor3 = Color3.new(1, 1, 1)
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.Font = Enum.Font.GothamBold
    item.TextSize = 17
    item.Parent = parent
    Instance.new("UICorner", item).CornerRadius = UDim.new(0, 10)
end

local movement = makePage("MOVEMENT")
row(movement, "Normal Speed", "60", 0)
row(movement, "Carry Speed", "30", 50)
row(movement, "Mode", "CARRY", 100)
row(movement, "Speed display", "60", 150)

local combat = makePage("COMBAT")
row(combat, "Combat page", "VISUAL ONLY", 0)
row(combat, "No gameplay actions", "", 50)

local visuals = makePage("VISUALS")
row(visuals, "Panel theme", "BLUE", 0)
row(visuals, "Transparency", "12%", 50)

local setting = makePage("SETTING")
row(setting, "Interface", "SUSPECT", 0)
row(setting, "Version", "UI DEMO", 50)

local cnt = makePage("CNT")
row(cnt, "Controls", "UI ONLY", 0)
row(cnt, "No game changes", "", 50)

local tabs = Instance.new("Frame")
tabs.Size = UDim2.new(1, -16, 0, 38)
tabs.Position = UDim2.new(0, 8, 1, -44)
tabs.BackgroundTransparency = 1
tabs.Parent = panel

local names = {"MOVEMENT", "COMBAT", "VISUALS", "SETTING", "CNT"}
local current = "MOVEMENT"
local function showPage(name)
    current = name
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
    subtitle.Text = name == "MOVEMENT" and "SPEED CONFIGURATION" or name
    for _, child in ipairs(tabs:GetChildren()) do
        if child:IsA("TextButton") then
            child.BackgroundColor3 = child.Name == name and Color3.fromRGB(20, 90, 190) or Color3.fromRGB(25, 25, 35)
        end
    end
end

for i, name in ipairs(names) do
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(0, 59, 1, 0)
    button.Position = UDim2.fromOffset((i - 1) * 62, 0)
    button.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    button.BorderSizePixel = 0
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 9
    button.Parent = tabs
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)
    button.MouseButton1Click:Connect(function() showPage(name) end)
end

local openButton = Instance.new("TextButton")
openButton.Size = UDim2.fromOffset(132, 42)
openButton.Position = UDim2.fromOffset(16, 16)
openButton.BackgroundColor3 = Color3.new(0, 0, 0)
openButton.BorderSizePixel = 0
openButton.Text = "SUSPECT"
openButton.TextColor3 = Color3.new(1, 1, 1)
openButton.Font = Enum.Font.GothamBlack
openButton.TextSize = 22
openButton.Parent = gui
Instance.new("UICorner", openButton).CornerRadius = UDim.new(1, 0)

openButton.MouseButton1Click:Connect(function()
    panel.Visible = not panel.Visible
end)

showPage("MOVEMENT")
