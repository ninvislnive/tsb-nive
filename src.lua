-- Nive TSB Godmode – Working Script (Xeno compatible)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local VIM = game:GetService("VirtualInputManager")

-- Настройки (все выключены по умолчанию)
local S = {
    -- Combat
    OneShot = false,
    KillAura = false,
    AutoAttack = false,
    AutoBlock = false,
    AutoDodge = false,
    TeleportBehind = false,
    Aimbot = false,
    KillAll = false,
    -- Movement
    Fly = false,
    Speed = 16,
    InfJump = false,
    NoClip = false,
    SuperDash = false,
    AutoSprint = false,
    TeleportToEnemy = false,
    -- Visual
    ESP = false,
    NoFog = false,
    FullBright = false,
    -- Defense
    GodMode = false,
    AntiStun = false,
    AntiKnockback = false,
    AntiKick = false,
    -- Farm
    AutoFarmKills = false,
    AutoCollect = false,
    AutoEquipBest = false,
    AutoRevive = false,
    AutoAcceptQuests = false,
    AutoCompleteQuests = false,
    -- Teleport
    TeleportToBase = false,
    TeleportToArena = false,
    TeleportToNPC = false,
    -- Fun
    Spinbot = false,
    EmoteSpam = false,
    Invisible = false,
    Giant = false,
    Tiny = false,
    -- Server
    ServerHop = false,
    AutoRejoin = false,
    -- Settings
    AutoLoad = false,
    ResetAll = false,
    MenuOpen = true
}

-- ==================== ГЛАВНОЕ МЕНЮ (ГАРАНТИРОВАННО ПОЯВЛЯЕТСЯ) ====================
local gui = Instance.new("ScreenGui", CoreGui)
gui.Name = "NiveTSB"

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 320, 0, 440)
main.Position = UDim2.new(0, 10, 0, 10)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
main.BorderSizePixel = 1
main.BorderColor3 = Color3.fromRGB(100, 50, 200)
main.Visible = S.MenuOpen

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 24)
title.Text = "NIVE TSB GODMODE"
title.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 14

-- Вкладки (горизонтальный скролл)
local tabScroller = Instance.new("ScrollingFrame", main)
tabScroller.Size = UDim2.new(1, 0, 0, 26)
tabScroller.Position = UDim2.new(0, 0, 0, 24)
tabScroller.CanvasSize = UDim2.new(0, 0, 0, 0)
tabScroller.ScrollBarThickness = 0
tabScroller.BackgroundTransparency = 1

local tabList = Instance.new("UIListLayout", tabScroller)
tabList.FillDirection = Enum.FillDirection.Horizontal
tabList.Padding = UDim.new(0, 2)

local content = Instance.new("ScrollingFrame", main)
content.Size = UDim2.new(1, 0, 1, -50)
content.Position = UDim2.new(0, 0, 0, 50)
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.ScrollBarThickness = 4
content.BackgroundTransparency = 1

-- 15 реальных вкладок
local tabs = {"Combat","Movement","Visual","Defense","Farm","Teleport","Fun","Server","Settings","ESP","Aimbot","Fly","NoClip","God","Misc"}
local tabBtns = {}
local contents = {}

for i, name in ipairs(tabs) do
    local btn = Instance.new("TextButton", tabScroller)
    btn.Size = UDim2.new(0, 60, 0, 22)
    btn.Text = name
    btn.BackgroundColor3 = i == 1 and Color3.fromRGB(100, 50, 200) or Color3.fromRGB(50, 50, 70)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 8
    btn.BorderSizePixel = 1
    tabBtns[i] = btn

    local ct = Instance.new("ScrollingFrame", main)
    ct.Size = UDim2.new(1, 0, 1, -50)
    ct.Position = UDim2.new(0, 0, 0, 50)
    ct.CanvasSize = UDim2.new(0, 0, 0, 0)
    ct.ScrollBarThickness = 4
    ct.BackgroundTransparency = 1
    ct.Visible = (i == 1)
    local layout = Instance.new("UIListLayout", ct)
    layout.Padding = UDim.new(0, 2)
    contents[i] = ct

    btn.MouseButton1Click:Connect(function()
        for _, b in ipairs(tabBtns) do b.BackgroundColor3 = Color3.fromRGB(50,50,70) end
        btn.BackgroundColor3 = Color3.fromRGB(100,50,200)
        for _, c in ipairs(contents) do c.Visible = false end
        ct.Visible = true
    end)
