--[[
    Orb Hub | Sword Factory
    Key: orbhub
    Features: Auto Upgrade Workers, Auto Prestige, Auto Island, Auto PVP, Auto Kill Mobs
--]]

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local CoreGui          = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Workspace        = game:GetService("Workspace")
local Lighting         = game:GetService("Lighting")
local ReplicatedStorage= game:GetService("ReplicatedStorage")

local lp = Players.LocalPlayer

pcall(function()
    for _, name in ipairs({"OrbHub_KeyUI", "OrbHub_SwordFactory"}) do
        local old = CoreGui:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

-------------------------------------------------------------------------
-- KEY SYSTEM
-------------------------------------------------------------------------
local VALID_KEY    = "orbhub"
local DISCORD_LINK = "https://discord.gg/AG9bjcurht"

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "OrbHub_KeyUI"; KeyGui.ResetOnSpawn = false
KeyGui.IgnoreGuiInset = true; KeyGui.Parent = CoreGui

local Blur = Instance.new("BlurEffect")
Blur.Size = 20; Blur.Parent = Lighting

local Overlay = Instance.new("Frame", KeyGui)
Overlay.Size = UDim2.new(1,0,1,0)
Overlay.BackgroundColor3 = Color3.fromRGB(4,6,10)
Overlay.BackgroundTransparency = 0.25
Overlay.BorderSizePixel = 0

local Card = Instance.new("Frame", KeyGui)
Card.Size = UDim2.new(0,340,0,270)
Card.Position = UDim2.new(0.5,-170,0.5,-135)
Card.BackgroundColor3 = Color3.fromRGB(10,13,20)
Card.BorderSizePixel = 0
Instance.new("UICorner", Card).CornerRadius = UDim.new(0,16)
local cs = Instance.new("UIStroke", Card)
cs.Color = Color3.fromRGB(35,125,255); cs.Thickness = 2

local GlowBar = Instance.new("Frame", Card)
GlowBar.Size = UDim2.new(1,0,0,4)
GlowBar.BackgroundColor3 = Color3.fromRGB(35,125,255)
GlowBar.BorderSizePixel = 0
Instance.new("UICorner", GlowBar).CornerRadius = UDim.new(0,16)

local Logo = Instance.new("TextLabel", Card)
Logo.Size = UDim2.new(1,0,0,42); Logo.Position = UDim2.new(0,0,0,16)
Logo.BackgroundTransparency = 1; Logo.Text = "⚡  Orb Hub"
Logo.TextColor3 = Color3.fromRGB(35,125,255)
Logo.Font = Enum.Font.GothamBold; Logo.TextSize = 24

local GameLabel = Instance.new("TextLabel", Card)
GameLabel.Size = UDim2.new(1,0,0,22); GameLabel.Position = UDim2.new(0,0,0,56)
GameLabel.BackgroundTransparency = 1; GameLabel.Text = "Sword Factory"
GameLabel.TextColor3 = Color3.fromRGB(100,120,160)
GameLabel.Font = Enum.Font.Gotham; GameLabel.TextSize = 12

local Div = Instance.new("Frame", Card)
Div.Size = UDim2.new(0.85,0,0,1); Div.Position = UDim2.new(0.075,0,0,85)
Div.BackgroundColor3 = Color3.fromRGB(30,38,55); Div.BorderSizePixel = 0

local DiscordNote = Instance.new("TextLabel", Card)
DiscordNote.Size = UDim2.new(0.85,0,0,32); DiscordNote.Position = UDim2.new(0.075,0,0,95)
DiscordNote.BackgroundTransparency = 1
DiscordNote.Text = "🔗  Get your key by joining our Discord"
DiscordNote.TextColor3 = Color3.fromRGB(140,160,200)
DiscordNote.Font = Enum.Font.Gotham; DiscordNote.TextSize = 12
DiscordNote.TextWrapped = true

local CopyBtn = Instance.new("TextButton", Card)
CopyBtn.Size = UDim2.new(0.85,0,0,36); CopyBtn.Position = UDim2.new(0.075,0,0,128)
CopyBtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
CopyBtn.TextColor3 = Color3.new(1,1,1); CopyBtn.Text = "📋  Copy Discord Link"
CopyBtn.Font = Enum.Font.GothamBold; CopyBtn.TextSize = 13
CopyBtn.BorderSizePixel = 0
Instance.new("UICorner", CopyBtn).CornerRadius = UDim.new(0,8)
CopyBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    CopyBtn.Text = "✅  Copied!"; CopyBtn.BackgroundColor3 = Color3.fromRGB(50,180,100)
    task.wait(2); CopyBtn.Text = "📋  Copy Discord Link"; CopyBtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
end)

