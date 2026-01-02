--[[ 
OVERDOORS HARD MODE - FULL ENTITIES + TRUST/BETRAYAL + BROKEN GUIDING LIGHT
Hardcore V4 + Custom Entities (ALL)
Delta Safe | One File
by chu be te liet (merged & guarded)
Added: Trust/Betrayal + Broken Guiding Light (assistant)
]]

if getgenv().OVERDOORS_LOADED then return end
getgenv().OVERDOORS_LOADED = true

-- SERVICES
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local P = Players.LocalPlayer

-- small safe helpers
local function safeDo(fn) pcall(fn) end
local function clamp(v,a,b) if v<a then return a end if v>b then return b end return v end

-- wait for PlayerGui (safe)
if P then
    local cnt = 0
    while not (P:FindFirstChild("PlayerGui")) and cnt < 60 do
        task.wait(0.1); cnt = cnt + 1
    end
end

--------------------------------------------------------------------------------
-- (A) Core merged script (intro/notify/entities/etc)
--------------------------------------------------------------------------------

-- INTRO (THE OVERDOORS)
task.spawn(function()
    task.wait(0.5)
    if not P or not P:FindFirstChild("PlayerGui") then return end
    local gui = Instance.new("ScreenGui"); gui.ResetOnSpawn=false; gui.Name="OVERDOORS_INTRO"; gui.Parent=P.PlayerGui
    local txt = Instance.new("TextLabel", gui)
    txt.Size = UDim2.fromScale(1,1); txt.BackgroundTransparency=1
    txt.Text="THE OVERDOORS"; txt.Font=Enum.Font.GothamBlack; txt.TextScaled=true
    txt.TextColor3=Color3.fromRGB(255,0,0); txt.TextTransparency=1
    for i=1,12 do txt.TextTransparency = math.clamp(txt.TextTransparency - 0.08,0,1); task.wait(0.04) end
    task.wait(1.5)
    for i=1,12 do txt.TextTransparency = math.clamp(txt.TextTransparency + 0.08,0,1); task.wait(0.04) end
    gui:Destroy()
end)

-- BOTTOM NOTIFY
task.spawn(function()
    task.wait(3)
    if not P or not P:FindFirstChild("PlayerGui") then return end
    local gui = Instance.new("ScreenGui", P.PlayerGui); gui.ResetOnSpawn=false; gui.Name="OVERDOORS_NOTIFY"
    local msg = Instance.new("TextLabel", gui)
    msg.Size = UDim2.fromScale(1,0.07); msg.Position = UDim2.fromScale(0,0.92)
    msg.BackgroundTransparency=1; msg.TextScaled=true; msg.Font=Enum.Font.GothamBold
    msg.TextColor3 = Color3.fromRGB(170,255,200); msg.TextTransparency=1; msg.Text="script OVERDOORS by chu be te liet"
    pcall(function() TweenService:Create(msg,TweenInfo.new(0.4),{TextTransparency=0}):Play() end)
    task.wait(3)
    pcall(function() TweenService:Create(msg,TweenInfo.new(0.4),{TextTransparency=1}):Play() end)
    task.wait(0.6)
    gui:Destroy()
end)

-- Remove Violet music if present (force)
pcall(function()
    for _,v in ipairs(workspace:GetDescendants()) do
        if v:IsA("Sound") and type(v.SoundId)=="string" and v.SoundId:find("76760458012018") then
            pcall(function() v:Stop(); v:Destroy() end)
        end
    end
end)

-- PLAYER STATS (WalkSpeed=20, JumpPower=38)
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            if not P then return end
            local c = P.Character
            local h = c and c:FindFirstChildOfClass("Humanoid")
            if h then
                h.WalkSpeed = 20
                h.JumpPower = 38
            end
        end)
    end
end)

-- LOAD HARDCORE V4 (guarded)
pcall(function()
    local ok, body = pcall(function()
        return game:HttpGet("https://raw.githubusercontent.com/localplayerr/Doors-stuff/refs/heads/main/Hardcore%20v4%20recreate/main%20code")
    end)
    if ok and body and #body>10 then pcall(loadstring(body)) end
end)