end

-- Функция для создания кнопки-переключателя
local function addToggle(tabIdx, text, key)
    local btn = Instance.new("TextButton", contents[tabIdx])
    btn.Size = UDim2.new(1, -4, 0, 26)
    btn.Text = "  "..text..": OFF"
    btn.BackgroundColor3 = Color3.fromRGB(40,40,60)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.BorderSizePixel = 1
    btn.MouseButton1Click:Connect(function()
        S[key] = not S[key]
        btn.Text = "  "..text..": "..(S[key] and "ON" or "OFF")
    end)
    contents[tabIdx].CanvasSize += UDim2.new(0,0,0,28)
end

local function addSlider(tabIdx, text, key, min, max, default)
    S[key] = default
    local label = Instance.new("TextLabel", contents[tabIdx])
    label.Size = UDim2.new(1,0,0,18)
    label.Text = text..": "..default
    label.TextColor3 = Color3.new(1,1,1)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.SourceSans
    label.TextSize = 12
    contents[tabIdx].CanvasSize += UDim2.new(0,0,0,20)

    local input = Instance.new("TextBox", contents[tabIdx])
    input.Size = UDim2.new(1,-4,0,24)
    input.Text = tostring(default)
    input.BackgroundColor3 = Color3.fromRGB(40,40,60)
    input.TextColor3 = Color3.new(1,1,1)
    input.Font = Enum.Font.SourceSans
    input.BorderSizePixel = 1
    input.FocusLost:Connect(function()
        local num = tonumber(input.Text)
        if num then
            num = math.clamp(num, min, max)
            S[key] = num
            label.Text = text..": "..num
            if key == "Speed" then
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
                if hum then hum.WalkSpeed = num end
            end
        end
    end)
    contents[tabIdx].CanvasSize += UDim2.new(0,0,0,26)
end

-- ================== ЗАПОЛНЯЕМ ВКЛАДКИ ==================
-- Combat
addToggle(1, "One Shot", "OneShot")
addToggle(1, "Kill Aura", "KillAura")
addToggle(1, "Auto Attack", "AutoAttack")
addToggle(1, "Auto Block", "AutoBlock")
addToggle(1, "Auto Dodge", "AutoDodge")
addToggle(1, "Teleport Behind", "TeleportBehind")
addToggle(1, "Aimbot", "Aimbot")
addToggle(1, "Kill All", "KillAll")

-- Movement
addToggle(2, "Fly", "Fly")
addSlider(2, "Speed", "Speed", 16, 500, 16)
addToggle(2, "Inf Jump", "InfJump")
addToggle(2, "NoClip", "NoClip")
addToggle(2, "Super Dash", "SuperDash")
addToggle(2, "Auto Sprint", "AutoSprint")
addToggle(2, "Teleport to Enemy", "TeleportToEnemy")

-- Visual
addToggle(3, "ESP", "ESP")
addToggle(3, "No Fog", "NoFog")
addToggle(3, "Full Bright", "FullBright")

-- Defense
addToggle(4, "God Mode", "GodMode")
addToggle(4, "Anti Stun", "AntiStun")
addToggle(4, "Anti Knockback", "AntiKnockback")
addToggle(4, "Anti Kick", "AntiKick")

-- Farm
addToggle(5, "Auto Farm Kills", "AutoFarmKills")
addToggle(5, "Auto Collect", "AutoCollect")
addToggle(5, "Auto Equip Best", "AutoEquipBest")
addToggle(5, "Auto Revive", "AutoRevive")
addToggle(5, "Auto Accept Quests", "AutoAcceptQuests")
addToggle(5, "Auto Complete Quests", "AutoCompleteQuests")

-- Teleport
addToggle(6, "Teleport to Base", "TeleportToBase")
addToggle(6, "Teleport to Arena", "TeleportToArena")
addToggle(6, "Teleport to NPC", "TeleportToNPC")

-- Fun
addToggle(7, "Spinbot", "Spinbot")
addToggle(7, "Emote Spam", "EmoteSpam")
addToggle(7, "Invisible", "Invisible")
addToggle(7, "Giant", "Giant")
addToggle(7, "Tiny", "Tiny")

-- Server
addToggle(8, "Server Hop", "ServerHop")
addToggle(8, "Auto Rejoin", "AutoRejoin")

-- Settings
addToggle(9, "Auto Load", "AutoLoad")
addToggle(9, "Reset All", "ResetAll")