local KeyBox = Instance.new("TextBox", Card)
KeyBox.Size = UDim2.new(0.85,0,0,38); KeyBox.Position = UDim2.new(0.075,0,0,175)
KeyBox.BackgroundColor3 = Color3.fromRGB(16,20,30)
KeyBox.TextColor3 = Color3.new(1,1,1); KeyBox.PlaceholderText = "Enter key..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(65,80,110)
KeyBox.Text = ""; KeyBox.Font = Enum.Font.GothamBold; KeyBox.TextSize = 14
KeyBox.ClearTextOnFocus = false; KeyBox.BorderSizePixel = 0
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0,8)
local kbs = Instance.new("UIStroke", KeyBox)
kbs.Color = Color3.fromRGB(35,125,255); kbs.Thickness = 1; kbs.Transparency = 0.5

local StatusLbl = Instance.new("TextLabel", Card)
StatusLbl.Size = UDim2.new(0.85,0,0,24); StatusLbl.Position = UDim2.new(0.075,0,0,218)
StatusLbl.BackgroundTransparency = 1; StatusLbl.Text = ""
StatusLbl.TextColor3 = Color3.fromRGB(220,70,70)
StatusLbl.Font = Enum.Font.Gotham; StatusLbl.TextSize = 11
StatusLbl.TextWrapped = true

local SubmitBtn = Instance.new("TextButton", Card)
SubmitBtn.Size = UDim2.new(0.85,0,0,38); SubmitBtn.Position = UDim2.new(0.075,0,0,222)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(35,125,255)
SubmitBtn.TextColor3 = Color3.new(1,1,1); SubmitBtn.Text = "Unlock"
SubmitBtn.Font = Enum.Font.GothamBold; SubmitBtn.TextSize = 14
SubmitBtn.BorderSizePixel = 0
Instance.new("UICorner", SubmitBtn).CornerRadius = UDim.new(0,8)

local keyPassed = false
local function shakeCard()
    local orig = Card.Position
    for i = 1,6 do
        Card.Position = orig + UDim2.new(0,(i%2==0 and 6 or -6),0,0)
        task.wait(0.04)
    end
    Card.Position = orig
end
local function checkKey()
    local entered = KeyBox.Text:lower():gsub("%s+","")
    if entered == VALID_KEY then
        keyPassed = true
        StatusLbl.TextColor3 = Color3.fromRGB(50,200,100)
        StatusLbl.Text = "✅ Correct! Loading..."
        SubmitBtn.BackgroundColor3 = Color3.fromRGB(50,180,100)
        SubmitBtn.Text = "✅ Verified"
        task.wait(1.2); Blur:Destroy(); KeyGui:Destroy()
    else
        shakeCard()
        StatusLbl.TextColor3 = Color3.fromRGB(220,70,70)
        StatusLbl.Text = "❌ Wrong key! Join Discord to get it."
    end
end
SubmitBtn.MouseButton1Click:Connect(checkKey)
KeyBox.FocusLost:Connect(function(e) if e then checkKey() end end)
repeat task.wait(0.1) until keyPassed

-------------------------------------------------------------------------
-- MAIN HUB
-------------------------------------------------------------------------
local function new(class, props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        if k ~= "Parent" then pcall(function() obj[k] = v end) end
    end
    if props.Parent then obj.Parent = props.Parent end
    return obj
end

local COLORS = {
    MainBG       = Color3.fromRGB(11,14,20),
    TabBG        = Color3.fromRGB(15,20,28),
    Border       = Color3.fromRGB(35,125,255),
    TextActive   = Color3.fromRGB(35,125,255),
    TextInactive = Color3.fromRGB(140,140,140),
    RowBG        = Color3.fromRGB(18,24,35),
    ToggleOff    = Color3.fromRGB(40,45,55),
    Green        = Color3.fromRGB(50,200,100),
    Red          = Color3.fromRGB(230,60,60),
}

local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging, dragStart, startPos
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            dragging=true; dragStart=i.Position; startPos=frame.Position
            i.Changed:Connect(function()
                if i.UserInputState==Enum.UserInputState.End then dragging=false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement
        or i.UserInputType==Enum.UserInputType.Touch) then
            local d=i.Position-dragStart
            frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
        end
    end)
end