-- SCREECH/HIDE/SPIDER safe config
pcall(function()
    if RS and RS:FindFirstChild("Entities") and RS.Entities:FindFirstChild("Screech") and RS.Entities.Screech:FindFirstChild("Top") then
        RS.Entities.Screech.Top.Eyes.Color = Color3.fromRGB(255,255,0)
    end
    local G
    pcall(function()
        G = (P and P:FindFirstChild("PlayerGui") and P.PlayerGui:FindFirstChild("MainUI") and P.PlayerGui.MainUI:FindFirstChild("Initiator") and P.PlayerGui.MainUI.Initiator:FindFirstChild("Main_Game")) and P.PlayerGui.MainUI.Initiator.Main_Game or nil
    end)
    if G and G.RemoteListener and G.RemoteListener.Modules then
        local M = G.RemoteListener.Modules
        pcall(function()
            if M.Screech and M.Screech.Caught then M.Screech.Caught.SoundId="rbxassetid://7492033495"; M.Screech.Caught.PlaybackSpeed=1.6 end
            if M.Screech and M.Screech.Attack then M.Screech.Attack.SoundId="rbxassetid://8080941676" end
            if M.HideMonster and M.HideMonster.Scare then M.HideMonster.Scare.SoundId="rbxassetid://9126213741" end
            if M.SpiderJumpscare and M.SpiderJumpscare.Scare then M.SpiderJumpscare.Scare.SoundId="rbxassetid://8080941676" end
        end)
    end
end)

-- SPAWNER HELPER (guarded HttpGet + loadstring)
local function spawnLoop(delayTime, url, waitRoom)
    task.spawn(function()
        while true do
            task.wait(delayTime)
            if waitRoom then pcall(function() if RS and RS.GameData and RS.GameData.LatestRoom then RS.GameData.LatestRoom.Changed:Wait() end end) end
            pcall(function()
                local ok, body = pcall(function() return game:HttpGet(url) end)
                if ok and body and #body>10 then
                    pcall(function() loadstring(body)() end)
                end
            end)
        end
    end)
end

-- ENTITIES (list)
local entities = {
    {90,  "https://raw.githubusercontent.com/Junbbinopro/Depth-entity/refs/heads/main/Depth", true},
    {150, "https://raw.githubusercontent.com/Junbbinopro/Guardian-entity/refs/heads/main/Guardian", true},
    {190, "https://raw.githubusercontent.com/Junbbinopro/Wh1t3/refs/heads/main/Entity", true},
    {215, "https://raw.githubusercontent.com/trungdepth-dot/Entity-greance/refs/heads/main/Greance-20", true},
    {250, "https://raw.githubusercontent.com/trungdepth-dot/Entity-surge/refs/heads/main/Surge-20", true},
    {280, "https://raw.githubusercontent.com/trungdepth-dot/Him-entity-doors/refs/heads/main/Him", true},
    {325, "https://pastefy.app/ofutwkjb/raw", true},
    {35,  "https://raw.githubusercontent.com/vct0721/Doors-Stuff/refs/heads/main/Entities/Shocker", false},
    {350, "https://github.com/PABMAXICHAC/doors-monsters-scripts/raw/main/blinkcrux", true},
    {550, "https://raw.githubusercontent.com/trungdepth-dot/Entity-greed/refs/heads/main/Greed-update", true},
    {320, "https://raw.githubusercontent.com/Junbbinopro/Black-smile/refs/heads/main/Black", true},
    {600, "https://raw.githubusercontent.com/Junbbinopro/Munci-entity/refs/heads/main/Munci-20", true},
    {440, "https://raw.githubusercontent.com/Junbbinopro/Blue-face/refs/heads/main/Entity", true},
    {620, "https://raw.githubusercontent.com/Junbbinopro/Hungerd/refs/heads/main/Entity", true},
    {210, "https://raw.githubusercontent.com/Junbbinopro/200-entity/refs/heads/main/Entity", true},
    {290, "https://raw.githubusercontent.com/trungdepth-dot/Entity-bluyer/refs/heads/main/Entity-20", true},
    {230, "https://raw.githubusercontent.com/Junbbinopro/Trauma-entity/refs/heads/main/Trauma", true},
    {420, "https://raw.githubusercontent.com/Junbbinopro/Screamer/refs/heads/main/Entity", false},
}

for _,v in ipairs(entities) do spawnLoop(v[1], v[2], v[3]) end

-- GUIDING LIGHT (load remote candle but we also add our triggers)
pcall(function()
    local ok, body = pcall(function()
        return game:HttpGet("https://raw.githubusercontent.com/Junbbinopro/Guiding-light-candle/refs/heads/main/Candle")
    end)
    if ok and body and #body>10 then pcall(loadstring(body)) end
end)