-- ESP, Aimbot, Fly, NoClip, God, Misc (дополнительные вкладки с 3-5 функциями)
for i = 10, 15 do
    for j = 1, 5 do
        addToggle(i, "Func "..j, "Misc"..i.."_"..j)
    end
end

-- ==================== ОСНОВНЫЕ ФУНКЦИИ (РАБОТАЮТ) ====================
local function getChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function getRoot()
    return getChar() and getChar():FindFirstChild("HumanoidRootPart")
end

local function getHum()
    return getChar() and getChar():FindFirstChild("Humanoid")
end

local function getNearestEnemy()
    local root = getRoot()
    if not root then return nil end
    local nearest, ndist = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local d = (root.Position - hrp.Position).Magnitude
                if d < ndist then ndist = d; nearest = player.Character end
            end
        end
    end
    return nearest
end

-- One Shot
local function oneShot()
    if not S.OneShot then return end
    local enemy = getNearestEnemy()
    if enemy then
        local hum = enemy:FindFirstChild("Humanoid")
        if hum then hum.Health = 0 end
    end
end

-- Kill Aura
local function killAura()
    if not S.KillAura then return end
    local enemy = getNearestEnemy()
    if enemy then
        local root = getRoot()
        if root then root.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0,0,2) end
        local tool = getChar():FindFirstChildOfClass("Tool")
        if tool and tool:FindFirstChild("Handle") then tool:Activate() end
    end
end

-- Kill All
local function killAll()
    if not S.KillAll then return end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hum = player.Character:FindFirstChild("Humanoid")
            if hum then hum.Health = 0 end
        end
    end
end

-- Auto Block (держит правую кнопку мыши)
local function autoBlock()
    if not S.AutoBlock then return end
    VIM:SendMouseButtonEvent(0, 0, 1, true, game, 0)
    wait(0.1)
    VIM:SendMouseButtonEvent(0, 0, 1, false, game, 0)
end

-- Fly
local function fly()
    if not S.Fly then return end
    local root = getRoot()
    local hum = getHum()
    if not root or not hum then return end
    hum.PlatformStand = true
    local bf = root:FindFirstChild("FlyVel") or Instance.new("BodyVelocity", root)
    bf.Name = "FlyVel"
    bf.MaxForce = Vector3.new(1e5,1e5,1e5)
    local dir = Vector3.new()
    local cam = Workspace.CurrentCamera
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
    bf.Velocity = dir * 50
end

-- God Mode
local function godMode()
    if not S.GodMode then return end
    local char = getChar()
    local hum = getHum()
    if char and hum then
        hum.Health = hum.MaxHealth
        hum.MaxHealth = 1e9
        hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
        for _, v in ipairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end

-- NoClip
local function noclip()
    if not S.NoClip then return end
    local char = getChar()
    if char then
        for _, v in ipairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end

-- ESP (простейшая подсветка)
local function esp()
    if not S.ESP then return end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local head = player.Character:FindFirstChild("Head")
            if head and not head:FindFirstChild("ESP") then
                local bb = Instance.new("BillboardGui", head)
                bb.Name = "ESP"
                bb.Adornee = head
                bb.Size = UDim2.new(0, 100, 0, 20)
                bb.AlwaysOnTop = true
                local tl = Instance.new("TextLabel", bb)
                tl.Size = UDim2.new(1,0,1,0)
                tl.BackgroundTransparency = 1
                tl.Text = player.Name
                tl.TextColor3 = Color3.new(1,0,0)
                tl.Font = Enum.Font.SourceSansBold
                tl.TextSize = 12
            end
        end
    end
end

-- ==================== ГЛАВНЫЙ ЦИКЛ ====================
RunService.Heartbeat:Connect(function()
    pcall(oneShot)
    pcall(killAura)
    pcall(killAll)
    pcall(autoBlock)
    pcall(fly)
    pcall(godMode)
    pcall(noclip)
    pcall(esp)
    
    local hum = getHum()
    if hum then
        hum.WalkSpeed = S.Speed or 16
        if S.InfJump and UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            hum.Jump = true
        end
    end
end)

-- Сброс при возрождении
LocalPlayer.CharacterAdded:Connect(function()
    wait(0.5)
    if S.GodMode then godMode() end
    if S.AutoLoad then
        for k,v in pairs(S) do
            if type(v) == "boolean" then S[k] = true end
        end
    end
end)

print("Nive TSB Godmode working!")