local ScreenGui = new("ScreenGui",{
    Name="OrbHub_SwordFactory",ResetOnSpawn=false,
    IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,Parent=CoreGui,
})

local ToggleIcon = new("TextButton",{
    Size=UDim2.new(0,45,0,45),Position=UDim2.new(0.05,0,0.2,0),
    BackgroundColor3=COLORS.MainBG,Text="O",TextColor3=COLORS.Border,
    Font=Enum.Font.GothamBold,TextSize=20,Parent=ScreenGui,
})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=ToggleIcon})
new("UIStroke",{Color=COLORS.Border,Thickness=1.5,Parent=ToggleIcon})

local MainFrame = new("Frame",{
    Size=UDim2.new(0,360,0,430),Position=UDim2.new(0.5,-180,0.5,-215),
    BackgroundColor3=COLORS.MainBG,BackgroundTransparency=0.1,
    ClipsDescendants=true,Visible=false,Parent=ScreenGui,
})
new("UICorner",{CornerRadius=UDim.new(0,12),Parent=MainFrame})
new("UIStroke",{Color=COLORS.Border,Thickness=2,Parent=MainFrame})

local Header = new("Frame",{Size=UDim2.new(1,0,0,45),BackgroundTransparency=1,Parent=MainFrame})
new("TextLabel",{
    Text="Orb Hub  |  Sword Factory",TextColor3=COLORS.Border,
    Font=Enum.Font.GothamBold,TextSize=16,
    Size=UDim2.new(0.8,0,1,0),Position=UDim2.new(0.04,0,0,0),
    BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,Parent=Header,
})
new("TextLabel",{
    Text="v1.0",TextColor3=Color3.fromRGB(70,80,100),Font=Enum.Font.Gotham,TextSize=11,
    Size=UDim2.new(0.15,0,1,0),Position=UDim2.new(0.83,0,0,0),
    BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Right,Parent=Header,
})

local TabContainer = new("Frame",{
    Size=UDim2.new(0.92,0,0,30),Position=UDim2.new(0.04,0,0.11,0),
    BackgroundColor3=COLORS.TabBG,Parent=MainFrame,
})
new("UICorner",{CornerRadius=UDim.new(0,6),Parent=TabContainer})
new("UIListLayout",{
    FillDirection=Enum.FillDirection.Horizontal,
    HorizontalAlignment=Enum.HorizontalAlignment.Center,
    Parent=TabContainer,
})

local PageContainer = new("Frame",{
    Size=UDim2.new(1,0,0.83,0),Position=UDim2.new(0,0,0.17,0),
    BackgroundTransparency=1,Parent=MainFrame,
})

makeDraggable(MainFrame,Header); makeDraggable(ToggleIcon)
ToggleIcon.MouseButton1Click:Connect(function() MainFrame.Visible=not MainFrame.Visible end)

local Pages,TabButtons,activeTab={},{},nil
local function createPage(name)
    local Page=new("ScrollingFrame",{
        Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Visible=false,
        ScrollBarThickness=3,ScrollBarImageColor3=COLORS.Border,
        AutomaticCanvasSize=Enum.AutomaticSize.Y,Parent=PageContainer,
    })
    new("UIListLayout",{HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,6),Parent=Page})
    new("UIPadding",{PaddingTop=UDim.new(0,6),Parent=Page})
    Pages[name]=Page
    local TabBtn=new("TextButton",{
        Size=UDim2.new(0.24,0,1,0),BackgroundTransparency=1,
        Text=name,TextColor3=COLORS.TextInactive,
        Font=Enum.Font.GothamBold,TextSize=10,Parent=TabContainer,
    })
    TabBtn.MouseButton1Click:Connect(function()
        if activeTab==name then return end; activeTab=name
        for n,p in pairs(Pages) do p.Visible=(n==name) end
        for n,b in pairs(TabButtons) do b.TextColor3=(n==name) and COLORS.TextActive or COLORS.TextInactive end
    end)
    TabButtons[name]=TabBtn
end

for _,t in ipairs({"Farm","Workers","Combat","Misc"}) do createPage(t) end
activeTab="Farm"; Pages["Farm"].Visible=true
TabButtons["Farm"].TextColor3=COLORS.TextActive