-- CRUCIFIX loader + try give placeholder if missing
pcall(function()
    local ok, body = pcall(function()
        return game:HttpGet("https://raw.githubusercontent.com/PenguinManiack/Crucifix/main/Crucifix.lua")
    end)
    if ok and body and #body>10 then pcall(loadstring(body)) end

    local function tryGiveCrucifix()
        local candidates = {}
        local function scan(parent)
            for _,v in ipairs(parent:GetDescendants()) do
                if (v:IsA("Tool") or v:IsA("Model")) and v.Name:lower():find("crucifix") then
                    table.insert(candidates, v)
                end
            end
        end
        pcall(function() scan(workspace) end)
        pcall(function() scan(game:GetService("ReplicatedStorage")) end)
        if #candidates > 0 and P and P:FindFirstChild("Backpack") then
            pcall(function()
                local item = candidates[1]:Clone()
                item.Parent = P.Backpack
            end)
            return true
        end
        if P and P:FindFirstChild("Backpack") then
            local ok2, exist = pcall(function() return P.Backpack:FindFirstChild("Crucifix") end)
            if not ok2 or not exist then
                local tool = Instance.new("Tool"); tool.Name="Crucifix"; tool.RequiresHandle=true
                local handle = Instance.new("Part"); handle.Name="Handle"; handle.Size=Vector3.new(1,1,1); handle.CanCollide=false; handle.Transparency=0.7; handle.Parent=tool
                tool.Parent = P.Backpack
                pcall(function() tool.ToolTip = "Crucifix (placeholder)" end)
                return true
            end
        end
        return false
    end

    task.spawn(function()
        for i=1,6 do
            if tryGiveCrucifix() then break end
            task.wait(1.5)
        end
    end)
end)