local function addToggle(pageName,label,default,callback)
    local active=default
    local Row=new("Frame",{
        Size=UDim2.new(0.92,0,0,48),BackgroundColor3=COLORS.RowBG,
        BackgroundTransparency=0.4,Parent=Pages[pageName],
    })
    new("UICorner",{CornerRadius=UDim.new(0,8),Parent=Row})
    new("UIStroke",{Color=COLORS.Border,Thickness=1,Transparency=0.8,Parent=Row})
    new("TextLabel",{
        Text=label,Size=UDim2.new(0.65,0,1,0),Position=UDim2.new(0.05,0,0,0),
        TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,
        BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,Parent=Row,
    })
    local TglBg=new("Frame",{
        Size=UDim2.new(0,42,0,20),Position=UDim2.new(1,-52,0.5,-10),
        BackgroundColor3=active and COLORS.Border or COLORS.ToggleOff,Parent=Row,
    })
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=TglBg})
    local Circle=new("Frame",{
        Size=UDim2.new(0,16,0,16),
        Position=active and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8),
        BackgroundColor3=Color3.new(1,1,1),Parent=TglBg,
    })
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=Circle})
    local Btn=new("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",Parent=Row})
    local function setState(state)
        active=state
        local ti=TweenInfo.new(0.18,Enum.EasingStyle.Quad)
        TweenService:Create(TglBg,ti,{BackgroundColor3=active and COLORS.Border or COLORS.ToggleOff}):Play()
        TweenService:Create(Circle,ti,{Position=active and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8)}):Play()
        pcall(callback,active)
    end
    if default then pcall(callback,true) end
    Btn.MouseButton1Click:Connect(function() setState(not active) end)
    return setState
end

local function addLabel(pageName,text)
    new("TextLabel",{
        Size=UDim2.new(0.92,0,0,20),BackgroundTransparency=1,
        Text=text,TextColor3=Color3.fromRGB(80,90,110),
        Font=Enum.Font.GothamBold,TextSize=10,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=Pages[pageName],
    })
end

-------------------------------------------------------------------------
-- HELPERS
-------------------------------------------------------------------------
local function getLocalHRP()
    local c=lp.Character return c and c:FindFirstChild("HumanoidRootPart")
end
local function getLocalHum()
    local c=lp.Character return c and c:FindFirstChildOfClass("Humanoid")
end

-- Get player data / level from leaderstats
local function getPlayerLevel()
    local stats = lp:FindFirstChild("leaderstats") or lp:FindFirstChild("Data") or lp:FindFirstChild("Stats")
    if stats then
        local level = stats:FindFirstChild("Level") or stats:FindFirstChild("Prestige") or stats:FindFirstChild("Stage")
        if level then return tonumber(level.Value) or 0 end
    end
    return 0
end

-- Fire a remote safely
local function fireRemote(path, ...)
    local remote = ReplicatedStorage
    for _, part in ipairs(path) do
        remote = remote:FindFirstChild(part)
        if not remote then return false end
    end
    if remote:IsA("RemoteEvent") then
        remote:FireServer(...)
        return true
    elseif remote:IsA("RemoteFunction") then
        pcall(remote.InvokeServer, remote, ...)
        return true
    end
    return false
end

-- Find any remote by name anywhere in RS
local function findRemote(name)
    for _,v in pairs(ReplicatedStorage:GetDescendants()) do
        if (v:IsA("RemoteEvent") or v:IsA("RemoteFunction")) and v.Name:lower():find(name:lower()) then
            return v
        end
    end
end

-- Find NPC/mob in workspace
local function findMob()
    local hrp = getLocalHRP()
    if not hrp then return nil end
    local nearest, nearDist = nil, math.huge
    for _,obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and obj ~= lp.Character then
            local hum = obj:FindFirstChildOfClass("Humanoid")
            local mobHRP = obj:FindFirstChild("HumanoidRootPart")
            if hum and mobHRP and hum.Health > 0 and not Players:GetPlayerFromCharacter(obj) then
                -- Make sure it's not a friendly NPC (workers etc)
                local n = obj.Name:lower()
                if not n:find("worker") and not n:find("npc") and not n:find("vendor") then
                    local d = (mobHRP.Position - hrp.Position).Magnitude
                    if d < nearDist then
                        nearest = obj
                        nearDist = d
                    end
                end
            end
        end
    end
    return nearest, nearDist
end

-- Find nearest enemy player
local function findEnemyPlayer()
    local hrp = getLocalHRP()
    if not hrp then return nil end
    local nearest, nearHRP, nearDist = nil, nil, math.huge
    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            local eHRP = p.Character:FindFirstChild("HumanoidRootPart")
            local eHum = p.Character:FindFirstChild("Humanoid")
            if eHRP and eHum and eHum.Health > 0 then
                local d = (eHRP.Position - hrp.Position).Magnitude
                if d < nearDist then
                    nearest = p
                    nearHRP = eHRP
                    nearDist = d
                end
            end
        end
    end
    return nearest, nearHRP, nearDist
end

-------------------------------------------------------------------------
-- MODULE: AUTO UPGRADE WORKERS
-- Upgrades: Appraiser, Polisher, Upgrader, Molder, Classifier, Enchanter, Ascender
-------------------------------------------------------------------------
local WORKERS = {
    "Appraiser", "Polisher", "Upgrader",
    "Molder", "Classifier", "Enchanter", "Ascender"
}

local AutoUpgrade = {Enabled=false, Conn=nil, interval=1.5, lastUpgrade=0}

local function upgradeWorker(workerName)
    -- Try common remote patterns for Sword Factory
    local remoteNames = {
        "Upgrade"..workerName,
        "Buy"..workerName,
        workerName.."Upgrade",
        workerName.."Buy",
        "UpgradeWorker",
        "BuyWorker",
        "Upgrade",
        "BuyUpgrade",
    }

    -- Try direct remotes first
    for _,rName in ipairs(remoteNames) do
        local r = findRemote(rName)
        if r then
            if r:IsA("RemoteEvent") then
                r:FireServer(workerName)
                r:FireServer(workerName, 1)
                r:FireServer(1)
            elseif r:IsA("RemoteFunction") then
                pcall(r.InvokeServer, r, workerName)
            end
        end
    end

    -- Try proximity prompts on worker objects
    pcall(function()
        for _,obj in pairs(Workspace:GetDescendants()) do
            if obj.Name:lower():find(workerName:lower()) then
                -- Find upgrade button/proximity prompt
                local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
                    or obj:FindFirstChild("UpgradePrompt")
                    or obj:FindFirstChild("Upgrade")
                if prompt and prompt:IsA("ProximityPrompt") then
                    fireproximityprompt(prompt)
                end
                -- Also look for ClickDetector
                local click = obj:FindFirstChildOfClass("ClickDetector")
                if click then
                    fireclickdetector(click)
                end
            end
        end
    end)
end