-- Random screams (85% chance when triggered)
task.spawn(function()
    local screamAssets = {
        "rbxassetid://9043345732",
        "rbxassetid://9043346124",
        "rbxassetid://4714389545",
    }
    while true do
        task.wait(math.random(35,90))
        if math.random() <= 0.85 then
            pcall(function()
                if not P then return end
                local char = P.Character
                local hrp = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso"))
                if not hrp then return end
                local sound = Instance.new("Sound")
                sound.SoundId = screamAssets[math.random(#screamAssets)]
                sound.Volume = math.random(20,50)/20
                sound.PlaybackSpeed = math.random(95,115)/100
                sound.RollOffMode = Enum.RollOffMode.Inverse
                sound.RollOffMinDistance = 8
                sound.RollOffMaxDistance = 80
                sound.Parent = hrp
                sound:Play()
                Debris:AddItem(sound, 8)
            end)
        end
    end
end)

--------------------------------------------------------------------------------
-- (B) TRUST / BETRAYAL + BROKEN GUIDING LIGHT SYSTEM
--------------------------------------------------------------------------------

-- global storage
getgenv().OVERDOORS_TRUST = getgenv().OVERDOORS_TRUST or { trust = 0, betrayal = 0 }
local TR = getgenv().OVERDOORS_TRUST

-- config
local TRUST_INC = 5                 -- +5% when follow guiding light (E)
local BETRAYAL_INC = 10            -- +10% when use crucifix near candle
local TRUST_PENALTY_ON_BETRAY = 15 -- -15% trust when betray
local BROKEN_BASE_CHANCE = 0.15    -- 15% base chance to break candle on use
local BROKEN_EXTRA_PER_BETRAY = 0.01 -- +1% extra break chance per betrayal point
local BROKEN_DURATION = 120        -- seconds the candle stays broken
local INTERACT_DISTANCE = 6        -- studs to consider "near" the candle

-- helper find candles
local function findGuidingCandles()
    local list = {}
    local function scan(parent)
        for _,v in ipairs(parent:GetDescendants()) do
            if v:IsA("Model") or v:IsA("BasePart") then
                local n = (v.Name or ""):lower()
                if n:find("candle") or n:find("guiding") or n:find("guidelight") then
                    table.insert(list, v)
                end
            end
        end
    end
    pcall(function() scan(workspace) end)
    pcall(function() scan(game:GetService("ReplicatedStorage")) end)
    return list
end

-- table to track broken state per instance
local brokenMap = setmetatable({}, {__mode="k"}) -- weak keys

-- UI (trust bar)
local function createTrustUI()
    if not P or not P:FindFirstChild("PlayerGui") then return end
    local gui = Instance.new("ScreenGui"); gui.Name = "OVERDOORS_TRUST_UI"; gui.ResetOnSpawn=false; gui.Parent = P.PlayerGui

    -- try position near kneel if exists (best-effort)
    local kneelButton
    pcall(function()
        for _,g in ipairs(P.PlayerGui:GetDescendants()) do
            if g:IsA("TextButton") or g:IsA("ImageButton") then
                local n = (g.Name or ""):lower()
                local t = (g.Text or ""):lower()
                if n:find("kneel") or t:find("kneel") or t:find("pray") or n:find("pray") then
                    kneelButton = g
                    break
                end
            end
        end
    end)

    local frame = Instance.new("Frame", gui)
    frame.Size = UDim2.new(0,240,0,36)
    frame.BackgroundTransparency = 0.4
    frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
    frame.BorderSizePixel = 0
    frame.AnchorPoint = Vector2.new(0.5,0.5)

    if kneelButton and kneelButton:IsDescendantOf(P.PlayerGui) then
        local pos = kneelButton.AbsolutePosition
        local size = kneelButton.AbsoluteSize
        frame.Position = UDim2.fromOffset(pos.X + size.X/2, pos.Y + size.Y + 10)
        frame.AnchorPoint = Vector2.new(0.5,0)
    else
        frame.Position = UDim2.new(0.5,0,0.85,0)
        frame.AnchorPoint = Vector2.new(0.5,0.5)
    end

    local barBg = Instance.new("Frame", frame)
    barBg.Size = UDim2.new(0.9,0,0.45,0); barBg.Position = UDim2.fromScale(0.05,0.12)
    barBg.BackgroundColor3 = Color3.fromRGB(40,40,40); barBg.BorderSizePixel=0

    local bar = Instance.new("Frame", barBg)
    bar.Size = UDim2.new(0,0,1,0); bar.Position = UDim2.new(0,0,0,0)
    bar.BackgroundColor3 = Color3.fromRGB(40,200,120); bar.BorderSizePixel=0

    local txt = Instance.new("TextLabel", frame)
    txt.Size = UDim2.new(0.9,0,0.45,0); txt.Position = UDim2.new(0.05,0,0.6,0)
    txt.BackgroundTransparency = 1; txt.TextScaled=true; txt.Font=Enum.Font.GothamBold
    txt.TextColor3 = Color3.fromRGB(220,220,220); txt.Text = "Trust: 0%   Betrayal: 0%"

    local function updateUI()
        local trust = TR.trust or 0
        local betray = TR.betrayal or 0
        local w = clamp(trust/100,0,1)
        pcall(function() bar:TweenSize(UDim2.new(w,0,1,0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true) end)
        txt.Text = string.format("Trust: %d%%   Betrayal: %d%%", math.floor(trust), math.floor(betray))
        local g = clamp(trust/100,0,1)
        pcall(function() bar.BackgroundColor3 = Color3.fromHSV(g*0.3, 0.8, 0.9) end)
    end

    updateUI()
    return {gui=gui, update=updateUI}
end

local trustUI = createTrustUI()

-- modify trust safely
local function setTrust(val)
    TR.trust = clamp(math.floor(val+0.5), 0, 100)
    if trustUI and trustUI.update then pcall(trustUI.update) end
end
local function setBetrayal(val)
    TR.betrayal = clamp(math.floor(val+0.5), 0, 100)
    if trustUI and trustUI.update then pcall(trustUI.update) end
end
local function changeTrust(d)
    setTrust((TR.trust or 0) + d)
end
local function changeBetrayal(d)
    setBetrayal((TR.betrayal or 0) + d)
end

-- initial
TR.trust = TR.trust or 0
TR.betrayal = TR.betrayal or 0
if trustUI and trustUI.update then pcall(trustUI.update) end

-- check "near candle"
local function isNearAnyCandle(pos, maxDist)
    local candles = findGuidingCandles()
    for _,c in ipairs(candles) do
        local primary
        if c:IsA("BasePart") then primary = c
        elseif c:IsA("Model") then primary = c:FindFirstChildWhichIsA("BasePart") or c:FindFirstChild("HumanoidRootPart") end
        if primary and primary.Position and pos then
            if (primary.Position - pos).Magnitude <= (maxDist or INTERACT_DISTANCE) then
                return c, primary
            end
        end
    end
    return nil, nil
end

-- function to "break" a candle instance (try many common light types)
local function breakCandleInstance(inst)
    if not inst then return end
    if brokenMap[inst] then return end
    brokenMap[inst] = true
    pcall(function()
        for _,v in ipairs(inst:GetDescendants()) do
            if v:IsA("PointLight") or v:IsA("SurfaceLight") or v:IsA("SpotLight") then
                pcall(function() v.Enabled = false end)
            elseif v:IsA("BasePart") then
                pcall(function() v.Transparency = math.clamp(v.Transparency + 0.5, 0, 1) end)
            end
        end
        if inst:IsA("BasePart") then pcall(function() inst.Transparency = math.clamp(inst.Transparency + 0.5,0,1) end) end
        local s = Instance.new("Sound", workspace)
        s.SoundId = "rbxassetid://12222225"
        s.Volume = 1
        s:Play()
        Debris:AddItem(s, 6)
    end)

    -- schedule restore
    task.spawn(function()
        task.wait(BROKEN_DURATION)
        pcall(function()
            for _,v in ipairs(inst:GetDescendants()) do
                if v:IsA("PointLight") or v:IsA("SurfaceLight") or v:IsA("SpotLight") then
                    pcall(function() v.Enabled = true end)
                end
                if v:IsA("BasePart") then
                    pcall(function() v.Transparency = math.clamp((v.Transparency or 0) - 0.5, 0, 1) end)
                end
            end
        end)
        brokenMap[inst] = nil
    end)
end

-- on interact (E) near candle => increase trust, maybe break
local function onInteractNearCandle(inst)
    if not inst then return end
    if brokenMap[inst] then
        changeTrust(2) -- smaller gain if broken
        return
    end
    changeTrust(TRUST_INC)
    local extra = (TR.betrayal or 0) * BROKEN_EXTRA_PER_BETRAY
    local chance = BROKEN_BASE_CHANCE + extra
    if math.random() < chance then
        breakCandleInstance(inst)
        changeTrust(-10)
    end
end

-- hook input 'E' to interact when near candle
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.E then
        pcall(function()
            if not P then return end
            local char = P.Character
            local hrp = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso"))
            if not hrp then return end
            local inst = isNearAnyCandle(hrp.Position, INTERACT_DISTANCE)
            if inst then
                onInteractNearCandle(inst)
            end
        end)
    end
end)

-- hook to tool activation for Crucifix to increase betrayal if near candle
local function watchCrucifixTool(tool)
    if not tool or not tool:IsA("Tool") then return end
    local function activated()
        pcall(function()
            if not P then return end
            local char = P.Character
            local hrp = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso"))
            if not hrp then return end
            local inst = isNearAnyCandle(hrp.Position, INTERACT_DISTANCE)
            if inst then
                changeBetrayal(BETRAYAL_INC)
                changeTrust(-TRUST_PENALTY_ON_BETRAY)
                if math.random() < 0.5 then breakCandleInstance(inst) end
            end
        end)
    end
    pcall(function() tool.Activated:Connect(activated) end)
end

-- watch Backpack + Character for Crucifix Tools
local function scanForCrucifixAndWatch()
    pcall(function()
        if P and P:FindFirstChild("Backpack") then
            for _,t in ipairs(P.Backpack:GetChildren()) do
                if t:IsA("Tool") and t.Name:lower():find("crucifix") then
                    watchCrucifixTool(t)
                end
            end
            P.Backpack.ChildAdded:Connect(function(c) if c:IsA("Tool") and c.Name:lower():find("crucifix") then watchCrucifixTool(c) end end)
        end
        if P and P:FindFirstChild("Character") then
            for _,t in ipairs(P.Character:GetChildren()) do
                if t:IsA("Tool") and t.Name:lower():find("crucifix") then
                    watchCrucifixTool(t)
                end
            end
            P.Character.ChildAdded:Connect(function(c) if c:IsA("Tool") and c.Name:lower():find("crucifix") then watchCrucifixTool(c) end end)
        end
    end)
end

-- initial scan and listeners
task.spawn(function()
    scanForCrucifixAndWatch()
    if P then
        P.CharacterAdded:Connect(function() task.wait(1); scanForCrucifixAndWatch() end)
    end
end)

-- try hooking remote/bindable events for candle uses (best-effort)
task.spawn(function()
    local candidates = {}
    local function scanRec(parent)
        for _,v in ipairs(parent:GetDescendants()) do
            if v:IsA("RemoteEvent") or v:IsA("BindableEvent") or v:IsA("RemoteFunction") then
                local n = (v.Name or ""):lower()
                if n:find("candle") or n:find("guid") or n:find("use") then
                    table.insert(candidates, v)
                end
            end
        end
    end
    pcall(function() scanRec(workspace) end)
    pcall(function() scanRec(RS) end)
    for _,ev in ipairs(candidates) do
        pcall(function()
            if ev:IsA("BindableEvent") then
                ev.Event:Connect(function(...) changeTrust(TRUST_INC) end)
            elseif ev:IsA("RemoteEvent") then
                ev.OnClientEvent:Connect(function(...) changeTrust(TRUST_INC) end)
            end
        end)
    end
end)

-- final print
print("OVERDOORS FULL ENTITIES + Trust/Betrayal + Broken Guiding Light loaded")