local function enableAutoUpgrade()
    if AutoUpgrade.Conn then return end
    AutoUpgrade.Enabled = true
    local workerIdx = 1
    AutoUpgrade.Conn = RunService.Heartbeat:Connect(function()
        if not AutoUpgrade.Enabled then return end
        if tick()-AutoUpgrade.lastUpgrade < AutoUpgrade.interval then return end
        AutoUpgrade.lastUpgrade = tick()
        -- Cycle through all workers
        local worker = WORKERS[workerIdx]
        upgradeWorker(worker)
        workerIdx = (workerIdx % #WORKERS) + 1
    end)
end

local function disableAutoUpgrade()
    AutoUpgrade.Enabled = false
    if AutoUpgrade.Conn then AutoUpgrade.Conn:Disconnect() AutoUpgrade.Conn=nil end
end

-------------------------------------------------------------------------
-- MODULE: AUTO PRESTIGE (at every 100 levels)
-------------------------------------------------------------------------
local AutoPrestige = {
    Enabled      = false,
    Conn         = nil,
    lastPrestige = 0,
    PrestigeAt   = 100, -- prestige every 100 levels
    lastLevel    = 0,
}

local function doPrestige()
    -- Try common prestige remotes
    local prestigeRemotes = {"Prestige","DoPrestige","PrestigeNow","ResetPrestige","Ascend"}
    for _,rName in ipairs(prestigeRemotes) do
        local r = findRemote(rName)
        if r then
            if r:IsA("RemoteEvent") then r:FireServer()
            elseif r:IsA("RemoteFunction") then pcall(r.InvokeServer, r) end
        end
    end
    -- Try proximity prompts named prestige
    pcall(function()
        for _,obj in pairs(Workspace:GetDescendants()) do
            local n = obj.Name:lower()
            if n:find("prestige") or n:find("ascend") then
                local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
                if prompt then pcall(fireproximityprompt, prompt) end
                local click = obj:FindFirstChildOfClass("ClickDetector")
                if click then pcall(fireclickdetector, click) end
            end
        end
    end)
end

local function enableAutoPrestige()
    if AutoPrestige.Conn then return end
    AutoPrestige.Enabled = true
    AutoPrestige.Conn = RunService.Heartbeat:Connect(function()
        if not AutoPrestige.Enabled then return end
        if tick()-AutoPrestige.lastPrestige < 5 then return end -- check every 5s

        local level = getPlayerLevel()
        -- Prestige when level is a multiple of 100 and changed
        if level > 0 and level >= AutoPrestige.PrestigeAt
        and level ~= AutoPrestige.lastLevel
        and level % AutoPrestige.PrestigeAt == 0 then
            AutoPrestige.lastPrestige = tick()
            AutoPrestige.lastLevel = level
            task.spawn(doPrestige)
        end
    end)
end

local function disableAutoPrestige()
    AutoPrestige.Enabled = false
    if AutoPrestige.Conn then AutoPrestige.Conn:Disconnect() AutoPrestige.Conn=nil end
end

-------------------------------------------------------------------------
-- MODULE: AUTO ISLAND (teleport to highest island)
-------------------------------------------------------------------------
local AutoIsland = {Enabled=false, Conn=nil, lastTeleport=0}

local function goToHighestIsland()
    -- Find highest numbered island in workspace
    local highestIsland = nil
    local highestNum = -math.huge

    for _,obj in pairs(Workspace:GetDescendants()) do
        local n = obj.Name:lower()
        if n:find("island") or n:find("world") or n:find("zone") or n:find("area") then
            -- Extract number from name
            local num = tonumber(obj.Name:match("%d+"))
            if num and num > highestNum then
                highestNum = num
                highestIsland = obj
            end
        end
    end

    -- Also try teleport remotes
    local islandRemotes = {"TeleportIsland","GoToIsland","ChangeIsland","Island","SelectIsland","EnterIsland"}
    for _,rName in ipairs(islandRemotes) do
        local r = findRemote(rName)
        if r then
            if r:IsA("RemoteEvent") then
                r:FireServer(highestNum or 999)
                r:FireServer("highest")
            elseif r:IsA("RemoteFunction") then
                pcall(r.InvokeServer, r, highestNum or 999)
            end
        end
    end

    -- Teleport character to island if found
    if highestIsland then
        local hrp = getLocalHRP()
        if hrp then
            local part = highestIsland:IsA("BasePart") and highestIsland
                or highestIsland:FindFirstChildWhichIsA("BasePart")
            if part then
                hrp.CFrame = part.CFrame + Vector3.new(0, 5, 0)
            end
        end
    end
end

local function enableAutoIsland()
    if AutoIsland.Conn then return end
    AutoIsland.Enabled = true
    -- Teleport immediately
    task.spawn(goToHighestIsland)
    -- Re-teleport every 30s in case we get moved
    AutoIsland.Conn = RunService.Heartbeat:Connect(function()
        if not AutoIsland.Enabled then return end
        if tick()-AutoIsland.lastTeleport < 30 then return end
        AutoIsland.lastTeleport = tick()
        task.spawn(goToHighestIsland)
    end)
end

local function disableAutoIsland()
    AutoIsland.Enabled = false
    if AutoIsland.Conn then AutoIsland.Conn:Disconnect() AutoIsland.Conn=nil end
end

-------------------------------------------------------------------------
-- MODULE: AUTO KILL MOBS
-------------------------------------------------------------------------
local AutoKillMob = {
    Enabled  = false,
    Conn     = nil,
    lastHit  = 0,
    Range    = 30,
    CharConn = nil,
    hrp      = nil,
    hum      = nil,
}

local function setupKillChar(char)
    AutoKillMob.hrp = char:WaitForChild("HumanoidRootPart")
    AutoKillMob.hum = char:WaitForChild("Humanoid")
end

local function enableAutoKillMob()
    if AutoKillMob.Conn then return end
    AutoKillMob.Enabled = true
    if lp.Character then setupKillChar(lp.Character) end
    if AutoKillMob.CharConn then AutoKillMob.CharConn:Disconnect() end
    AutoKillMob.CharConn = lp.CharacterAdded:Connect(setupKillChar)

    AutoKillMob.Conn = RunService.Heartbeat:Connect(function()
        if not AutoKillMob.Enabled then return end
        if tick()-AutoKillMob.lastHit < 0.1 then return end
        AutoKillMob.lastHit = tick()

        local hrp = AutoKillMob.hrp
        local hum = AutoKillMob.hum
        if not hrp or not hum then return end

        local mob, dist = findMob()
        if not mob then return end

        local mobHRP = mob:FindFirstChild("HumanoidRootPart")
        if not mobHRP then return end

        -- Teleport to mob if too far
        if dist > AutoKillMob.Range then
            hrp.CFrame = mobHRP.CFrame * CFrame.new(0,0,-3)
            return
        end

        -- Equip and activate tools
        pcall(function()
            local char = lp.Character
            if not char then return end
            -- Equip sword/weapon
            for _,tool in pairs(char:GetChildren()) do
                if tool:IsA("Tool") then
                    tool:Activate()
                end
            end
            for _,tool in pairs(lp.Backpack:GetChildren()) do
                if tool:IsA("Tool") then
                    hum:EquipTool(tool)
                    task.wait(0.05)
                    tool:Activate()
                end
            end
        end)

        -- Fire damage remotes
        pcall(function()
            for _,remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    local n = remote.Name:lower()
                    if n:find("hit") or n:find("damage") or n:find("attack") or n:find("kill") or n:find("sword") then
                        remote:FireServer(mob, mobHRP.Position)
                    end
                end
            end
        end)

        -- Face the mob
        pcall(function()
            hrp.CFrame = CFrame.lookAt(hrp.Position, Vector3.new(mobHRP.Position.X, hrp.Position.Y, mobHRP.Position.Z))
        end)
    end)
end

local function disableAutoKillMob()
    AutoKillMob.Enabled = false
    if AutoKillMob.Conn then AutoKillMob.Conn:Disconnect() AutoKillMob.Conn=nil end
    if AutoKillMob.CharConn then AutoKillMob.CharConn:Disconnect() AutoKillMob.CharConn=nil end
end

-------------------------------------------------------------------------
-- MODULE: AUTO PVP
-------------------------------------------------------------------------
local AutoPVP = {
    Enabled  = false,
    Conn     = nil,
    lastHit  = 0,
    CharConn = nil,
    hrp      = nil,
    hum      = nil,
}

local function setupPVPChar(char)
    AutoPVP.hrp = char:WaitForChild("HumanoidRootPart")
    AutoPVP.hum = char:WaitForChild("Humanoid")
end

local function enableAutoPVP()
    if AutoPVP.Conn then return end
    AutoPVP.Enabled = true
    if lp.Character then setupPVPChar(lp.Character) end
    if AutoPVP.CharConn then AutoPVP.CharConn:Disconnect() end
    AutoPVP.CharConn = lp.CharacterAdded:Connect(setupPVPChar)

    AutoPVP.Conn = RunService.Heartbeat:Connect(function()
        if not AutoPVP.Enabled then return end
        if tick()-AutoPVP.lastHit < 0.1 then return end
        AutoPVP.lastHit = tick()

        local hrp = AutoPVP.hrp
        local hum = AutoPVP.hum
        if not hrp or not hum then return end

        local _,enemyHRP,dist = findEnemyPlayer()
        if not enemyHRP then return end

        -- Teleport close if too far
        if dist > 20 then
            hrp.CFrame = enemyHRP.CFrame * CFrame.new(0,0,-3)
            return
        end

        -- Activate weapons
        pcall(function()
            local char = lp.Character
            if not char then return end
            for _,tool in pairs(char:GetChildren()) do
                if tool:IsA("Tool") then tool:Activate() end
            end
            for _,tool in pairs(lp.Backpack:GetChildren()) do
                if tool:IsA("Tool") then
                    hum:EquipTool(tool)
                    task.wait(0.05)
                    tool:Activate()
                end
            end
        end)

        -- Fire pvp/hit remotes
        pcall(function()
            for _,remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    local n = remote.Name:lower()
                    if n:find("hit") or n:find("damage") or n:find("attack") or n:find("pvp") or n:find("sword") then
                        remote:FireServer(enemyHRP.Parent, enemyHRP.Position)
                    end
                end
            end
        end)

        -- Face enemy
        pcall(function()
            hrp.CFrame = CFrame.lookAt(hrp.Position, Vector3.new(enemyHRP.Position.X, hrp.Position.Y, enemyHRP.Position.Z))
        end)
    end)
end

local function disableAutoPVP()
    AutoPVP.Enabled = false
    if AutoPVP.Conn then AutoPVP.Conn:Disconnect() AutoPVP.Conn=nil end
    if AutoPVP.CharConn then AutoPVP.CharConn:Disconnect() AutoPVP.CharConn=nil end
end

-------------------------------------------------------------------------
-- BUILD UI
-------------------------------------------------------------------------

-- FARM TAB
addLabel("Farm","  FARMING")
addToggle("Farm","Auto Kill Mobs",   false,function(v) if v then enableAutoKillMob() else disableAutoKillMob() end end)
addToggle("Farm","Auto Highest Island",false,function(v) if v then enableAutoIsland() else disableAutoIsland() end end)
addToggle("Farm","Auto Prestige",    false,function(v) if v then enableAutoPrestige() else disableAutoPrestige() end end)

new("Frame",{
    Size=UDim2.new(0.92,0,0,40),BackgroundColor3=COLORS.RowBG,
    BackgroundTransparency=0.5,Parent=Pages["Farm"],
}):FindFirstChildOfClass("UICorner") or new("UICorner",{CornerRadius=UDim.new(0,8),Parent=Pages["Farm"]:FindFirstChild("Frame") or Pages["Farm"]})

local presInfoBox = new("Frame",{
    Size=UDim2.new(0.92,0,0,38),BackgroundColor3=COLORS.RowBG,
    BackgroundTransparency=0.5,Parent=Pages["Farm"],
})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=presInfoBox})
new("TextLabel",{
    Size=UDim2.new(1,-10,1,0),Position=UDim2.new(0,8,0,0),
    BackgroundTransparency=1,
    Text="  🔄 Auto Prestiges every 100 levels (100, 200, 300...)",
    TextColor3=Color3.fromRGB(120,140,170),Font=Enum.Font.Gotham,TextSize=10,
    TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,Parent=presInfoBox,
})

-- WORKERS TAB
addLabel("Workers","  AUTO UPGRADE")
addToggle("Workers","Auto Upgrade All",false,function(v) if v then enableAutoUpgrade() else disableAutoUpgrade() end end)

-- Individual worker labels
local workerNames = {"Appraiser","Polisher","Upgrader","Molder","Classifier","Enchanter","Ascender"}
for _,w in ipairs(workerNames) do
    local wRow = new("Frame",{
        Size=UDim2.new(0.92,0,0,36),BackgroundColor3=COLORS.RowBG,
        BackgroundTransparency=0.5,Parent=Pages["Workers"],
    })
    new("UICorner",{CornerRadius=UDim.new(0,8),Parent=wRow})
    new("UIStroke",{Color=COLORS.Border,Thickness=1,Transparency=0.9,Parent=wRow})
    new("TextLabel",{
        Text="⚙️  "..w,Size=UDim2.new(0.7,0,1,0),Position=UDim2.new(0.05,0,0,0),
        TextColor3=Color3.fromRGB(180,190,210),Font=Enum.Font.Gotham,TextSize=12,
        BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,Parent=wRow,
    })
    new("TextLabel",{
        Text="AUTO",Size=UDim2.new(0.2,0,0.5,0),Position=UDim2.new(0.78,0,0.25,0),
        TextColor3=COLORS.Green,Font=Enum.Font.GothamBold,TextSize=10,
        BackgroundTransparency=1,Parent=wRow,
    })
end

-- COMBAT TAB
addLabel("Combat","  PVP")
addToggle("Combat","Auto PVP",       false,function(v) if v then enableAutoPVP()      else disableAutoPVP()      end end)

-- MISC TAB
addLabel("Misc","  SETTINGS")
addToggle("Misc","Fullbright",       false,function(v)
    if v then
        _G.FBOrig={Ambient=Lighting.Ambient,OutdoorAmbient=Lighting.OutdoorAmbient,Brightness=Lighting.Brightness,GlobalShadows=Lighting.GlobalShadows}
        Lighting.Ambient=Color3.new(1,1,1); Lighting.OutdoorAmbient=Color3.new(1,1,1)
        Lighting.Brightness=2; Lighting.GlobalShadows=false
    else
        if _G.FBOrig then for k,val in pairs(_G.FBOrig) do pcall(function() Lighting[k]=val end) end end
    end
end)
addToggle("Misc","Optimizer",        false,function(v)
    if v then
        Workspace.Terrain.WaterWaveSize=0; Lighting.GlobalShadows=false
        for _,obj in pairs(game:GetDescendants()) do
            pcall(function()
                if obj:IsA("BasePart") then obj.Material=Enum.Material.Plastic
                elseif obj:IsA("Decal") then obj.Transparency=1 end
            end)
        end
    end
end)

local DR=new("Frame",{Size=UDim2.new(0.92,0,0,46),BackgroundColor3=Color3.fromRGB(88,101,242),BackgroundTransparency=0.3,Parent=Pages["Misc"]})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=DR})
local DRB=new("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="📋  Copy Discord Link",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=13,Parent=DR})
DRB.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    DRB.Text="✅  Copied!"; task.wait(2); DRB.Text="📋  Copy Discord Link"
end)
