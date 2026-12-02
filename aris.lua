_NotiGui = Instance.new("ScreenGui")
_NotiGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_NotiGui.Name = "BananaNotification"
_NotiParent = nil
pcall(function()
    if type(gethui) == "function" then
        _NotiParent = gethui()
    end
end)
if not _NotiParent then
    pcall(function()
        _NotiParent = game:GetService("CoreGui")
    end)
end
_NotiParented = false
if _NotiParent then
    _NotiParented = pcall(function()
        _NotiGui.Parent = _NotiParent
    end)
end
if not _NotiParented then
    pcall(function()
        _NotiGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    end)
end

_NotiContainer = Instance.new("Frame")
_NotiContainer.Name = "NotiContainer"
_NotiContainer.Parent = _NotiGui
_NotiContainer.AnchorPoint = Vector2.new(1, 1)
_NotiContainer.BackgroundTransparency = 1
_NotiContainer.Position = UDim2.new(1, -5, 1, -5)
_NotiContainer.Size = UDim2.new(0, 350, 1, -10)
_NotiList = Instance.new("UIListLayout")
_NotiList.Parent = _NotiContainer
_NotiList.SortOrder = Enum.SortOrder.LayoutOrder
_NotiList.VerticalAlignment = Enum.VerticalAlignment.Bottom
_NotiList.Padding = UDim.new(0, 5)

function AddNotify(Setting)
    local Title = Setting.Title or ""
    local Description = Setting.Description or Setting.Desc or Setting.Content or ""
    local Duration = Setting.Duration or 5
    local NotiFrame = Instance.new("Frame")
    local Noticontainer = Instance.new("Frame")
    local UICorner = Instance.new("UICorner")
    local Topnoti = Instance.new("Frame")
    local TextLabelNoti = Instance.new("TextLabel")
    local TextLabelNoti2 = Instance.new("TextLabel")
    local CloseContainer = Instance.new("Frame")
    local CloseImage = Instance.new("ImageLabel")
    local CloseBtn = Instance.new("TextButton")
    NotiFrame.Name = "NotiFrame"
    NotiFrame.Parent = _NotiContainer
    NotiFrame.BackgroundTransparency = 1
    NotiFrame.Size = UDim2.new(1, 0, 0, 0)
    NotiFrame.AutomaticSize = Enum.AutomaticSize.Y
    NotiFrame.ClipsDescendants = true
    Noticontainer.Parent = NotiFrame
    Noticontainer.Position = UDim2.new(1, 0, 0, 0)
    Noticontainer.Size = UDim2.new(1, 0, 1, 6)
    Noticontainer.AutomaticSize = Enum.AutomaticSize.Y
    Noticontainer.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    UICorner.CornerRadius = UDim.new(0, 4)
    UICorner.Parent = Noticontainer
    Topnoti.Parent = Noticontainer
    Topnoti.BackgroundTransparency = 1
    Topnoti.Position = UDim2.new(0, 0, 0, 5)
    Topnoti.Size = UDim2.new(1, 0, 0, 25)
    TextLabelNoti.Parent = Topnoti
    TextLabelNoti.BackgroundTransparency = 1
    TextLabelNoti.Position = UDim2.new(0, 8, 0, 0)
    TextLabelNoti.Size = UDim2.new(1, -35, 1, 0)
    TextLabelNoti.Font = Enum.Font.GothamBold
    TextLabelNoti.TextSize = 14
    TextLabelNoti.TextWrapped = true
    TextLabelNoti.TextXAlignment = Enum.TextXAlignment.Left
    TextLabelNoti.RichText = true
    TextLabelNoti.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabelNoti.Text = "<font color=\"rgb(255,80,80)\">Aris Hub&lt;/font&gt; " .. tostring(Title)
    CloseContainer.Parent = Topnoti
    CloseContainer.AnchorPoint = Vector2.new(1, 0.5)
    CloseContainer.BackgroundTransparency = 1
    CloseContainer.Position = UDim2.new(1, -4, 0.5, 0)
    CloseContainer.Size = UDim2.new(0, 22, 0, 22)
    CloseImage.Parent = CloseContainer
    CloseImage.BackgroundTransparency = 1
    CloseImage.Size = UDim2.new(1, 0, 1, 0)
    CloseImage.Image = "rbxassetid://3926305904"
    CloseImage.ImageRectOffset = Vector2.new(284, 4)
    CloseImage.ImageRectSize = Vector2.new(24, 24)
    CloseImage.ImageColor3 = Color3.fromRGB(200, 200, 200)
    CloseBtn.Parent = CloseContainer
    CloseBtn.BackgroundTransparency = 1
    CloseBtn.Size = UDim2.new(1, 0, 1, 0)
    CloseBtn.Text = ""
    CloseBtn.TextSize = 14
    CloseBtn.Font = Enum.Font.SourceSans
    TextLabelNoti2.Parent = Noticontainer
    TextLabelNoti2.BackgroundTransparency = 1
    TextLabelNoti2.Position = UDim2.new(0, 10, 0, 35)
    TextLabelNoti2.Size = UDim2.new(1, -15, 0, 0)
    TextLabelNoti2.Font = Enum.Font.GothamBold
    TextLabelNoti2.Text = tostring(Description)
    TextLabelNoti2.TextSize = 14
    TextLabelNoti2.TextXAlignment = Enum.TextXAlignment.Left
    TextLabelNoti2.RichText = true
    TextLabelNoti2.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextLabelNoti2.AutomaticSize = Enum.AutomaticSize.Y
    TextLabelNoti2.TextWrapped = true
    CloseBtn.ZIndex = 10 
    
    local _closed = false
    local _TS = game:GetService("TweenService")
    
    local function remove()
        if _closed then return end
        _closed = true
        _TS:Create(Noticontainer, TweenInfo.new(0.25), {Position = UDim2.new(1, 0, 0, 0)}):Play()
        task.delay(0.3, function() 
            if NotiFrame and NotiFrame.Parent then NotiFrame:Destroy() end
        end)
    end
    
    _TS:Create(Noticontainer, TweenInfo.new(0.25), {Position = UDim2.new(0, 0, 0, 0)}):Play()
    CloseBtn.MouseButton1Click:Connect(remove)
    task.delay(tonumber(Duration) or 3, remove)
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local Camera = workspace.CurrentCamera
local CoreGui
pcall(function()
    if type(gethui) == "function" then
        CoreGui = gethui()
    end
end)
CoreGui = CoreGui or LocalPlayer:WaitForChild("PlayerGui")
local Mouse = LocalPlayer:GetMouse()

AddNotify({Title="ARIS HUB V1.0 - UNIVERSAL",Description="Safe Mode Fly 300, Silent Aim & Universal Patched!",Duration=8})

_G.Config={
    ESP_Box_P=true,
    ESP_Name_P=true,
    ESP_Health_P=true,
    ESP_Chams_P=true,
    ESP_Distance_P=true,
    ESP_PVP=true,
    ESP_Icons_P=true,
    ESP_Fruit=true,
    Fruit_SpawnNotify=true,
    AntiLava=false,
    Hitbox_P=false,
    HitboxSize=150,
    Hitbox_WallCheck=false,
    Hitbox_Box=false,
    ESP_2D_Hitbox=false,
    Hitbox_ShowFloat=true,
    Hitbox_FloatX=10,
    Hitbox_FloatY=35,
    TeamCheck=true,
    PVPCheck=true,
    SafeZoneCheck=true,
    AntiStun=false,
    LowHP_KS=false,
    Show_Stats=true,
    FastM1=false,
    FastM1_Delay=0,
    FastAttack_Range=200,
    Hitbox_NPC=false,
    HitboxSize_NPC=20,
    Hitbox_Box_NPC=false,
    ESP_NPC_Name=false,
    ESP_NPC_Box=false,
    ESP_NPC_Chams=false,
    TeamCheck_NPC=false,
    MenuOpen=false,
    Desync_HideAuto = false,
    Desync_ShowFloat = false,
    Desync_FloatX = 10,
    Desync_FloatY = 25,
    Desync_Mode = "Fix",
    TP_NPC = false,
    TP_Player = false,
    TP_Height = 15,
    TP_Speed = 350,
    Prediction_Enabled = true,
    Prediction = 0.1,
    BlacklistedNPCs = {},
    SelectedTargetPlayer = nil,
    SelectedTargetNPC = nil,
    SafeMode = false,
    AutoDrop = false,
    InfJump = false,
    WalkOnWater = false,
    SilentAim = false,
    FOV_Radius = 1000,
    SilentAim_ShowFloat = true,
    SilentAim_FloatX = 10,
    SilentAim_FloatY = 15,
    SilentAim_Nearest = true,
    SilentAim_NPC = false,
    SilentAim_Prediction = 0.127,
    SilentAim_M1 = false,
    SilentAim_WallCheck = false,
    GunMultiTarget = false,
    InfEnergy = true,
    InfSoru = false,
    InfiniteObRange = false,
    InfMinkV3 = false
}

_G.WalkSpeed = 77
_G.JumpPower = 50
_G.BypassCF = true
_G.TPY = false
_G.PosY = 80
_G.WalkSpeedEnabled = true
_G.JumpPowerEnabled = false
_G._LastJumpPowerApplied = false
_G.IsFleeing = false
_G.IsForcedDropping = false

_G.DesyncNormal = false
_G.DesyncFast = false
_G.DesyncFix = false

UIS = UserInputService
plr = LocalPlayer

-- LOGIC BLF INFINITY ABILITIES (BỌC AN TOÀN UNIVERSAL)
function isBloxFruits()    return Workspace:FindFirstChild("_WorldOrigin") ~= nil and ReplicatedStorage:FindFirstChild("Remotes") ~= nil
end

function getInfinity_Ability(ability, state)    if not isBloxFruits() then return end
    local char = plr.Character
    if not char then return end

    if ability == "Soru" and state then
        if _G._InfSoruRunning then return end
        _G._InfSoruRunning = true
        task.spawn(function()
            local cachedChar = nil
            local cachedSoruTbl = nil
            while _G.Config.InfSoru do
                local c = plr.Character
                local hum = c and c:FindFirstChildOfClass("Humanoid")
                if c and hum and hum.Health > 0 then
                    pcall(function()
                        if hum:GetAttribute("SoruCharges") ~= 999 then
                            hum:SetAttribute("SoruCharges", 999)
                        end
                        if c:GetAttribute("FlashstepCooldown") ~= 0.99 then
                            c:SetAttribute("FlashstepCooldown", 0.99)
                        end
                    end)
                    if c ~= cachedChar then
                        cachedChar = c
                        cachedSoruTbl = nil
                        pcall(function()
                            local soruScript = c:FindFirstChild("Soru")
                            if soruScript then
                                for _, v in next, getgc() do
                                    if typeof(v) == "function" and getfenv(v).script == soruScript then
                                        for _, upval in next, getupvalues(v) do
                                            if typeof(upval) == "table" and rawget(upval, "LastUse") ~= nil then
                                                cachedSoruTbl = upval
                                                break
                                            end
                                        end
                                        if cachedSoruTbl then break end
                                    end
                                end
                            end
                        end)
                    end
                    if cachedSoruTbl then
                        cachedSoruTbl.LastUse = 0
                    end
                end
                task.wait(0.25)
            end
            _G._InfSoruRunning = false
            pcall(function()
                local c = plr.Character
                local hum = c and c:FindFirstChildOfClass("Humanoid")
                if hum then hum:SetAttribute("SoruCharges", 0) end
                if c then c:SetAttribute("FlashstepCooldown", 0) end
            end)
        end)
    elseif ability == "Energy" and state then
        pcall(function()
            local energy = char:FindFirstChild("Energy")
            if energy then
                local maxEnergy = energy.Value
                energy.Changed:Connect(function()
                    if _G.Config.InfEnergy then
                        energy.Value = maxEnergy
                    end
                end)
            end
        end)
    elseif ability == "Observation" and state then
        task.spawn(function()
            while _G.Config.InfiniteObRange do
                pcall(function()
                    local vision = plr:FindFirstChild("VisionRadius")
                    if vision and vision.Value < 999999 then
                        vision.Value = 999999
                    end
                    local globalMod = ReplicatedStorage:FindFirstChild("Global")
                    if globalMod then
                        local okG, G = pcall(require, globalMod)
                        if okG and type(G) == "table" and type(G.OM) == "table" and G.OM.active then
                            G.OM.radius = 999999
                        end
                    end
                end)
                task.wait(0.2)
            end
            pcall(function()
                local vision = plr:FindFirstChild("VisionRadius")
                if vision and vision.Value >= 999999 then
                    vision.Value = 250
                end
            end)
        end)
    elseif ability == "MinkV3" and state then
        task.spawn(function()
            while _G.Config.InfMinkV3 do
                pcall(function()
                    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
                    local commE = remotes and remotes:FindFirstChild("CommE")
                    if commE then
                        commE:FireServer("ActivateAbility")
                    end
                end)
                task.wait(0.2)
            end
        end)
    end
end

plr.CharacterAdded:Connect(function(newChar)
    task.wait(1)
    if _G.Config.InfSoru then getInfinity_Ability("Soru", true) end
    if _G.Config.InfEnergy then getInfinity_Ability("Energy", true) end
    if _G.Config.InfiniteObRange then getInfinity_Ability("Observation", true) end
end)

task.defer(function()
    if plr.Character then
        if _G.Config.InfEnergy then getInfinity_Ability("Energy", true) end
        if _G.Config.InfSoru then getInfinity_Ability("Soru", true) end
        if _G.Config.InfiniteObRange then getInfinity_Ability("Observation", true) end
    end
end)

getgenv().TweenPaused = false
getgenv().currentMove = nil
getgenv().CurrentTween = nil
getgenv().noclipConn = nil
getgenv().originalCollisions = {}
getgenv().moving = false

moving = false
noclipConn = nil
originalCollisions = {}
moveConn = nil
CAM_LOCK_DIST = 250
camLocked = false
orbitYaw = 0
orbitPitch = 0
lastMousePos = nil
orbitRadius = 0

function enableAntiFall(char)
    if not char or not char:FindFirstChild("Head") then return end
    local head = char.Head
    if not head:FindFirstChild("AntiFallVelocity") then
        local bv = Instance.new("BodyVelocity")
        bv.Name = "AntiFallVelocity"
        bv.Velocity = Vector3.zero
        bv.MaxForce = Vector3.new(9999999, 9999999, 9999999)
        bv.P = 15000
        bv.Parent = head
    end
end

function disableAntiFall(char)
    if char and char:FindFirstChild("Head") then
        local bv = char.Head:FindFirstChild("AntiFallVelocity")
        if bv then bv:Destroy() end
    end
end

function enableNoclip(char)
    originalCollisions = {}
    for _, v in ipairs(char:GetDescendants()) do
        if v:IsA("BasePart") then
            originalCollisions[v] = v.CanCollide
            v.CanCollide = false
        end
    end
    if noclipConn then noclipConn:Disconnect() end
    noclipConn = RunService.Stepped:Connect(function()
        if not moving or not char or not char.Parent then return end
        for _, v in ipairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end)
end

function disableNoclip()
    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end
    for p, s in pairs(originalCollisions) do
        if p and p.Parent then
            p.CanCollide = s
        end
    end
    originalCollisions = {}
end

function stopTween()
    moving = false
    if getgenv().CurrentTween then
        pcall(function() getgenv().CurrentTween:Cancel() end)
        getgenv().CurrentTween = nil
    end
    if getgenv().currentMove then
        getgenv().currentMove:Disconnect()
        getgenv().currentMove = nil
    end
end

function initOrbit(camPos, targetPos)
    orbitRadius = (camPos - targetPos).Magnitude
    local cf = CFrame.new(camPos, targetPos)
    local rx, ry, _ = cf:ToEulerAnglesYXZ()
    orbitPitch = rx
    orbitYaw = ry
    lastMousePos = UIS:GetMouseLocation()
end

function updateOrbit(targetPos)
    local cam = workspace.CurrentCamera
    local mousePos = UIS:GetMouseLocation()
    if lastMousePos then
        local delta = mousePos - lastMousePos
        orbitYaw = orbitYaw - math.rad(delta.X * 0.4)
        orbitPitch = math.clamp(orbitPitch - math.rad(delta.Y * 0.4), math.rad(-80), math.rad(80))
    end
    lastMousePos = mousePos
    local cf = CFrame.new(targetPos)
        * CFrame.fromEulerAnglesYXZ(0, orbitYaw, 0)
        * CFrame.fromEulerAnglesYXZ(orbitPitch, 0, 0)
        * CFrame.new(0, 0, orbitRadius)
    cam.CFrame = CFrame.new(cf.Position, targetPos)
end

function unlockCam()
    if not camLocked then return end
    camLocked = false
    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    local char = plr.Character
    if char then
        workspace.CurrentCamera.CameraSubject = char:FindFirstChildOfClass("Humanoid") or char:FindFirstChild("HumanoidRootPart")
    end
end

function stopMove()
    if moveConn then
        moveConn:Disconnect()
        moveConn = nil
    end
end

function notween(cf)
    local c = plr.Character
    if c and c:FindFirstChild("HumanoidRootPart") then
        c.HumanoidRootPart.CFrame = cf
    end
end

function smartMove(_, targetCF)
    if typeof(targetCF) ~= "CFrame" then return end
    stopMove()

    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 then return end

    hrp.Anchored = false
    hum.Sit = false
    enableNoclip(char)
    enableAntiFall(char)

    local startPos = hrp.Position
    local endPos = targetCF.Position
    local dist = (endPos - startPos).Magnitude
    if dist < 0.1 then
        disableNoclip()
        disableAntiFall(char)
        return
    end

    local speed = _G.Config.TP_Speed or 350
    local traveled = 0
    camLocked = false

    moveConn = RunService.Heartbeat:Connect(function(dt)
        local c = plr.Character
        local h = c and c:FindFirstChild("HumanoidRootPart")
        local hm = c and c:FindFirstChildOfClass("Humanoid")
        if not c or not h or not hm or hm.Health <= 0 then
            stopMove()
            disableNoclip()
            disableAntiFall(c)
            unlockCam()
            return
        end

        if getgenv().TweenPaused then
            stopMove()
            disableNoclip()
            disableAntiFall(c)
            unlockCam()
            return
        end

        traveled = traveled + speed * dt

        if traveled >= dist then
            h.CFrame = targetCF
            stopMove()
            disableNoclip()
            disableAntiFall(c)
            unlockCam()
            return
        end

        local t = traveled / dist
        local pos = startPos:Lerp(endPos, t)
        h.CFrame = CFrame.new(pos, endPos)

        local remainDist = (endPos - pos).Magnitude

        if not camLocked and remainDist <= CAM_LOCK_DIST then
            workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
            local camPos = workspace.CurrentCamera.CFrame.Position
            local camToPlayer = (camPos - pos).Magnitude
            local dirFromTarget = (camPos - endPos).Unit
            local lockedCamPos = endPos + dirFromTarget * camToPlayer
            initOrbit(lockedCamPos, endPos)
            workspace.CurrentCamera.CFrame = CFrame.new(lockedCamPos, endPos)
            camLocked = true
        end

        if camLocked then
            updateOrbit(endPos)
        end
    end)
end

function IsInSubmergedIsland()
    local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    return hrp.Position.Y < -1000
end

function InArea(POS)
    local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
    if not worldOrigin or not worldOrigin:FindFirstChild("Locations") then return {Name = ""} end
    local pos = typeof(POS) == "CFrame" and POS.Position or POS
    for _, v in next, worldOrigin.Locations:GetChildren() do
        if v:FindFirstChild("Mesh") and (pos - v.Position).Magnitude <= v.Mesh.Scale.X then
            return v
        end
    end
    return {Name = ""}
end

function CheckLegendaryItems()
    local items = {"God's Chalice","Fist of Darkness","Sweet Chalice","Hallow Essence","Flower1","Microchip"}
    for _, n in pairs(items) do
        if plr:FindFirstChild("Backpack") then
            for _, v in pairs(plr.Backpack:GetChildren()) do
                if v:IsA("Tool") and string.find(v.Name, n) then return true end
            end
        end
        if plr.Character then
            for _, v in pairs(plr.Character:GetChildren()) do
                if v:IsA("Tool") and string.find(v.Name, n) then return true end
            end
        end
    end
    return false
end

function GetSpawnPoint(x)
    local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
    local spawns = worldOrigin and worldOrigin:FindFirstChild("PlayerSpawns") and worldOrigin.PlayerSpawns:FindFirstChild("Pirates")
    if not spawns then return nil end
    for _, v in next, spawns:GetChildren() do
        if v:FindFirstChild("Part") and (v.Part.Position - x.Position).Magnitude <= 2500 then return v end
    end
end

function GetBypassCFrame(x)
    local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
    local spawns = worldOrigin and worldOrigin:FindFirstChild("PlayerSpawns") and worldOrigin.PlayerSpawns:FindFirstChild("Pirates")
    if not spawns then return nil end
    local max = math.huge
    local pos
    local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    for _, v in next, spawns:GetChildren() do
        if v:FindFirstChild("Part") then
            if (x.Position - hrp.Position).Magnitude >= 1000
            and GetSpawnPoint(v.Part) ~= GetSpawnPoint(hrp)
            and (v.Part.Position - hrp.Position).Magnitude <= 10000
            and (v.Part.Position - x.Position).Magnitude <= max then
                max = (v.Part.Position - x.Position).Magnitude
                pos = v
            end
        end
    end
    return pos
end

function CanBypassTeleport(x)
    if not isBloxFruits() then return false end
    local area = InArea(x).Name
    if area == "" then return false end
    if not _G.BypassCF or area:find("Dimension") or area:find("Submerged")
    or area == "Sealed Cavern" or area:lower():find("under")
    or CheckLegendaryItems() then return false end
    local data = plr:FindFirstChild("Data")
    if data and data:FindFirstChild("LastSpawnPoint") and data.LastSpawnPoint.Value == "SubmergedIsland" then return false end
    local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    if not hrp or (x.Position - hrp.Position).Magnitude <= 3500 then return false end
    return true
end

function BypassTP(Target)
    if not isBloxFruits() then return false end
    local char = plr.Character
    if not char or not char:FindFirstChild("Humanoid") or char.Humanoid.Health <= 0 then return false end
    if not CanBypassTeleport(Target) or not GetBypassCFrame(Target) then return false end
    local MAX_BYPASS = 6
    local attempt = 0
    while attempt < MAX_BYPASS do
        char = plr.Character
        if not char or not char:FindFirstChild("Humanoid") or char.Humanoid.Health <= 0 then break end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then break end
        local dist = (Target.Position - hrp.Position).Magnitude
        if dist <= 750 then break end
        if not CanBypassTeleport(Target) then break end
        local TargetTP = GetBypassCFrame(Target)
        if not TargetTP then break end
        if char:FindFirstChild("LastSpawnPoint") then char.LastSpawnPoint.Disabled = true end
        pcall(function()
            ReplicatedStorage.Remotes.CommF_:InvokeServer("SetLastSpawnPoint", TargetTP.Name)
            ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
        end)
        char:PivotTo(TargetTP.Part.CFrame)
        char.Humanoid:ChangeState(15)
        repeat task.wait() until char:FindFirstChild("Humanoid") and char.Humanoid.Health > 0
        moving = false
        task.wait(0.5)
        attempt = attempt + 1
    end
    return true
end

World1 = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Sea1") ~= nil
World2 = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Sea2") ~= nil
World3 = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Sea3") ~= nil

function CheckNearestTeleporter(aI)
    if not isBloxFruits() then return nil end
    local p = aI.Position
    local best, dist = nil, math.huge
    local list = {}
    if World3 then
        list = {Vector3.new(-5096.27, 314.74, -3142.80), Vector3.new(-12471.17, 375.14, -7551.68), Vector3.new(5643.49, 1014.52, -341.89), Vector3.new(-16813.439453125, 58.32271957397461, 304.87396240234375)}
    elseif World2 then
        list = {Vector3.new(2285, 15, 905), Vector3.new(923, 126, 32852), Vector3.new(-6508.55, 83.44, -132.84), Vector3.new(-286.99, 306.35, 597.79), Vector3.new(3028.59, 2281.08, -7324.82), Vector3.new(28286.36, 14896.73, 102.62)}
    elseif World1 then
        list = {Vector3.new(-4652, 873, -1754), Vector3.new(-7895, 5547, -380), Vector3.new(61164, 5, 1820), Vector3.new(3865, 5, -1926)}
    end
    for _, v in ipairs(list) do
        local d = (v - p).Magnitude
        if d < dist then dist = d; best = v end
    end
    local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    if hrp and best and dist <= (p - hrp.Position).Magnitude then
        return best
    end
end

function requestEntrance(pos)
    if not isBloxFruits() then return end
    pcall(function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", pos)
    end)
    local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = hrp.CFrame + Vector3.new(0, 50, 0) end
    task.wait(0.35)
end

function TeleportWithHeightControl(hrp, targetCF, height)
    local startPos = hrp.Position
    local targetPos = targetCF.Position
    if _G.TPY and height then
        local boostHeight = math.max(startPos.Y + height, targetPos.Y + 10)
        notween(CFrame.new(startPos.X, boostHeight, startPos.Z))
        task.wait(0.1)
        smartMove(hrp, CFrame.new(targetPos.X, boostHeight, targetPos.Z))
        local currentHeight = boostHeight
        while currentHeight > targetPos.Y + 1000 do
            currentHeight = math.max(currentHeight - 1000, targetPos.Y)
            hrp.CFrame = CFrame.new(targetPos.X, currentHeight, targetPos.Z)
            task.wait()
        end
        hrp.CFrame = targetCF
    else
        smartMove(hrp, targetCF)
    end
end

tween = function(targetCFrame)
    if getgenv().TweenPaused then return end
    if typeof(targetCFrame) ~= "CFrame" then return end

    local char = plr.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp or hum.Health <= 0 then return end

    if not _G.SailBoats then hum.Sit = false end
    hrp.Anchored = false

    local dist = (targetCFrame.Position - hrp.Position).Magnitude
    if dist <= 0 then
        notween(targetCFrame)
        return
    end

    if isBloxFruits() and not _G.SailBoat then
        if IsInSubmergedIsland() then
            local exitPos = CFrame.new(11427, -2155, 9725)
            local targetArea = InArea(targetCFrame).Name
            local targetInSub = targetArea and targetArea:find("Submerged")
            local distToTarget = (targetCFrame.Position - hrp.Position).Magnitude
            if targetInSub or distToTarget < 500 then
                smartMove(hrp, targetCFrame)
            else
                smartMove(hrp, exitPos)
                task.wait(0.5)
                pcall(function()
                    game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/SubmarineTransportation"):InvokeServer("InitiateTeleport", "Tiki Outpost")
                end)
                repeat task.wait(0.2) until not IsInSubmergedIsland()
                char = plr.Character
                if not char then return end
                hum = char:FindFirstChildOfClass("Humanoid")
                hrp = char:FindFirstChild("HumanoidRootPart")
                if not hum or not hrp or hum.Health <= 0 then return end
                if _G.BypassCF and (targetCFrame.Position - hrp.Position).Magnitude > 1000 then
                    local bypassed = BypassTP(targetCFrame)
                    if bypassed then return end
                end
            end
        else
            if _G.BypassCF and (targetCFrame.Position - hrp.Position).Magnitude > 1000 then
                local bypassed = BypassTP(targetCFrame)
                if bypassed then return end
            end
            local tp = CheckNearestTeleporter(targetCFrame)
            if tp then requestEntrance(tp) end
        end
    end

    char = plr.Character
    if not char then return end
    hum = char:FindFirstChildOfClass("Humanoid")
    hrp = char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp or hum.Health <= 0 then return end

    if dist > 250 then
        local cam = workspace.CurrentCamera
        local relCamPos = cam.CFrame.Position - hrp.Position
        cam.CFrame = CFrame.new(targetCFrame.Position + relCamPos, targetCFrame.Position)
    end

    if not _G.SailBoat and _G.TPY then
        TeleportWithHeightControl(hrp, targetCFrame, _G.PosY or 80)
    else
        smartMove(hrp, targetCFrame)
    end

    repeat RunService.Heartbeat:Wait() until not moveConn
end

plr.CharacterAdded:Connect(function()
    stopTween()
    disableNoclip()
    disableAntiFall(plr.Character)
end)

TempSkipNPC = {}
TempSkipPlayer = {}
CachedNPCs = {}
MAX_NPC_RENDER_DISTANCE = 2500

currentTween = nil
currentTarget = nil
noclipConnection = nil

SilentAimTarget = nil
SAPredictedPos = Vector3.zero
FOVCircle = nil
TracerLine = nil

pcall(function()
    FOVCircle = Drawing.new("Circle")
    FOVCircle.Visible = false
    FOVCircle.Color = Color3.fromRGB(255, 255, 255)
    FOVCircle.Thickness = 1.5
    FOVCircle.Filled = false
    FOVCircle.NumSides = 64

    TracerLine = Drawing.new("Line")
    TracerLine.Visible = false
    TracerLine.Color = Color3.fromRGB(0, 255, 255)
    TracerLine.Thickness = 1.5
    TracerLine.Transparency = 0.9
end)

if CoreGui:FindFirstChild("ArisHUB_PRO") then
    CoreGui.ArisHUB_PRO:Destroy()
end
if CoreGui:FindFirstChild("ArisFloatToggle") then
    CoreGui.ArisFloatToggle:Destroy()
end
if CoreGui:FindFirstChild("ArisSAFloatToggle") then
    CoreGui.ArisSAFloatToggle:Destroy()
end
if CoreGui:FindFirstChild("ArisHBFloatToggle") then
    CoreGui.ArisHBFloatToggle:Destroy()
end

ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ArisHUB_PRO"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 99999
ScreenGui.Parent = CoreGui

StatsFrame = Instance.new("Frame", ScreenGui)
StatsFrame.Size = UDim2.new(0, 150, 0, 26)
StatsFrame.Position = UDim2.new(0, 15, 0, 60)
StatsFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
StatsFrame.BackgroundTransparency = 0.5
StatsFrame.BorderSizePixel = 0
StatsFrame.Visible = _G.Config.Show_Stats
Instance.new("UICorner", StatsFrame).CornerRadius = UDim.new(0, 6)

StatsText = Instance.new("TextLabel", StatsFrame)
StatsText.Size = UDim2.new(1, 0, 1, 0)
StatsText.BackgroundTransparency = 1
StatsText.Text = "FPS: 0 | PING: 0ms"
StatsText.Font = Enum.Font.GothamBold
StatsText.TextSize = 13
StatsText.TextColor3 = Color3.new(1,1,1)

StatsGrad = Instance.new("UIGradient", StatsText)
StatsGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 230, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 50, 200))
})

TargetStatsFrame = Instance.new("Frame", ScreenGui)
TargetStatsFrame.Size = UDim2.new(0, 280, 0, 26)
TargetStatsFrame.Position = UDim2.new(0, 15, 0, 90)
TargetStatsFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TargetStatsFrame.BackgroundTransparency = 0.5
TargetStatsFrame.BorderSizePixel = 0
TargetStatsFrame.Visible = false
Instance.new("UICorner", TargetStatsFrame).CornerRadius = UDim.new(0, 6)

TargetStatsText = Instance.new("TextLabel", TargetStatsFrame)
TargetStatsText.Size = UDim2.new(1, 0, 1, 0)
TargetStatsText.BackgroundTransparency = 1
TargetStatsText.Text = "Target: Looking..."
TargetStatsText.Font = Enum.Font.GothamBold
TargetStatsText.TextSize = 13
TargetStatsText.TextColor3 = Color3.new(1,1,1)

TargetStatsGrad = Instance.new("UIGradient", TargetStatsText)
TargetStatsGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 230, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 50, 200))
})

FPS_Frames = 0
RunService.RenderStepped:Connect(function()
    FPS_Frames = FPS_Frames + 1

    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            if _G.WalkSpeedEnabled and hum.WalkSpeed ~= _G.WalkSpeed then
                hum.WalkSpeed = _G.WalkSpeed
            end
            if _G.JumpPowerEnabled then
                if not hum.UseJumpPower then hum.UseJumpPower = true end
                if hum.JumpPower ~= _G.JumpPower then hum.JumpPower = _G.JumpPower end
                _G._LastJumpPowerApplied = true
            elseif _G._LastJumpPowerApplied then
                hum.JumpPower = 50
                _G._LastJumpPowerApplied = false
            end
        end
    end

    if (_G.Config.TP_Player or _G.Config.TP_NPC) then
        if currentTarget and currentTarget.Parent then
            TargetStatsFrame.Visible = true
            local char = currentTarget.Parent
            local hum = char:FindFirstChild("Humanoid")
            local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hum and myRoot then
                local dist = math.floor((currentTarget.Position - myRoot.Position).Magnitude)
                local hp = math.floor(hum.Health)
                local maxHp = math.floor(hum.MaxHealth)
                local name = char.Name
                local p = Players:GetPlayerFromCharacter(char)
                if p then name = p.Name end

                local icon = p and "👤" or "👹"
                TargetStatsText.Text = string.format("%s %s | HP: %d/%d | Dist: %dm", icon, name, hp, maxHp, dist)
            end
        else
            TargetStatsFrame.Visible = true
            TargetStatsText.Text = "Target: Looking for nearest..."
        end
    else
        TargetStatsFrame.Visible = false
    end
end)

task.spawn(function()
    while task.wait(1) do
        local ping = 0
        pcall(function() ping = math.floor(LocalPlayer:GetNetworkPing() * 1000) end)
        if ping == 0 then
            pcall(function() ping = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()) end)
        end
        if StatsFrame.Visible then StatsText.Text = string.format("FPS: %d  |  PING: %dms", FPS_Frames, ping) end
        FPS_Frames = 0
    end
end)

UIGradientList = {}
TextGradientList = {}
BtnGradientList = {}
ToggleButtons = {}
AdjustLabels = {}

function GetRGB() return Color3.fromHSV(tick() % 5 / 5, 1, 1) end

Palettes = {
    On = { Color3.fromRGB(0, 240, 255), Color3.fromRGB(130, 100, 255), Color3.fromRGB(255, 150, 255), Color3.fromRGB(0, 240, 255) },
    Off = { Color3.fromRGB(12, 12, 12), Color3.fromRGB(180, 20, 20), Color3.fromRGB(12, 12, 12) },
    Text = { Color3.fromRGB(0, 150, 255), Color3.fromRGB(255, 0, 150), Color3.fromRGB(0, 150, 255) },
    Border = { Color3.fromRGB(255, 0, 0), Color3.fromRGB(15, 15, 15), Color3.fromRGB(255, 0, 0) }
}

function GetMovingColorSequence(palette, shift)
    local keypoints = {}
    for step = 0, 5 do
        local i = step / 5
        local t = (i - shift) % 1
        if t < 0 then t = t + 1 end
        local segments = #palette - 1
        local scaled = t * segments
        local index = math.floor(scaled) + 1
        local fraction = scaled - (index - 1)
        local color
        if index >= #palette then color = palette[#palette] else color = palette[index]:Lerp(palette[index + 1], fraction) end
        table.insert(keypoints, ColorSequenceKeypoint.new(i, color))
    end
    return ColorSequence.new(keypoints)
end

function CreateBorder(parent)
    local stroke = Instance.new("UIStroke", parent) stroke.Thickness = 1.8 stroke.Color = Color3.new(1, 1, 1)
    local grad = Instance.new("UIGradient", stroke) grad.Rotation = 90 table.insert(UIGradientList, grad)
end

function CreateTextGradient(parent)
    parent.TextColor3 = Color3.new(1, 1, 1) parent.TextStrokeTransparency = 1
    local txtStroke = Instance.new("UIStroke", parent) txtStroke.Thickness = 0.5 txtStroke.Color = Color3.new(0, 0, 0)
    local grad = Instance.new("UIGradient", parent) grad.Rotation = 90 table.insert(TextGradientList, grad)
end

function ApplyToggleGradient(parent, isOn)
    local grad = parent:FindFirstChild("ToggleGrad")
    if not grad then
        grad = Instance.new("UIGradient", parent) grad.Name = "ToggleGrad" grad.Rotation = 90 table.insert(BtnGradientList, grad)
    end
    parent:SetAttribute("IsOn", isOn)
    local txt = parent:FindFirstChildOfClass("TextLabel")
    if txt then
        local txtGrad = txt:FindFirstChildOfClass("UIGradient")
        if isOn then
            if txtGrad then
                txtGrad.Enabled = true
                txtGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)) })
                txtGrad:SetAttribute("CustomOnColor", true)
            end
            txt.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            if txtGrad then txtGrad.Enabled = true txtGrad:SetAttribute("CustomOnColor", false) end
            txt.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
    end
end

function CreateButtonText(parent, text, font, size)
    local txt = Instance.new("TextLabel", parent) txt.Size = UDim2.new(1, 0, 1, 0) txt.BackgroundTransparency = 1 txt.Text = text txt.Font = font txt.TextSize = size CreateTextGradient(txt) return txt
end

function ApplyButtonAnimation(btn)
    local ts = game:GetService("TweenService")
    local scale = Instance.new("UIScale", btn) scale.Scale = 1
    btn.MouseEnter:Connect(function() ts:Create(scale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1.05}):Play() end)
    btn.MouseLeave:Connect(function() ts:Create(scale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1.0}):Play() end)
    btn.MouseButton1Down:Connect(function() ts:Create(scale, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.9}):Play() end)
    btn.MouseButton1Up:Connect(function() ts:Create(scale, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.05}):Play() end)
end

CachedSafeZones = {}
CachedTempSafeZones = {}
LastSafeZoneCacheAt = 0

function RefreshSafeZoneCache()    local now = os.clock()
    if now - LastSafeZoneCacheAt < 0.25 then return end
    LastSafeZoneCacheAt = now

    table.clear(CachedSafeZones)
    local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
    local safeZones = worldOrigin and worldOrigin:FindFirstChild("SafeZones")
    if safeZones then
        for _, zone in ipairs(safeZones:GetChildren()) do
            if zone:IsA("BasePart") then
                table.insert(CachedSafeZones, { Pos = zone.Position, Radius = math.max(zone.Size.X, zone.Size.Z) / 2 + 10 })
            end
        end
    end

    table.clear(CachedTempSafeZones)
    local charsFolder = workspace:FindFirstChild("Characters")
    if charsFolder then
        for _, c in ipairs(charsFolder:GetChildren()) do
            local tsz = c:FindFirstChild("TempSafeZone")
            if tsz then
                local tzPos = tsz:GetAttribute("Position")
                local tzSize = tonumber(tsz:GetAttribute("Size")) or 0
                if typeof(tzPos) == "Vector3" and tzSize > 0 then
                    table.insert(CachedTempSafeZones, { X = tzPos.X, Z = tzPos.Z, Radius = tzSize / 2 + 5 })
                end
            end
        end
    end
end

function IsInSafeZone(target)
    if not target or not target.Character then return false end
    local char = target.Character
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    local pos = hrp.Position

    if char:FindFirstChildOfClass("ForceField") then return true end
    if char:FindFirstChild("TempSafeZone") then return true end

    RefreshSafeZoneCache()
    for _, z in ipairs(CachedSafeZones) do
        if (z.Pos - pos).Magnitude <= z.Radius then
            return true
        end
    end
    for _, tz in ipairs(CachedTempSafeZones) do
        local dx = pos.X - tz.X
        local dz = pos.Z - tz.Z
        if (dx * dx + dz * dz) <= (tz.Radius * tz.Radius) then
            return true
        end
    end
    return false
end

function GetTrueStatus(target)
    if not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then return false end
    if _G.Config.SafeZoneCheck and IsInSafeZone(target) then return false end
    if target:GetAttribute("PvpDisabled") == true then return false end
    return true
end

function IsBehindWall(targetHrp)
    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myRoot then return false end
    local params = RaycastParams.new()
    params.FilterDescendantsInstances = {LocalPlayer.Character, targetHrp.Parent}
    params.FilterType = Enum.RaycastFilterType.Exclude
    local ray = workspace:Raycast(myRoot.Position, targetHrp.Position - myRoot.Position, params)
    return ray ~= nil
end

function GetClosestTargetForAim()
    local Closest = nil
    local ShortestDistance = math.huge
    local LowHPClosest = nil
    local LowHPShortestDist = math.huge
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local myRoot = LocalPlayer.Character and (LocalPlayer.Character:FindFirstChild("HumanoidRootPart") or LocalPlayer.Character:FindFirstChild("Head"))

    local function CheckTarget(targetRoot, targetHum)
        if not targetRoot then return end
        if _G.Config.SilentAim_WallCheck and IsBehindWall(targetRoot) then return end

        local isLowHP = false
        if _G.Config.LowHP_KS and targetHum and targetHum.MaxHealth > 0 then
            local dist3D = myRoot and (myRoot.Position - targetRoot.Position).Magnitude or 0
            if dist3D <= 2000 and (targetHum.Health / targetHum.MaxHealth) <= 0.3 then
                isLowHP = true
            end
        end

        if _G.Config.SilentAim_Nearest and myRoot then
            local dist3D = (myRoot.Position - targetRoot.Position).Magnitude
            if dist3D < ShortestDistance then
                ShortestDistance = dist3D
                Closest = targetRoot
            end
            if isLowHP and dist3D < LowHPShortestDist then
                LowHPShortestDist = dist3D
                LowHPClosest = targetRoot
            end
        else
            local screenPos, onScreen = Camera:WorldToViewportPoint(targetRoot.Position)
            if onScreen then
                local distToFov = (screenCenter - Vector2.new(screenPos.X, screenPos.Y)).Magnitude
                if distToFov <= _G.Config.FOV_Radius then
                    if distToFov < ShortestDistance then
                        ShortestDistance = distToFov
                        Closest = targetRoot
                    end
                    if isLowHP and distToFov < LowHPShortestDist then
                        LowHPShortestDist = distToFov
                        LowHPClosest = targetRoot
                    end
                end
            end
        end
    end

    for _, Player in next, Players:GetPlayers() do
        if Player == LocalPlayer then continue end
        local Character = Player.Character
        if not Character then continue end

        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild("Head")

        if not Humanoid or Humanoid.Health <= 0 or not RootPart then continue end
        if _G.Config.TeamCheck and Player.Team ~= nil and Player.Team == LocalPlayer.Team then continue end
        if _G.Config.SafeZoneCheck and IsInSafeZone(Player) then continue end
        if _G.Config.PVPCheck and not GetTrueStatus(Player) then continue end

        CheckTarget(RootPart, Humanoid)
    end

    if _G.Config.SilentAim_NPC then
        for npc, _ in pairs(CachedNPCs) do
            if npc and npc.Parent then
                local Humanoid = npc:FindFirstChild("Humanoid")
                local RootPart = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head")
                if Humanoid and Humanoid.Health > 0 and RootPart then
                    CheckTarget(RootPart, Humanoid)
                end
            end
        end
        local sbFolder = Workspace:FindFirstChild("SeaBeasts")
        if sbFolder then
            for _, sb in ipairs(sbFolder:GetChildren()) do
                local sbHum = sb:FindFirstChild("Humanoid") or sb:FindFirstChild("Health")
                local sbAlive = sbHum and ((sbHum:IsA("Humanoid") and sbHum.Health > 0) or (sbHum:IsA("ValueBase") and sbHum.Value > 0))
                local sbRoot = sb:FindFirstChild("HumanoidRootPart") or sb.PrimaryPart or sb:FindFirstChildWhichIsA("BasePart")
                if sbAlive and sbRoot then
                    CheckTarget(sbRoot, sbHum:IsA("Humanoid") and sbHum or nil)
                end
            end
        end
    end

    if _G.Config.LowHP_KS and LowHPClosest then
        return LowHPClosest
    end
    return Closest
end

function IsHoldingFruit()    local char = LocalPlayer.Character
    local tool = char and char:FindFirstChildOfClass("Tool")
    if tool and (tool.ToolTip == "Blox Fruit" or string.find(tool.Name:lower(), "fruit")) then
        return true
    end
    return false
end

if not getgenv().Hook_Initialized_Aris then
    getgenv().Hook_Initialized_Aris = true
    pcall(function()
        local function GetGunMultiTargets(maxRange, primaryTarget)
            local hits = {}
            local seen = {}
            local myRoot = LocalPlayer.Character and (LocalPlayer.Character:FindFirstChild("HumanoidRootPart") or LocalPlayer.Character:FindFirstChild("Head"))
            local range = maxRange or 1000

            if primaryTarget and primaryTarget.Parent then
                table.insert(hits, primaryTarget)
                seen[primaryTarget] = true
            end

            for _, Player in next, Players:GetPlayers() do
                if Player == LocalPlayer then continue end
                local Character = Player.Character
                if not Character then continue end
                local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                local RootPart = Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild("Head")
                if not Humanoid or Humanoid.Health <= 0 or not RootPart or seen[RootPart] then continue end
                if _G.Config.TeamCheck and Player.Team ~= nil and Player.Team == LocalPlayer.Team then continue end
                if _G.Config.SafeZoneCheck and IsInSafeZone(Player) then continue end
                if _G.Config.PVPCheck and not GetTrueStatus(Player) then continue end
                if _G.Config.SilentAim_WallCheck and IsBehindWall(RootPart) then continue end
                if myRoot and (myRoot.Position - RootPart.Position).Magnitude > range then continue end

                table.insert(hits, RootPart)
                seen[RootPart] = true
                if #hits >= 15 then return hits end
            end

            if _G.Config.SilentAim_NPC then
                for npc, _ in pairs(CachedNPCs) do
                    if npc and npc.Parent then
                        local Humanoid = npc:FindFirstChild("Humanoid")
                        local RootPart = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head")
                        if Humanoid and Humanoid.Health > 0 and RootPart and not seen[RootPart] then
                            if not (_G.Config.SilentAim_WallCheck and IsBehindWall(RootPart)) then
                                if not myRoot or (myRoot.Position - RootPart.Position).Magnitude <= range then
                                    table.insert(hits, RootPart)
                                    seen[RootPart] = true
                                    if #hits >= 15 then return hits end
                                end
                            end
                        end
                    end
                end
            end

            local sbFolder = Workspace:FindFirstChild("SeaBeasts")
            if sbFolder then
                for _, sb in ipairs(sbFolder:GetChildren()) do
                    local sbHum = sb:FindFirstChild("Humanoid") or sb:FindFirstChild("Health")
                    local sbAlive = sbHum and ((sbHum:IsA("Humanoid") and sbHum.Health > 0) or (sbHum:IsA("ValueBase") and sbHum.Value > 0))
                    local sbRoot = sb:FindFirstChild("HumanoidRootPart") or sb.PrimaryPart or sb:FindFirstChildWhichIsA("BasePart")
                    if sbAlive and sbRoot and not seen[sbRoot] then
                        if not myRoot or (myRoot.Position - sbRoot.Position).Magnitude <= range then
                            table.insert(hits, sbRoot)
                            seen[sbRoot] = true
                            if #hits >= 15 then return hits end
                        end
                    end
                end
            end

            return hits
        end

        local OldNamecall
        OldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local args = {...}
            local method = getnamecallmethod()
            local saActive = (_G.Config.SilentAim and SilentAimTarget and SAPredictedPos)
            
            if (saActive or _G.Config.GunMultiTarget) and not checkcaller() then
                local callingScript = getcallingscript() and tostring(getcallingscript()):lower() or ""
                if string.find(callingScript, "camera") or string.find(callingScript, "doublejump") or 
                   string.find(callingScript, "skyjump") or string.find(callingScript, "airjump") or 
                   string.find(callingScript, "dodge") or string.find(callingScript, "dash") or 
                   string.find(callingScript, "geppo") or string.find(callingScript, "combatframework") then
                    return OldNamecall(self, ...)
                end

                if method == "FireServer" then
                    local rName = tostring(self)
                    if rName == "RE/ShootGunEvent" then
                        if _G.Config.GunMultiTarget then
                            local multiHits = GetGunMultiTargets(1000, saActive and SilentAimTarget or nil)
                            if #multiHits > 0 then
                                if typeof(args[1]) == "Vector3" then
                                    args[1] = saActive and SAPredictedPos or multiHits[1].Position
                                end
                                if type(args[2]) == "table" then
                                    args[2] = multiHits
                                end
                                return OldNamecall(self, unpack(args))
                            end
                        end
                        if saActive then
                            if typeof(args[1]) == "Vector3" then args[1] = SAPredictedPos end
                            if type(args[2]) == "table" then args[2] = {SilentAimTarget} end
                            return OldNamecall(self, unpack(args))
                        end
                    elseif rName == "LeftClickRemote" and saActive then
                        if not _G.Config.SilentAim_M1 or IsHoldingFruit() then 
                            return OldNamecall(self, ...) 
                        end
                        local char = LocalPlayer.Character
                        local hrp = char and char:FindFirstChild("HumanoidRootPart")
                        if hrp and typeof(args[1]) == "Vector3" then
                            args[1] = (SAPredictedPos - hrp.Position).Unit
                        end
                        return OldNamecall(self, unpack(args))
                    end
                end
                
                if saActive and (method == "Raycast" or string.find(method, "Ray")) and self == Workspace then
                    local origin = (method == "Raycast") and args[1] or (args[1] and typeof(args[1]) == "Ray" and args[1].Origin)
                    if origin and typeof(origin) == "Vector3" then
                        if method == "Raycast" then
                            args[2] = (SAPredictedPos - origin).Unit * 1000
                            return OldNamecall(self, unpack(args))
                        else
                            args[1] = Ray.new(origin, (SAPredictedPos - origin).Unit * 1000)
                            return OldNamecall(self, unpack(args))
                        end
                    end
                end
            end
            return OldNamecall(self, ...)
        end))
        
        local OldIndex
        OldIndex = hookmetamethod(game, "__index", newcclosure(function(self, idx)
            if _G.Config.SilentAim and SilentAimTarget and SAPredictedPos and not checkcaller() and self == Mouse then
                local callingScript = getcallingscript() and tostring(getcallingscript()):lower() or ""
                if string.find(callingScript, "combatframework") or string.find(callingScript, "camera") or 
                   string.find(callingScript, "playermodule") or string.find(callingScript, "popper") then
                    return OldIndex(self, idx)
                end

                if idx == "Hit" or idx == "hit" then
                    return CFrame.new(SAPredictedPos)
                elseif idx == "Target" or idx == "target" then
                    return SilentAimTarget
                end
            end
            return OldIndex(self, idx)
        end))
    end)
end

desyncState = false
replicatesignal = getgenv().replicatesignal or function(...) return ... end
function ToggleDesync(state) pcall(function() if raknet and type(raknet.desync) == "function" then raknet.desync(state) end end) end

NumericFlags = {
    {"GameNetPVHeaderRotationalVelocityZeroCutoffExponent","-5000"},
    {"TimestepArbiterVelocityCriteriaThresholdTwoDt","2147483646"},
    {"S2PhysicsSenderRate","15000"},
    {"MaxDataPacketPerSend","2147483647"},
    {"PhysicsSenderMaxBandwidthBps","20000"},
    {"CheckPVCachedVelThresholdPercent","10"},
    {"MaxMissedWorldStepsRemembered","-2147483648"},
    {"CheckPVDifferencesForInterpolationMinVelThresholdStudsPerSecHundredth","1"},
    {"StreamJobNOUVolumeLengthCap","2147483647"},
    {"DebugSendDistInSteps","-2147483648"},
    {"GameNetDontSendRedundantNumTimes","1"},
    {"CheckPVLinearVelocityIntegrateVsDeltaPositionThresholdPercent","1"},
    {"CheckPVCachedRotVelThresholdPercent","10"},
    {"ReplicationFocusNouExtentsSizeCutoffForPauseStuds","2147483647"},
    {"CheckPVDifferencesForInterpolationMinRotVelThresholdRadsPerSecHundredth","1"},
    {"GameNetDontSendRedundantDeltaPositionMillionth","1"},
    {"InterpolationFrameVelocityThresholdMillionth","5"},
    {"StreamJobNOUVolumeCap","2147483647"},
    {"InterpolationFrameRotVelocityThresholdMillionth","5"},
    {"WorldStepMax","30"},
    {"TimestepArbiterHumanoidLinearVelThreshold","1"},
    {"InterpolationFramePositionThresholdMillionth","5"},
    {"TimestepArbiterHumanoidTurningVelThreshold","1"},
    {"GameNetPVHeaderLinearVelocityZeroCutoffExponent","-5000"},
    {"SimOwnedNOUCountThresholdMillionth","2147483647"},
    {"TimestepArbiterOmegaThou","1073741823"},
    {"MaxAcceptableUpdateDelay","1"}
}

function SetNormal(state) _G.DesyncNormal = state if not state then ToggleDesync(false) end end
function SetFast(state) _G.DesyncFast = state if not state then ToggleDesync(false) end end
function SetFixV2_Logic(state)
    _G.DesyncFix = state
    ToggleDesync(state)
    if state then
        for _, flagData in ipairs(NumericFlags) do pcall(function() setfflag(flagData[1], flagData[2]) end) end
    else
        for _, flagData in ipairs(NumericFlags) do pcall(function() setfflag(flagData[1], "") end) end
    end
end

AnimationLib = {}
function AnimationLib.CreateParticleEffect(position, color, duration)
    local part = Instance.new("Part") part.Size = Vector3.new(2, 2, 2) part.Anchored = true part.CanCollide = false part.Material = Enum.Material.Neon part.Color = color part.CFrame = CFrame.new(position) part.Transparency = 0.3 part.Parent = workspace
    local light = Instance.new("PointLight") light.Color = color light.Range = 15 light.Brightness = 2 light.Parent = part
    local tween = game:GetService("TweenService"):Create(part, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = Vector3.new(0.5, 0.5, 0.5), Transparency = 1, CFrame = CFrame.new(position) * CFrame.new(math.random(-5, 5), math.random(5, 10), math.random(-5, 5)) })
    tween:Play() tween.Completed:Connect(function() part:Destroy() end) return part
end

function AnimationLib.CreateBeam(startPos, endPos, color, duration)
    local attachment1 = Instance.new("Attachment") attachment1.Position = Vector3.new(0, 0, 0)
    local attachment2 = Instance.new("Attachment") attachment2.Position = endPos - startPos
    local beam = Instance.new("Beam") beam.Attachment0 = attachment1 beam.Attachment1 = attachment2 beam.Color = ColorSequence.new(color) beam.Width0 = 0.5 beam.Width1 = 0.5 beam.FaceCamera = true
    local part = Instance.new("Part") part.Size = Vector3.new(1, 1, 1) part.Anchored = true part.CanCollide = false part.Transparency = 1 part.CFrame = CFrame.new(startPos) part.Parent = workspace
    attachment1.Parent = part attachment2.Parent = part beam.Parent = part
    task.delay(duration, function() beam:Destroy() attachment1:Destroy() attachment2:Destroy() part:Destroy() end) return beam
end

function AnimationLib.DesyncTeleportEffect(position)
    for i = 1, 8 do task.spawn(function() AnimationLib.CreateParticleEffect(position + Vector3.new(math.random(-3, 3), 0, math.random(-3, 3)), Color3.fromRGB(0, 150, 255), 0.8) end) task.wait(0.05) end
    local wave = Instance.new("Part") wave.Size = Vector3.new(1, 1, 1) wave.Anchored = true wave.CanCollide = false wave.Transparency = 0.7 wave.Color = Color3.fromRGB(0, 100, 255) wave.Material = Enum.Material.Neon wave.CFrame = CFrame.new(position) wave.Parent = workspace
    local tween = game:GetService("TweenService"):Create(wave, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = Vector3.new(20, 0.1, 20), Transparency = 1})
    tween:Play() tween.Completed:Connect(function() wave:Destroy() end)
end

desyncPart, lastSafeCF, lastTeleportCheck = nil, nil, nil

function CreateDesyncMarker(pos)
    if desyncPart then desyncPart:Destroy() desyncPart = nil end
    desyncPart = Instance.new("Part") desyncPart.Name = "DesyncMarker" desyncPart.Anchored = true desyncPart.CanCollide = false desyncPart.Size = Vector3.new(4, 4, 4) desyncPart.Transparency = 0.5 desyncPart.Color = Color3.fromRGB(0, 150, 255) desyncPart.Material = Enum.Material.Neon desyncPart.CFrame = pos desyncPart.Parent = workspace
    lastSafeCF = pos
    local bbGui = Instance.new("BillboardGui") bbGui.Size = UDim2.new(10, 0, 4, 0) bbGui.AlwaysOnTop = true bbGui.Adornee = desyncPart bbGui.Parent = desyncPart
    local frame = Instance.new("Frame") frame.Size = UDim2.new(1, 0, 1, 0) frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0) frame.BackgroundTransparency = 0.7 frame.Parent = bbGui Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)
    local txt = Instance.new("TextLabel") txt.Size = UDim2.new(1, 0, 1, 0) txt.BackgroundTransparency = 1 txt.Text = "ARIS DESYNC POINT" txt.TextColor3 = Color3.fromRGB(255, 255, 255) txt.TextScaled = true txt.Font = Enum.Font.GothamBold txt.TextStrokeTransparency = 0.8 txt.Parent = frame
    task.spawn(function()
        while desyncPart and desyncPart.Parent do
            local t1 = game:GetService("TweenService"):Create(desyncPart, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Size = Vector3.new(4.5, 4.5, 4.5)}) t1:Play() t1.Completed:Wait()
            if desyncPart then local t2 = game:GetService("TweenService"):Create(desyncPart, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Size = Vector3.new(4, 4, 4)}) t2:Play() t2.Completed:Wait() end
        end
    end)
    AnimationLib.DesyncTeleportEffect(pos.Position) return desyncPart
end

function UpdateDesyncMarker(pos)
    if not desyncPart then CreateDesyncMarker(pos) return end
    if lastTeleportCheck then
        local delta = (pos.Position - lastTeleportCheck.Position).Magnitude
        local isTeleport = delta > 1.5
        if isTeleport then
            AnimationLib.DesyncTeleportEffect(desyncPart.Position)
            AnimationLib.CreateBeam(desyncPart.Position, pos.Position, Color3.fromRGB(0, 150, 255), 0.3)
            desyncPart.CFrame = pos
            lastSafeCF = pos
        end
    end
    lastTeleportCheck = pos
end

function ForceUpdateMarker(pos)
    if not desyncPart then CreateDesyncMarker(pos) return end
    AnimationLib.DesyncTeleportEffect(desyncPart.Position) desyncPart.CFrame = pos lastSafeCF = pos lastTeleportCheck = pos
end

function HideDesyncMarker()
    if desyncPart then AnimationLib.DesyncTeleportEffect(desyncPart.Position) desyncPart:Destroy() desyncPart = nil lastSafeCF = nil lastTeleportCheck = nil end
end

LocalPlayer.CharacterAdded:Connect(function(char)
    local hrp = char:WaitForChild("HumanoidRootPart", 10) if not hrp then return end
    task.wait(0.1)
    if desyncState then
        if desyncPart then AnimationLib.CreateBeam(desyncPart.Position, hrp.Position, Color3.fromRGB(0, 150, 255), 0.5) end
        ForceUpdateMarker(hrp.CFrame)
    end
end)

function FastRespawnUserLogic(plr, isHide)
    ToggleDesync(true)
    local char = plr.Character if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") if not hrp then return end
    local ogpos = hrp.CFrame local ogpos2 = workspace.CurrentCamera.CFrame
    local hum = char:FindFirstChildWhichIsA("Humanoid") if hum then hum.Health = 0 end
    task.spawn(function()
        local newChar = plr.CharacterAdded:Wait()
        local newHrp = newChar:WaitForChild("HumanoidRootPart", 10) if not newHrp then return end
        if isHide then
            local vheight = math.random(5000, 9888)
            newHrp.CFrame = ogpos + Vector3.new(0, vheight, 0)
            workspace.CurrentCamera.CFrame = ogpos2
            task.wait(0.5)
            newHrp.CFrame = ogpos
        else
            newHrp.CFrame = ogpos
            workspace.CurrentCamera.CFrame = ogpos2
        end
    end)
end

function CustomRespawnFix(plr)
    local char = plr.Character if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") if not hrp then return end
    AnimationLib.DesyncTeleportEffect(hrp.Position)
    local ogpos = hrp.CFrame local ogpos2 = workspace.CurrentCamera.CFrame
    local replicatesig = getgenv().replicatesignal or function() end
    pcall(function() replicatesig(plr.ConnectDiedSignalBackend) end)
    task.wait(Players.RespawnTime - 0.1)
    pcall(function() replicatesig(plr.Kill) end)
    return plr.CharacterAdded:Wait(), ogpos, ogpos2
end

function DoHideNormal()
    local char = LocalPlayer.Character if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") if not hrp then return end
    local originalCF = hrp.CFrame local originalCam = workspace.CurrentCamera.CFrame

    ToggleDesync(true)
    AnimationLib.DesyncTeleportEffect(hrp.Position)
    UpdateDesyncMarker(originalCF)

    local vheight = math.random(5000, 9888)
    hrp.CFrame = originalCF + Vector3.new(0, vheight, 0)
    workspace.CurrentCamera.CFrame = originalCam
    task.wait(0.5)

    _G.DesyncNormal = true
    hrp.CFrame = originalCF
    workspace.CurrentCamera.CFrame = originalCam
    AnimationLib.CreateBeam(hrp.Position, originalCF.Position, Color3.fromRGB(0, 255, 150), 0.3)
    AnimationLib.DesyncTeleportEffect(originalCF.Position)
end

function ActivateDesyncNormal()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart") if not hrp then return end
    if _G.Config.Desync_HideAuto then DoHideNormal() else
        ToggleDesync(true)
        _G.DesyncNormal = true
        UpdateDesyncMarker(hrp.CFrame)
        AnimationLib.DesyncTeleportEffect(hrp.Position)
    end
end

function DoFastDesync()
    local char = LocalPlayer.Character if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") if not hrp then return end
    local savedCFrame = hrp.CFrame UpdateDesyncMarker(savedCFrame)
    FastRespawnUserLogic(LocalPlayer, _G.Config.Desync_HideAuto)
    SetFast(true)
    local newChar = LocalPlayer.Character if newChar then local newHrp = newChar:WaitForChild("HumanoidRootPart", 5) if newHrp then UpdateDesyncMarker(savedCFrame) end end
end

function DoFixDesync(isHide)
    local char = LocalPlayer.Character if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") if not hrp then return end
    SetFixV2_Logic(true)
    UpdateDesyncMarker(hrp.CFrame)
    local newChar, originalCF, originalCam = CustomRespawnFix(LocalPlayer)
    local newHrp = newChar:WaitForChild("HumanoidRootPart")
    if isHide then local randomY = math.random(8000, 9000) newHrp.CFrame = CFrame.new(newHrp.Position.X, randomY, newHrp.Position.Z) workspace.CurrentCamera.CFrame = newHrp.CFrame task.wait(0.15) end
    SetFixV2_Logic(true)
    UpdateDesyncMarker(newHrp.CFrame)
end

UI = {}
getgenv().ArisUI = UI
UI.adminUserId = 4216777620
function CheckAdmin()
    for _, p in ipairs(Players:GetPlayers()) do if p.UserId == UI.adminUserId then return true end end
    return false
end

function MakeDraggable(f)
    local d=false;local i,s
    f.InputBegan:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then d=true; i=inp.Position; s=f.Position end end)
    f.InputChanged:Connect(function(inp) if (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) and d then local delta=inp.Position-i; f.Position=UDim2.new(s.X.Scale,s.X.Offset+delta.X,s.Y.Scale,s.Y.Offset+delta.Y) end end)
    UserInputService.InputEnded:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then d=false end end)
end

UI.ToggleBtn = Instance.new("ImageButton",ScreenGui)
UI.ToggleBtn.Size = UDim2.new(0,50,0,50)
UI.ToggleBtn.Position = UDim2.new(0,10,0.5,-25)
UI.ToggleBtn.Image = "rbxassetid://125329301331069"
UI.ToggleBtn.BackgroundColor3 = Color3.fromRGB(30,30,30)
UI.ToggleBtn.ClipsDescendants = true
UI.ToggleBtn.Visible = true
Instance.new("UICorner",UI.ToggleBtn).CornerRadius = UDim.new(0,20)
CreateBorder(UI.ToggleBtn) MakeDraggable(UI.ToggleBtn) ApplyButtonAnimation(UI.ToggleBtn)

UI.MainFrame = Instance.new("Frame",ScreenGui)
UI.MainFrame.Size = UDim2.new(0,400,0,310)
UI.MainFrame.Position = UDim2.new(0,70,0.2,0)
UI.MainFrame.BackgroundColor3 = Color3.fromRGB(18,18,18)
UI.MainFrame.Visible = false
Instance.new("UICorner",UI.MainFrame).CornerRadius = UDim.new(0,20)
CreateBorder(UI.MainFrame)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightControl then _G.Config.MenuOpen = not _G.Config.MenuOpen; UI.MainFrame.Visible = _G.Config.MenuOpen end
end)

UI.ResetBtn = Instance.new("TextButton",UI.MainFrame)
UI.ResetBtn.Size = UDim2.new(0,36,0,32)
UI.ResetBtn.Position = UDim2.new(0,12,0,7)
UI.ResetBtn.Text = ""
UI.ResetBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner",UI.ResetBtn).CornerRadius = UDim.new(0,16)
ApplyToggleGradient(UI.ResetBtn, false) CreateBorder(UI.ResetBtn) CreateButtonText(UI.ResetBtn, "RST", Enum.Font.GothamBold, 13) ApplyButtonAnimation(UI.ResetBtn)

UI.ResetBtn.MouseButton1Click:Connect(function()
    task.spawn(function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then while char.Humanoid.Health > 0 and char.Parent do char.Humanoid.Health = 0; task.wait(0.1) end end
    end)
end)

UI.SafeBtn = Instance.new("TextButton",UI.MainFrame)
UI.SafeBtn.Size = UDim2.new(0,45,0,32)
UI.SafeBtn.Position = UDim2.new(1,-55,0,7)
UI.SafeBtn.Text = ""
UI.SafeBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner",UI.SafeBtn).CornerRadius = UDim.new(0,16)
ApplyToggleGradient(UI.SafeBtn, _G.Config.SafeMode) CreateBorder(UI.SafeBtn) CreateButtonText(UI.SafeBtn, "SAFE", Enum.Font.GothamBold, 11) ApplyButtonAnimation(UI.SafeBtn)

UI.SafeBtn.MouseButton1Click:Connect(function()
    _G.Config.SafeMode = not _G.Config.SafeMode
    ApplyToggleGradient(UI.SafeBtn, _G.Config.SafeMode)
    AddNotify({Title="SAFE MODE",Description=_G.Config.SafeMode and "ON: Fly up infinitely when HP < 35%!" or "TURNED OFF!",Duration=3})
end)

UI.DropBtn = Instance.new("TextButton",UI.MainFrame)
UI.DropBtn.Size = UDim2.new(0,45,0,32)
UI.DropBtn.Position = UDim2.new(1,-105,0,7)
UI.DropBtn.Text = ""
UI.DropBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner",UI.DropBtn).CornerRadius = UDim.new(0,16)
ApplyToggleGradient(UI.DropBtn, _G.Config.AutoDrop) CreateBorder(UI.DropBtn) CreateButtonText(UI.DropBtn, "DROP", Enum.Font.GothamBold, 11) ApplyButtonAnimation(UI.DropBtn)

UI.DropBtn.MouseButton1Click:Connect(function()
    _G.Config.AutoDrop = not _G.Config.AutoDrop
    ApplyToggleGradient(UI.DropBtn, _G.Config.AutoDrop)
    AddNotify({Title="DROP MODE",Description=_G.Config.AutoDrop and "ON: Force drop when stuck in sky (SAFE OFF)!" or "TURNED OFF!",Duration=3})
end)

UI.Title = Instance.new("TextLabel",UI.MainFrame)
UI.Title.Size = UDim2.new(1,-215,0,45)
UI.Title.Position = UDim2.new(0,60,0,0)
UI.Title.Text = "ARIS HUB V1.0"
UI.Title.Font = Enum.Font.GothamBlack
UI.Title.TextSize = 20
UI.Title.BackgroundTransparency = 1
UI.Title.TextXAlignment = Enum.TextXAlignment.Center
CreateTextGradient(UI.Title) MakeDraggable(UI.MainFrame)

UI.ToggleBtn.MouseButton1Click:Connect(function() _G.Config.MenuOpen=not _G.Config.MenuOpen; UI.MainFrame.Visible=_G.Config.MenuOpen end)

UI.TabFrame = Instance.new("ScrollingFrame",UI.MainFrame)
UI.TabFrame.Size = UDim2.new(1,-10,0,35)
UI.TabFrame.Position = UDim2.new(0,5,0,45)
UI.TabFrame.BackgroundTransparency = 1
UI.TabFrame.ScrollBarThickness = 3
UI.TabFrame.ScrollingDirection = Enum.ScrollingDirection.X
UI.TabFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
UI.TabFrame.BorderSizePixel = 0

UI.Tabs = {"ESP","Hitbox","Misc","NPC","Desync", "TP NPC", "TP Player", "Combat"}
UI.ContentFrames = {}

UI.tabListLayout = Instance.new("UIListLayout", UI.TabFrame)
UI.tabListLayout.FillDirection = Enum.FillDirection.Horizontal
UI.tabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UI.tabListLayout.Padding = UDim.new(0, 4)
UI.tabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
UI.tabListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    UI.TabFrame.CanvasSize = UDim2.new(0, UI.tabListLayout.AbsoluteContentSize.X + 10, 0, 0)
end)

for i,tab in ipairs(UI.Tabs)do
    local btn = Instance.new("TextButton",UI.TabFrame)
    btn.Size = UDim2.new(0, 80, 1, -5)
    btn.Text = "" btn.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner",btn).CornerRadius = UDim.new(0,16)
    ApplyToggleGradient(btn, false) CreateBorder(btn) CreateButtonText(btn, tab, Enum.Font.GothamBold, 10) ApplyButtonAnimation(btn)

    local content = Instance.new("ScrollingFrame",UI.MainFrame)
    content.Size = UDim2.new(1,-10,1,-95) content.Position = UDim2.new(0,5,0,85) content.BackgroundTransparency = 1 content.ScrollBarThickness = 5 content.Visible = false content.BorderSizePixel = 0

    local list = Instance.new("UIListLayout",content) list.Padding = UDim.new(0,8) list.SortOrder = Enum.SortOrder.LayoutOrder
    list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() content.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 15) end)

    local pad = Instance.new("UIPadding",content) pad.PaddingLeft = UDim.new(0,5) pad.PaddingTop = UDim.new(0,5)

    UI.ContentFrames[tab] = {Frame=content}
    btn.MouseButton1Click:Connect(function() for _,f in pairs(UI.ContentFrames)do f.Frame.Visible=false end content.Visible=true end)
end
UI.ContentFrames["ESP"].Frame.Visible=true

function AddButton(tab, name, cb)
    local content = UI.ContentFrames[tab].Frame
    local btn = Instance.new("TextButton", content) btn.Size = UDim2.new(1, -16, 0, 36) btn.Text = "" btn.BackgroundColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 20) ApplyToggleGradient(btn, false) CreateBorder(btn) local txt = CreateButtonText(btn, name, Enum.Font.GothamBold, 13) ApplyButtonAnimation(btn)
    btn.MouseButton1Click:Connect(function() if cb then cb() end end) return btn
end

function AddAdjust(tab,name,key,step,minV,maxV,cb)
    local content = UI.ContentFrames[tab].Frame
    local frame = Instance.new("Frame",content) frame.Size = UDim2.new(1,-16,0,36) frame.BackgroundTransparency = 1
    local label = Instance.new("TextLabel",frame) label.Size = UDim2.new(0.55,0,1,0) label.Position = UDim2.new(0.2,0,0,0) label.BackgroundTransparency = 1 label.Text = name..": ".._G.Config[key] label.Font = Enum.Font.GothamBold label.TextSize = 14 CreateTextGradient(label)
    if not AdjustLabels[key] then AdjustLabels[key] = {} end table.insert(AdjustLabels[key], {Label = label, Name = name})
    local minVal = minV or step local maxVal = maxV or 9999
    local minus = Instance.new("TextButton",frame) minus.Size = UDim2.new(0.2,-5,1,0) minus.Text = "" minus.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner",minus).CornerRadius = UDim.new(0,20) ApplyToggleGradient(minus, false) CreateBorder(minus) CreateButtonText(minus, "-", Enum.Font.GothamBold, 18) ApplyButtonAnimation(minus)
    minus.MouseButton1Click:Connect(function() _G.Config[key] = math.clamp(_G.Config[key]-step, minVal, maxVal) for _, lblData in ipairs(AdjustLabels[key]) do lblData.Label.Text = lblData.Name..": ".._G.Config[key] end if cb then cb() end end)
    local plus = Instance.new("TextButton",frame) plus.Size = UDim2.new(0.2,-5,1,0) plus.Position = UDim2.new(0.8,5,0,0) plus.Text = "" plus.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner",plus).CornerRadius = UDim.new(0,20) ApplyToggleGradient(plus, false) CreateBorder(plus) CreateButtonText(plus, "+", Enum.Font.GothamBold, 16) ApplyButtonAnimation(plus)
    plus.MouseButton1Click:Connect(function() _G.Config[key] = math.clamp(_G.Config[key]+step, minVal, maxVal) for _, lblData in ipairs(AdjustLabels[key]) do lblData.Label.Text = lblData.Name..": ".._G.Config[key] end if cb then cb() end end)
end

UI.espTab = UI.ContentFrames["ESP"].Frame
UI.espGrid = Instance.new("Frame", UI.espTab)
UI.espGrid.Size = UDim2.new(1, -16, 0, 0)
UI.espGrid.BackgroundTransparency = 1
UI.espLayout = Instance.new("UIGridLayout", UI.espGrid)
UI.espLayout.CellSize = UDim2.new(0.48, 0, 0, 36)
UI.espLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
UI.espLayout.SortOrder = Enum.SortOrder.LayoutOrder
UI.espLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    UI.espGrid.Size = UDim2.new(1, -16, 0, UI.espLayout.AbsoluteContentSize.Y)
end)

function AddGridToggle(parent, name, key, cb)
    local btn = Instance.new("TextButton", parent)
    btn.BackgroundColor3 = Color3.new(1,1,1)
    btn.Text = ""
    Instance.new("UICorner",btn).CornerRadius = UDim.new(0,20)
    ApplyToggleGradient(btn, _G.Config[key])
    CreateBorder(btn)
    local btnTxt = CreateButtonText(btn, name..": "..(_G.Config[key] and "ON" or "OFF"), Enum.Font.GothamBold, 11)
    ApplyButtonAnimation(btn)
    local entry = {Btn = btn, Txt = btnTxt, Name = name}
    if not ToggleButtons[key] then
        ToggleButtons[key] = entry
    elseif not ToggleButtons[key]._list then
        ToggleButtons[key] = { _list = { ToggleButtons[key], entry }, Btn = ToggleButtons[key].Btn, Txt = ToggleButtons[key].Txt, Name = ToggleButtons[key].Name }
    else
        table.insert(ToggleButtons[key]._list, entry)
    end
    btn.MouseButton1Click:Connect(function()
        _G.Config[key] = not _G.Config[key]
        local tb = ToggleButtons[key]
        if tb and tb._list then
            for _, item in ipairs(tb._list) do
                item.Txt.Text = item.Name..": "..(_G.Config[key] and "ON" or "OFF")
                ApplyToggleGradient(item.Btn, _G.Config[key])
            end
        else
            btnTxt.Text = name..": "..(_G.Config[key] and "ON" or "OFF")
            ApplyToggleGradient(btn, _G.Config[key])
        end
        if cb then cb(_G.Config[key]) end
    end)
end

AddGridToggle(UI.espGrid, "NAME", "ESP_Name_P")
AddGridToggle(UI.espGrid, "HEALTH", "ESP_Health_P")
AddGridToggle(UI.espGrid, "DISTANCE", "ESP_Distance_P")
AddGridToggle(UI.espGrid, "BOX 2D", "ESP_Box_P")
AddGridToggle(UI.espGrid, "CHAMS", "ESP_Chams_P")
AddGridToggle(UI.espGrid, "PVP ESP", "ESP_PVP")
AddGridToggle(UI.espGrid, "INFO ICONS (V2)", "ESP_Icons_P")
AddGridToggle(UI.espGrid, "FRUIT ESP", "ESP_Fruit")
AddGridToggle(UI.espGrid, "FRUIT NOTIFY", "Fruit_SpawnNotify")

function AddToggle(tab,name,key,cb)
    local content = UI.ContentFrames[tab].Frame
    local btn = Instance.new("TextButton",content) btn.Size = UDim2.new(1,-16,0,36) btn.Text = "" btn.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner",btn).CornerRadius = UDim.new(0,20)
    ApplyToggleGradient(btn, _G.Config[key]) CreateBorder(btn) local btnTxt = CreateButtonText(btn, name..": "..(_G.Config[key]and"ON"or"OFF"), Enum.Font.GothamBold, 14) ApplyButtonAnimation(btn)
    ToggleButtons[key] = {Btn = btn, Txt = btnTxt, Name = name}
    btn.MouseButton1Click:Connect(function() _G.Config[key] = not _G.Config[key] btnTxt.Text = name..": "..(_G.Config[key]and"ON"or"OFF") ApplyToggleGradient(btn, _G.Config[key]) if cb then cb(_G.Config[key])end end)
end

UI.hbFloatGui = Instance.new("ScreenGui", CoreGui)
UI.hbFloatGui.Name = "ArisHBFloatToggle"
UI.hbFloatGui.ResetOnSpawn = false
UI.hbFloatGui.DisplayOrder = 1000
UI.hbFloatGui.Enabled = _G.Config.Hitbox_ShowFloat

UI.hbFloatBtn = Instance.new("TextButton", UI.hbFloatGui)
UI.hbFloatBtn.Size = UDim2.new(0, 98, 0, 30)
UI.hbFloatBtn.AnchorPoint = Vector2.new(0.5, 0.5)
UI.hbFloatBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
UI.hbFloatBtn.Text = ""
UI.hbFloatBtn.AutoButtonColor = false
UI.hbFloatBtn.Active = false
UI.hbFloatBtn.Draggable = false
Instance.new("UICorner", UI.hbFloatBtn).CornerRadius = UDim.new(1, 0)
ApplyButtonAnimation(UI.hbFloatBtn)

UI.hbBtnGradient = Instance.new("UIGradient", UI.hbFloatBtn)
UI.hbBtnGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 230, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 50, 200)) })
UI.hbBtnGradient.Enabled = false

UI.hbFloatStroke = Instance.new("UIStroke", UI.hbFloatBtn)
UI.hbFloatStroke.Thickness = 2.5
UI.hbFloatStroke.Color = Color3.fromRGB(255, 255, 255)
UI.hbFloatStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UI.hbStrokeGradient = Instance.new("UIGradient", UI.hbFloatStroke)
UI.hbStrokeGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)) })

UI.hbFloatText = Instance.new("TextLabel", UI.hbFloatBtn)
UI.hbFloatText.Size = UDim2.new(1, 0, 1, 0)
UI.hbFloatText.BackgroundTransparency = 1
UI.hbFloatText.Text = "Hitbox : OFF"
UI.hbFloatText.TextColor3 = Color3.fromRGB(255, 255, 255)
UI.hbFloatText.TextSize = 11
UI.hbFloatText.Font = Enum.Font.GothamBold
UI.hbTextGradient = Instance.new("UIGradient", UI.hbFloatText)
UI.hbTextGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 230, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 50, 200)) })
UI.hbTextGradient.Enabled = true

function UpdateHBFloatPosition()
    UI.hbFloatBtn.Position = UDim2.new(_G.Config.Hitbox_FloatX / 100, 0, _G.Config.Hitbox_FloatY / 100, 0)
end
UpdateHBFloatPosition()

function RefreshHBFloatBtn()
    if _G.Config.Hitbox_P then
        UI.hbFloatText.Text = "Hitbox : ON"
        UI.hbBtnGradient.Enabled = true
        UI.hbFloatBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        UI.hbTextGradient.Enabled = false
        UI.hbFloatText.TextColor3 = Color3.fromRGB(0, 0, 0)
    else
        UI.hbFloatText.Text = "Hitbox : OFF"
        UI.hbBtnGradient.Enabled = false
        UI.hbFloatBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        UI.hbTextGradient.Enabled = true
        UI.hbFloatText.TextColor3 = Color3.fromRGB(255, 255, 255)
    end

    local hbMainBtn = ToggleButtons["Hitbox_P"]
    if hbMainBtn then
        hbMainBtn.Txt.Text = "HITBOX PLAYER: " .. (_G.Config.Hitbox_P and "ON" or "OFF")
        ApplyToggleGradient(hbMainBtn.Btn, _G.Config.Hitbox_P)
    end
end

UI.hbFloatBtn.MouseButton1Click:Connect(function()
    _G.Config.Hitbox_P = not _G.Config.Hitbox_P
    RefreshHBFloatBtn()
    local ts = game:GetService("TweenService")
    ts:Create(UI.hbFloatBtn, TweenInfo.new(0.1), {Size = UDim2.new(0, 90, 0, 26)}):Play()
    task.wait(0.1)
    ts:Create(UI.hbFloatBtn, TweenInfo.new(0.1), {Size = UDim2.new(0, 98, 0, 30)}):Play()
end)

AddToggle("Hitbox","HITBOX PLAYER","Hitbox_P", RefreshHBFloatBtn)
AddAdjust("Hitbox","HITBOX SIZE","HitboxSize",10)
AddToggle("Hitbox","SHOW HITBOX BOX 3D","Hitbox_Box")
AddToggle("Hitbox","ESP 2D BASED HITBOX","ESP_2D_Hitbox")
AddToggle("Hitbox","HITBOX WALL CHECK","Hitbox_WallCheck")
AddToggle("Hitbox","HB FLOAT","Hitbox_ShowFloat", function(v) UI.hbFloatGui.Enabled = v end)
AddAdjust("Hitbox","FLOAT POS X (%)","Hitbox_FloatX",5,0,100,UpdateHBFloatPosition)
AddAdjust("Hitbox","FLOAT POS Y (%)","Hitbox_FloatY",5,0,100,UpdateHBFloatPosition)

UI.MiscContent = UI.ContentFrames["Misc"].Frame
UI.miscGrid = Instance.new("Frame", UI.MiscContent)
UI.miscGrid.Size = UDim2.new(1, -16, 0, 0)
UI.miscGrid.BackgroundTransparency = 1
UI.miscLayout = Instance.new("UIGridLayout", UI.miscGrid)
UI.miscLayout.CellSize = UDim2.new(0.48, 0, 0, 36)
UI.miscLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
UI.miscLayout.SortOrder = Enum.SortOrder.LayoutOrder
UI.miscLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    UI.miscGrid.Size = UDim2.new(1, -16, 0, UI.miscLayout.AbsoluteContentSize.Y)
end)

AddGridToggle(UI.miscGrid, "TEAM CHECK", "TeamCheck")
AddGridToggle(UI.miscGrid, "PVP CHECK", "PVPCheck")
AddGridToggle(UI.miscGrid, "SAFEZONE CHECK", "SafeZoneCheck")
AddGridToggle(UI.miscGrid, "ANTI STUN", "AntiStun", function(v) if not v and _G.RestoreAntiStun then _G.RestoreAntiStun() end end)
AddGridToggle(UI.miscGrid, "ANTI LAVA", "AntiLava", function(v) if _G.UpdateAntiLava then _G.UpdateAntiLava(v) end end)
AddGridToggle(UI.miscGrid, "LOW HP KS", "LowHP_KS")
AddGridToggle(UI.miscGrid, "SHOW FPS/PING", "Show_Stats", function(val) StatsFrame.Visible = val end)
AddGridToggle(UI.miscGrid, "INFINITE JUMP", "InfJump")
AddGridToggle(UI.miscGrid, "INF SORU", "InfSoru", function(v) if v then getInfinity_Ability("Soru", v) end end)

UI.WSContainer = Instance.new("Frame", UI.MiscContent)
UI.WSContainer.Size = UDim2.new(1, 0, 0, 115)
UI.WSContainer.BackgroundTransparency = 1
UI.WSToggle = Instance.new("TextButton", UI.WSContainer)
UI.WSToggle.Size = UDim2.new(1, -16, 0, 36)
UI.WSToggle.Text = "" UI.WSToggle.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.WSToggle).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.WSToggle, _G.WalkSpeedEnabled)
CreateBorder(UI.WSToggle)
UI.WSToggleTxt = CreateButtonText(UI.WSToggle, "WALKSPEED: " .. (_G.WalkSpeedEnabled and "ON" or "OFF"), Enum.Font.GothamBold, 14)
ApplyButtonAnimation(UI.WSToggle)
UI.WSSliderBg = Instance.new("Frame", UI.WSContainer)
UI.WSSliderBg.Size = UDim2.new(1, -16, 0, 25)
UI.WSSliderBg.Position = UDim2.new(0, 0, 0, 48)
UI.WSSliderBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Instance.new("UICorner", UI.WSSliderBg).CornerRadius = UDim.new(0, 20)
UI.WSSliderFill = Instance.new("Frame", UI.WSSliderBg)
UI.WSSliderFill.Size = UDim2.new((_G.WalkSpeed - 16) / (1000 - 16), 0, 1, 0)
UI.WSSliderFill.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.WSSliderFill).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.WSSliderFill, true)
UI.WSValLabel = Instance.new("TextLabel", UI.WSSliderBg)
UI.WSValLabel.Size = UDim2.new(1, 0, 1, 0)
UI.WSValLabel.BackgroundTransparency = 1
UI.WSValLabel.Text = "Speed: " .. _G.WalkSpeed
UI.WSValLabel.Font = Enum.Font.GothamBold
UI.WSValLabel.TextSize = 12 CreateTextGradient(UI.WSValLabel)
UI.WSBtnFrame = Instance.new("Frame", UI.WSContainer)
UI.WSBtnFrame.Size = UDim2.new(1, -16, 0, 32)
UI.WSBtnFrame.Position = UDim2.new(0, 0, 0, 82)
UI.WSBtnFrame.BackgroundTransparency = 1

UI.btnW = 0.22 local gap = 0.04
function createWSBtn(text, posScale)
    local btn = Instance.new("TextButton", UI.WSBtnFrame) btn.Size = UDim2.new(UI.btnW, 0, 1, 0) btn.Position = UDim2.new(posScale, 0, 0, 0) btn.Text = "" btn.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 20) ApplyToggleGradient(btn, false) CreateBorder(btn) CreateButtonText(btn, text, Enum.Font.GothamBold, 14) ApplyButtonAnimation(btn) return btn
end
UI.m10 = createWSBtn("-10", 0) local m5 = createWSBtn("-5", UI.btnW + gap) local p5 = createWSBtn("+5", (UI.btnW + gap) * 2) local p10 = createWSBtn("+10", (UI.btnW + gap) * 3)

function UpdateWS(val)
    _G.WalkSpeed = math.clamp(val, 16, 1000)
    local ratio = (_G.WalkSpeed - 16) / (1000 - 16)
    UI.WSSliderFill.Size = UDim2.new(ratio, 0, 1, 0)
    UI.WSValLabel.Text = "Speed: " .. math.floor(_G.WalkSpeed)
end

UI.m10.MouseButton1Click:Connect(function() UpdateWS(_G.WalkSpeed - 10) end)
m5.MouseButton1Click:Connect(function() UpdateWS(_G.WalkSpeed - 5) end)
p5.MouseButton1Click:Connect(function() UpdateWS(_G.WalkSpeed + 5) end)
p10.MouseButton1Click:Connect(function() UpdateWS(_G.WalkSpeed + 10) end)

UI.WSToggle.MouseButton1Click:Connect(function()
    _G.WalkSpeedEnabled = not _G.WalkSpeedEnabled
    UI.WSToggleTxt.Text = "WALKSPEED: " .. (_G.WalkSpeedEnabled and "ON" or "OFF")
    ApplyToggleGradient(UI.WSToggle, _G.WalkSpeedEnabled)
end)

UI.draggingWS = false
UI.WSSliderBg.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingWS = true end end)
UI.WSSliderBg.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingWS = false end end)
UserInputService.InputChanged:Connect(function(input)
    if UI.draggingWS and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local relX = math.clamp((input.Position.X - UI.WSSliderBg.AbsolutePosition.X) / UI.WSSliderBg.AbsoluteSize.X, 0, 1)
        UpdateWS(16 + relX * (1000 - 16))
    end
end)

-- [[ UI JUMPPOWER (NHẢY CAO GIỐNG SPEED) ]] --
UI.JPContainer = Instance.new("Frame", UI.MiscContent)
UI.JPContainer.Size = UDim2.new(1, 0, 0, 115)
UI.JPContainer.BackgroundTransparency = 1
UI.JPToggle = Instance.new("TextButton", UI.JPContainer)
UI.JPToggle.Size = UDim2.new(1, -16, 0, 36)
UI.JPToggle.Text = "" UI.JPToggle.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.JPToggle).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.JPToggle, _G.JumpPowerEnabled)
CreateBorder(UI.JPToggle)
UI.JPToggleTxt = CreateButtonText(UI.JPToggle, "JUMPPOWER: " .. (_G.JumpPowerEnabled and "ON" or "OFF"), Enum.Font.GothamBold, 14)
ApplyButtonAnimation(UI.JPToggle)
UI.JPSliderBg = Instance.new("Frame", UI.JPContainer)
UI.JPSliderBg.Size = UDim2.new(1, -16, 0, 25)
UI.JPSliderBg.Position = UDim2.new(0, 0, 0, 48)
UI.JPSliderBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Instance.new("UICorner", UI.JPSliderBg).CornerRadius = UDim.new(0, 20)
UI.JPSliderFill = Instance.new("Frame", UI.JPSliderBg)
UI.JPSliderFill.Size = UDim2.new((_G.JumpPower - 50) / (500 - 50), 0, 1, 0)
UI.JPSliderFill.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.JPSliderFill).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.JPSliderFill, true)
UI.JPValLabel = Instance.new("TextLabel", UI.JPSliderBg)
UI.JPValLabel.Size = UDim2.new(1, 0, 1, 0)
UI.JPValLabel.BackgroundTransparency = 1
UI.JPValLabel.Text = "Jump: " .. _G.JumpPower
UI.JPValLabel.Font = Enum.Font.GothamBold
UI.JPValLabel.TextSize = 12 CreateTextGradient(UI.JPValLabel)
UI.JPBtnFrame = Instance.new("Frame", UI.JPContainer)
UI.JPBtnFrame.Size = UDim2.new(1, -16, 0, 32)
UI.JPBtnFrame.Position = UDim2.new(0, 0, 0, 82)
UI.JPBtnFrame.BackgroundTransparency = 1

function createJPBtn(text, posScale)
    local btn = Instance.new("TextButton", UI.JPBtnFrame) btn.Size = UDim2.new(UI.btnW, 0, 1, 0) btn.Position = UDim2.new(posScale, 0, 0, 0) btn.Text = "" btn.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 20) ApplyToggleGradient(btn, false) CreateBorder(btn) CreateButtonText(btn, text, Enum.Font.GothamBold, 14) ApplyButtonAnimation(btn) return btn
end
UI.jpm10 = createJPBtn("-10", 0) local jpm5 = createJPBtn("-5", UI.btnW + gap) local jpp5 = createJPBtn("+5", (UI.btnW + gap) * 2) local jpp10 = createJPBtn("+10", (UI.btnW + gap) * 3)

function UpdateJP(val)
    _G.JumpPower = math.clamp(val, 50, 500)
    local ratio = (_G.JumpPower - 50) / (500 - 50)
    UI.JPSliderFill.Size = UDim2.new(ratio, 0, 1, 0)
    UI.JPValLabel.Text = "Jump: " .. math.floor(_G.JumpPower)
end

UI.jpm10.MouseButton1Click:Connect(function() UpdateJP(_G.JumpPower - 10) end)
jpm5.MouseButton1Click:Connect(function() UpdateJP(_G.JumpPower - 5) end)
jpp5.MouseButton1Click:Connect(function() UpdateJP(_G.JumpPower + 5) end)
jpp10.MouseButton1Click:Connect(function() UpdateJP(_G.JumpPower + 10) end)

UI.JPToggle.MouseButton1Click:Connect(function()
    _G.JumpPowerEnabled = not _G.JumpPowerEnabled
    UI.JPToggleTxt.Text = "JUMPPOWER: " .. (_G.JumpPowerEnabled and "ON" or "OFF")
    ApplyToggleGradient(UI.JPToggle, _G.JumpPowerEnabled)
end)

UI.draggingJP = false
UI.JPSliderBg.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingJP = true end end)
UI.JPSliderBg.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingJP = false end end)
UserInputService.InputChanged:Connect(function(input)
    if UI.draggingJP and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local relX = math.clamp((input.Position.X - UI.JPSliderBg.AbsolutePosition.X) / UI.JPSliderBg.AbsoluteSize.X, 0, 1)
        UpdateJP(50 + relX * (500 - 50))
    end
end)

UI.blackRedColors = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)) })
UI.cyanPinkColors = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 230, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 50, 200)) })

UI.saFloatGui = Instance.new("ScreenGui", CoreGui)
UI.saFloatGui.Name = "ArisSAFloatToggle"
UI.saFloatGui.ResetOnSpawn = false
UI.saFloatGui.DisplayOrder = 1000
UI.saFloatGui.Enabled = _G.Config.SilentAim_ShowFloat

UI.saFloatBtn = Instance.new("TextButton", UI.saFloatGui)
UI.saFloatBtn.Size = UDim2.new(0, 98, 0, 30)
UI.saFloatBtn.AnchorPoint = Vector2.new(0.5, 0.5)
UI.saFloatBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
UI.saFloatBtn.Text = ""
UI.saFloatBtn.AutoButtonColor = false
UI.saFloatBtn.Active = false
UI.saFloatBtn.Draggable = false
Instance.new("UICorner", UI.saFloatBtn).CornerRadius = UDim.new(1, 0)
ApplyButtonAnimation(UI.saFloatBtn)

UI.saBtnGradient = Instance.new("UIGradient", UI.saFloatBtn)
UI.saBtnGradient.Color = UI.cyanPinkColors
UI.saBtnGradient.Enabled = false

UI.saFloatStroke = Instance.new("UIStroke", UI.saFloatBtn)
UI.saFloatStroke.Thickness = 2.5
UI.saFloatStroke.Color = Color3.fromRGB(255, 255, 255)
UI.saFloatStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UI.saStrokeGradient = Instance.new("UIGradient", UI.saFloatStroke)
UI.saStrokeGradient.Color = UI.blackRedColors

UI.saFloatText = Instance.new("TextLabel", UI.saFloatBtn)
UI.saFloatText.Size = UDim2.new(1, 0, 1, 0)
UI.saFloatText.BackgroundTransparency = 1
UI.saFloatText.Text = "Silent Aim : OFF"
UI.saFloatText.TextColor3 = Color3.fromRGB(255, 255, 255)
UI.saFloatText.TextSize = 11
UI.saFloatText.Font = Enum.Font.GothamBold
UI.saTextGradient = Instance.new("UIGradient", UI.saFloatText)
UI.saTextGradient.Color = UI.cyanPinkColors
UI.saTextGradient.Enabled = true

function UpdateSAFloatPosition()
    UI.saFloatBtn.Position = UDim2.new(_G.Config.SilentAim_FloatX / 100, 0, _G.Config.SilentAim_FloatY / 100, 0)
end
UpdateSAFloatPosition()

function RefreshSAFloatBtn()
    if _G.Config.SilentAim then
        UI.saFloatText.Text = "Silent Aim : ON"
        UI.saBtnGradient.Enabled = true
        UI.saFloatBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        UI.saTextGradient.Enabled = false
        UI.saFloatText.TextColor3 = Color3.fromRGB(0, 0, 0)
    else
        UI.saFloatText.Text = "Silent Aim : OFF"
        UI.saBtnGradient.Enabled = false
        UI.saFloatBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        UI.saTextGradient.Enabled = true
        UI.saFloatText.TextColor3 = Color3.fromRGB(255, 255, 255)
    end

    local saMainBtn = ToggleButtons["SilentAim"]
    if saMainBtn then
        saMainBtn.Txt.Text = "SILENT AIM: " .. (_G.Config.SilentAim and "ON" or "OFF")
        ApplyToggleGradient(saMainBtn.Btn, _G.Config.SilentAim)
    end
end

UI.saFloatBtn.MouseButton1Click:Connect(function()
    _G.Config.SilentAim = not _G.Config.SilentAim
    RefreshSAFloatBtn()
    local ts = game:GetService("TweenService")
    ts:Create(UI.saFloatBtn, TweenInfo.new(0.1), {Size = UDim2.new(0, 90, 0, 26)}):Play()
    task.wait(0.1)
    ts:Create(UI.saFloatBtn, TweenInfo.new(0.1), {Size = UDim2.new(0, 98, 0, 30)}):Play()
end)

UI.NullContent = UI.ContentFrames["Combat"].Frame

UI.nullGrid = Instance.new("Frame", UI.NullContent)
UI.nullGrid.Size = UDim2.new(1, -16, 0, 0)
UI.nullGrid.BackgroundTransparency = 1
UI.nullLayout = Instance.new("UIGridLayout", UI.nullGrid)
UI.nullLayout.CellSize = UDim2.new(0.48, 0, 0, 36)
UI.nullLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
UI.nullLayout.SortOrder = Enum.SortOrder.LayoutOrder
UI.nullLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    UI.nullGrid.Size = UDim2.new(1, -16, 0, UI.nullLayout.AbsoluteContentSize.Y)
end)

AddGridToggle(UI.nullGrid, "SILENT AIM", "SilentAim", RefreshSAFloatBtn)
AddGridToggle(UI.nullGrid, "360° AIMBOT", "SilentAim_Nearest")
AddGridToggle(UI.nullGrid, "AIMBOT NPC", "SilentAim_NPC")
AddGridToggle(UI.nullGrid, "M1 AIMBOT", "SilentAim_M1")
AddGridToggle(UI.nullGrid, "WALL CHECK", "SilentAim_WallCheck")
AddGridToggle(UI.nullGrid, "GUN MULTI TARGET", "GunMultiTarget")
AddGridToggle(UI.nullGrid, "SA FLOAT", "SilentAim_ShowFloat", function(v) UI.saFloatGui.Enabled = v end)
AddGridToggle(UI.nullGrid, "FAST ATTACK", "FastM1")
AddGridToggle(UI.nullGrid, "ANTI STUN", "AntiStun", function(v) if not v and _G.RestoreAntiStun then _G.RestoreAntiStun() end end)
AddGridToggle(UI.nullGrid, "INFINITE JUMP", "InfJump")
AddGridToggle(UI.nullGrid, "WATER WALK", "WalkOnWater")
AddGridToggle(UI.nullGrid, "ANTI LAVA", "AntiLava", function(v) if _G.UpdateAntiLava then _G.UpdateAntiLava(v) end end)
AddGridToggle(UI.nullGrid, "INF ENERGY", "InfEnergy", function(v) if v then getInfinity_Ability("Energy", v) end end)
AddGridToggle(UI.nullGrid, "INF SORU", "InfSoru", function(v) if v then getInfinity_Ability("Soru", v) end end)
AddGridToggle(UI.nullGrid, "INF MINK V3", "InfMinkV3", function(v) if v then getInfinity_Ability("MinkV3", v) end end)
AddGridToggle(UI.nullGrid, "INF OBSERVATION", "InfiniteObRange", function(v) if v then getInfinity_Ability("Observation", v) end end)

UI.FOVContainer = Instance.new("Frame", UI.NullContent)
UI.FOVContainer.Size = UDim2.new(1, -16, 0, 80)
UI.FOVContainer.BackgroundTransparency = 1

UI.FOVSliderBg = Instance.new("Frame", UI.FOVContainer)
UI.FOVSliderBg.Size = UDim2.new(1, 0, 0, 25)
UI.FOVSliderBg.Position = UDim2.new(0, 0, 0, 5)
UI.FOVSliderBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Instance.new("UICorner", UI.FOVSliderBg).CornerRadius = UDim.new(0, 20)

UI.maxFOV = 1000
UI.minFOV = 10

UI.FOVSliderFill = Instance.new("Frame", UI.FOVSliderBg)
UI.FOVSliderFill.Size = UDim2.new((_G.Config.FOV_Radius - UI.minFOV) / (UI.maxFOV - UI.minFOV), 0, 1, 0)
UI.FOVSliderFill.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.FOVSliderFill).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.FOVSliderFill, true)

UI.FOVValLabel = Instance.new("TextLabel", UI.FOVSliderBg)
UI.FOVValLabel.Size = UDim2.new(1, 0, 1, 0)
UI.FOVValLabel.BackgroundTransparency = 1
UI.FOVValLabel.Text = "FOV Radius: " .. math.floor(_G.Config.FOV_Radius)
UI.FOVValLabel.Font = Enum.Font.GothamBold
UI.FOVValLabel.TextSize = 12
CreateTextGradient(UI.FOVValLabel)

UI.FOVBtnFrame = Instance.new("Frame", UI.FOVContainer)
UI.FOVBtnFrame.Size = UDim2.new(1, 0, 0, 32)
UI.FOVBtnFrame.Position = UDim2.new(0, 0, 0, 38)
UI.FOVBtnFrame.BackgroundTransparency = 1

UI.fovBtnW = 0.22
UI.fovGap = 0.04
function createFOVBtn(text, posScale)
    local btn = Instance.new("TextButton", UI.FOVBtnFrame)
    btn.Size = UDim2.new(UI.fovBtnW, 0, 1, 0)
    btn.Position = UDim2.new(posScale, 0, 0, 0)
    btn.Text = ""
    btn.BackgroundColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 20)
    ApplyToggleGradient(btn, false)
    CreateBorder(btn)
    CreateButtonText(btn, text, Enum.Font.GothamBold, 14)
    ApplyButtonAnimation(btn)
    return btn
end

UI.fm100 = createFOVBtn("-100", 0)
UI.fm10 = createFOVBtn("-10", UI.fovBtnW + UI.fovGap)
UI.fp10 = createFOVBtn("+10", (UI.fovBtnW + UI.fovGap) * 2)
UI.fp100 = createFOVBtn("+100", (UI.fovBtnW + UI.fovGap) * 3)

function UpdateFOV(val)
    _G.Config.FOV_Radius = math.clamp(val, UI.minFOV, UI.maxFOV)
    local ratio = (_G.Config.FOV_Radius - UI.minFOV) / (UI.maxFOV - UI.minFOV)
    UI.FOVSliderFill.Size = UDim2.new(ratio, 0, 1, 0)
    UI.FOVValLabel.Text = "FOV Radius: " .. math.floor(_G.Config.FOV_Radius)
end

UI.fm100.MouseButton1Click:Connect(function() UpdateFOV(_G.Config.FOV_Radius - 100) end)
UI.fm10.MouseButton1Click:Connect(function() UpdateFOV(_G.Config.FOV_Radius - 10) end)
UI.fp10.MouseButton1Click:Connect(function() UpdateFOV(_G.Config.FOV_Radius + 10) end)
UI.fp100.MouseButton1Click:Connect(function() UpdateFOV(_G.Config.FOV_Radius + 100) end)

UI.draggingFOV = false
UI.FOVSliderBg.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingFOV = true end
end)
UI.FOVSliderBg.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingFOV = false end
end)
UserInputService.InputChanged:Connect(function(input)
    if UI.draggingFOV and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local relX = math.clamp((input.Position.X - UI.FOVSliderBg.AbsolutePosition.X) / UI.FOVSliderBg.AbsoluteSize.X, 0, 1)
        UpdateFOV(UI.minFOV + relX * (UI.maxFOV - UI.minFOV))
    end
end)

AddAdjust("Combat", "FLOAT POS X (%)", "SilentAim_FloatX", 5, 0, 100, UpdateSAFloatPosition)
AddAdjust("Combat", "FLOAT POS Y (%)", "SilentAim_FloatY", 5, 0, 100, UpdateSAFloatPosition)
AddAdjust("Combat", "SA PREDICT", "SilentAim_Prediction", 0.01, 0, 1)
AddAdjust("Combat", "FAST ATTACK RANGE", "FastAttack_Range", 25, 20, 500)

-- [[ UI M1 DELAY ]] --
UI.M1DelayContainer = Instance.new("Frame", UI.NullContent)
UI.M1DelayContainer.Size = UDim2.new(1, -16, 0, 80)
UI.M1DelayContainer.BackgroundTransparency = 1
UI.M1DelayContainer.LayoutOrder = 10

UI.M1SliderBg = Instance.new("Frame", UI.M1DelayContainer)
UI.M1SliderBg.Size = UDim2.new(1, 0, 0, 25)
UI.M1SliderBg.Position = UDim2.new(0, 0, 0, 5)
UI.M1SliderBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Instance.new("UICorner", UI.M1SliderBg).CornerRadius = UDim.new(0, 20)

UI.maxM1 = 1.0
UI.minM1 = 0.0

UI.M1SliderFill = Instance.new("Frame", UI.M1SliderBg)
UI.M1SliderFill.Size = UDim2.new((_G.Config.FastM1_Delay - UI.minM1) / (UI.maxM1 - UI.minM1), 0, 1, 0)
UI.M1SliderFill.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.M1SliderFill).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.M1SliderFill, true)

UI.M1ValLabel = Instance.new("TextLabel", UI.M1SliderBg)
UI.M1ValLabel.Size = UDim2.new(1, 0, 1, 0)
UI.M1ValLabel.BackgroundTransparency = 1
UI.M1ValLabel.Text = "M1 Delay: " .. string.format("%.2f", _G.Config.FastM1_Delay) .. "s"
UI.M1ValLabel.Font = Enum.Font.GothamBold
UI.M1ValLabel.TextSize = 12
CreateTextGradient(UI.M1ValLabel)

UI.M1BtnFrame = Instance.new("Frame", UI.M1DelayContainer)
UI.M1BtnFrame.Size = UDim2.new(1, 0, 0, 32)
UI.M1BtnFrame.Position = UDim2.new(0, 0, 0, 38)
UI.M1BtnFrame.BackgroundTransparency = 1

UI.m1BtnW = 0.22
UI.m1Gap = 0.04
function createM1Btn(text, posScale)
    local btn = Instance.new("TextButton", UI.M1BtnFrame) btn.Size = UDim2.new(UI.m1BtnW, 0, 1, 0) btn.Position = UDim2.new(posScale, 0, 0, 0) btn.Text = "" btn.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 20) ApplyToggleGradient(btn, false) CreateBorder(btn) CreateButtonText(btn, text, Enum.Font.GothamBold, 14) ApplyButtonAnimation(btn) return btn
end

UI.mm10 = createM1Btn("0s", 0) local mm01 = createM1Btn("-0.05", UI.m1BtnW + UI.m1Gap) local mp01 = createM1Btn("+0.05", (UI.m1BtnW + UI.m1Gap) * 2) local mp10 = createM1Btn("+0.1", (UI.m1BtnW + UI.m1Gap) * 3)

function UpdateM1Delay(val)
    _G.Config.FastM1_Delay = math.clamp(val, UI.minM1, UI.maxM1)
    local ratio = (_G.Config.FastM1_Delay - UI.minM1) / (UI.maxM1 - UI.minM1)
    UI.M1SliderFill.Size = UDim2.new(ratio, 0, 1, 0)
    UI.M1ValLabel.Text = "M1 Delay: " .. string.format("%.2f", _G.Config.FastM1_Delay) .. "s"
end

UI.mm10.MouseButton1Click:Connect(function() UpdateM1Delay(0) end)
mm01.MouseButton1Click:Connect(function() UpdateM1Delay(_G.Config.FastM1_Delay - 0.05) end)
mp01.MouseButton1Click:Connect(function() UpdateM1Delay(_G.Config.FastM1_Delay + 0.05) end)
mp10.MouseButton1Click:Connect(function() UpdateM1Delay(_G.Config.FastM1_Delay + 0.1) end)

UI.draggingM1 = false
UI.M1SliderBg.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingM1 = true end end)
UI.M1SliderBg.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingM1 = false end end)
UserInputService.InputChanged:Connect(function(input) if UI.draggingM1 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then local relX = math.clamp((input.Position.X - UI.M1SliderBg.AbsolutePosition.X) / UI.M1SliderBg.AbsoluteSize.X, 0, 1) UpdateM1Delay(UI.minM1 + relX * (UI.maxM1 - UI.minM1)) end end)

AddToggle("NPC","HITBOX NPC","Hitbox_NPC")
AddAdjust("NPC","HITBOX SIZE NPC","HitboxSize_NPC",10)
AddToggle("NPC","SHOW HITBOX BOX 3D","Hitbox_Box_NPC")
AddToggle("NPC","ESP NPC NAME","ESP_NPC_Name")
AddToggle("NPC","ESP NPC BOX 2D","ESP_NPC_Box")
AddToggle("NPC","ESP NPC CHAMS","ESP_NPC_Chams")

UI.RefreshFloatBtn = nil

UI.desyncTab = UI.ContentFrames["Desync"].Frame
UI.ModeFrame = Instance.new("Frame", UI.desyncTab) UI.ModeFrame.Size = UDim2.new(1, -16, 0, 36) UI.ModeFrame.BackgroundTransparency = 1
UI.modeLabel = Instance.new("TextLabel", UI.ModeFrame) UI.modeLabel.Size = UDim2.new(0.2, 0, 1, 0) UI.modeLabel.BackgroundTransparency = 1 UI.modeLabel.Text = "MODE:" UI.modeLabel.Font = Enum.Font.GothamBold UI.modeLabel.TextSize = 13 CreateTextGradient(UI.modeLabel)

function createModeBtn(text, posScale, modeStr)
    local btn = Instance.new("TextButton", UI.ModeFrame) btn.Size = UDim2.new(0.25, 0, 1, 0) btn.Position = UDim2.new(posScale, 0, 0, 0) btn.Text = "" btn.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 16) CreateBorder(btn) local txt = CreateButtonText(btn, text, Enum.Font.GothamBold, 12) ApplyButtonAnimation(btn)
    function UpdateState() ApplyToggleGradient(btn, _G.Config.Desync_Mode == modeStr) end UpdateState()
    btn.MouseButton1Click:Connect(function()
        if desyncState then AddNotify({Title="WARNING",Description="Please turn OFF Desync before changing mode!",Duration=2}) return end
        _G.Config.Desync_Mode = modeStr
        for _, child in ipairs(UI.ModeFrame:GetChildren()) do if child:IsA("TextButton") then ApplyToggleGradient(child, child:GetAttribute("ModeStr") == _G.Config.Desync_Mode) end end
        if UI.RefreshFloatBtn then UI.RefreshFloatBtn() end
    end)
    btn:SetAttribute("ModeStr", modeStr) return btn
end
createModeBtn("Normal", 0.22, "Normal") createModeBtn("Fast", 0.49, "Fast") createModeBtn("Fix", 0.76, "Fix")

UI.floatGui = Instance.new("ScreenGui", CoreGui) UI.floatGui.Name = "ArisFloatToggle" UI.floatGui.ResetOnSpawn = false UI.floatGui.DisplayOrder = 1000 UI.floatGui.Enabled = _G.Config.Desync_ShowFloat
UI.floatBtn = Instance.new("TextButton", UI.floatGui) UI.floatBtn.Size = UDim2.new(0, 98, 0, 30)
UI.floatBtn.AnchorPoint = Vector2.new(0.5, 0.5) UI.floatBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25) UI.floatBtn.Text = "" UI.floatBtn.AutoButtonColor = false UI.floatBtn.Active = false UI.floatBtn.Draggable = false Instance.new("UICorner", UI.floatBtn).CornerRadius = UDim.new(1, 0) ApplyButtonAnimation(UI.floatBtn)
UI.btnGradient = Instance.new("UIGradient", UI.floatBtn) UI.btnGradient.Color = UI.cyanPinkColors UI.btnGradient.Enabled = false
UI.floatStroke = Instance.new("UIStroke", UI.floatBtn) UI.floatStroke.Thickness = 2.5 UI.floatStroke.Color = Color3.fromRGB(255, 255, 255) UI.floatStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UI.strokeGradient = Instance.new("UIGradient", UI.floatStroke) UI.strokeGradient.Color = UI.blackRedColors
UI.floatText = Instance.new("TextLabel", UI.floatBtn) UI.floatText.Size = UDim2.new(1, 0, 1, 0) UI.floatText.BackgroundTransparency = 1 UI.floatText.Text = "DeSync : OFF" UI.floatText.TextColor3 = Color3.fromRGB(255, 255, 255) UI.floatText.TextSize = 11 UI.floatText.Font = Enum.Font.GothamBold
UI.textGradient = Instance.new("UIGradient", UI.floatText) UI.textGradient.Color = UI.cyanPinkColors UI.textGradient.Enabled = true

function UpdateFloatPosition() UI.floatBtn.Position = UDim2.new(_G.Config.Desync_FloatX / 100, 0, _G.Config.Desync_FloatY / 100, 0) end UpdateFloatPosition()

UI.RefreshFloatBtn = function()
    if _G.Config.Desync_Mode == "Fix" and _G.Config.Desync_HideAuto then
        UI.floatText.Text = "N/A ⚠️" UI.btnGradient.Enabled = false UI.textGradient.Enabled = false UI.strokeGradient.Enabled = false UI.floatBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40) UI.floatText.TextColor3 = Color3.fromRGB(200, 200, 200) UI.floatStroke.Color = Color3.fromRGB(100, 100, 100) return
    end
    UI.strokeGradient.Enabled = true UI.floatStroke.Color = Color3.fromRGB(255, 255, 255)
    if desyncState then UI.floatText.Text = "DeSync : ON" UI.btnGradient.Enabled = true UI.floatBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255) UI.textGradient.Enabled = false UI.floatText.TextColor3 = Color3.fromRGB(0, 0, 0) else UI.floatText.Text = "DeSync : OFF" UI.btnGradient.Enabled = false UI.floatBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25) UI.textGradient.Enabled = true UI.floatText.TextColor3 = Color3.fromRGB(255, 255, 255) end
end

UI.floatBtn.MouseButton1Click:Connect(function()
    local isAdminInServer = CheckAdmin()
    if isAdminInServer and LocalPlayer.UserId ~= UI.adminUserId then
        AddNotify({Title="SYSTEM ALERT",Description="Desync creator is here, all desync functions are disabled.",Duration=5})
        return
    end

    if _G.Config.Desync_Mode == "Fix" and _G.Config.Desync_HideAuto then return end
    desyncState = not desyncState UI.RefreshFloatBtn()
    local ts = game:GetService("TweenService") ts:Create(UI.floatBtn, TweenInfo.new(0.1), {Size = UDim2.new(0, 90, 0, 26)}):Play() task.wait(0.1) ts:Create(UI.floatBtn, TweenInfo.new(0.1), {Size = UDim2.new(0, 98, 0, 30)}):Play()
    if desyncState then
        if _G.Config.Desync_Mode == "Fix" then DoFixDesync(_G.Config.Desync_HideAuto)
        elseif _G.Config.Desync_Mode == "Fast" then DoFastDesync()
        else ActivateDesyncNormal() end
    else
        SetFast(false) SetNormal(false) SetFixV2_Logic(false) HideDesyncMarker()
    end
end)

AddToggle("Desync", "GHOST MODE (👻)", "Desync_HideAuto", function() if UI.RefreshFloatBtn then UI.RefreshFloatBtn() end end)
AddToggle("Desync", "SHOW DESYNC FLOAT BTN", "Desync_ShowFloat", function(v) UI.floatGui.Enabled = v end)
AddAdjust("Desync", "POS X (%)", "Desync_FloatX", 5, 0, 100, UpdateFloatPosition)
AddAdjust("Desync", "POS Y (%)", "Desync_FloatY", 5, 0, 100, UpdateFloatPosition)

UI.ESP_Store={} local NPC_Store={}

-- [[ OBSERVATION V2 ICONS (ImageUtil) ]] --
BloxImageUtil = nil
pcall(function()
    local mods = ReplicatedStorage:FindFirstChild("Modules")
    local asset = mods and mods:FindFirstChild("Asset")
    local iu = asset and asset:FindFirstChild("ImageUtil")
    if iu then BloxImageUtil = require(iu) end
end)

function GetPlayerSlotIcons(p)    local slots = { M = nil, B = nil, S = nil, G = nil }
    if not BloxImageUtil or type(BloxImageUtil.getImageForToolInstance) ~= "function" then
        return slots
    end
    local function scanContainer(container)
        if not container then return end
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") and type(item.ToolTip) == "string" and #item.ToolTip > 0 then
                local key = string.sub(item.ToolTip, 1, 1)
                if key == "M" or key == "B" or key == "S" or key == "G" then
                    if not slots[key] then
                        local ok, res = pcall(BloxImageUtil.getImageForToolInstance, item, nil)
                        if ok and type(res) == "table" and type(res.Icon) == "table" and res.Icon.Image then
                            slots[key] = res.Icon
                        end
                    end
                end
            end
        end
    end
    scanContainer(p.Character)
    scanContainer(p:FindFirstChild("Backpack"))
    return slots
end

-- [[ ANTI LAVA ]] --
LavaOrigState = {}
function ApplyAntiLavaPart(part, enabled)    if not part or not part:IsA("BasePart") then return end
    local low = string.lower(part.Name)
    local isLava = string.find(low, "lava") ~= nil or (part.Material == Enum.Material.CrackedLava and part:FindFirstChildOfClass("TouchTransmitter") ~= nil)
    if not isLava then return end
    if enabled then
        if not LavaOrigState[part] then
            LavaOrigState[part] = { CanTouch = part.CanTouch, CanCollide = part.CanCollide }
        end
        part.CanTouch = false
        part.CanCollide = true
    elseif LavaOrigState[part] then
        part.CanTouch = LavaOrigState[part].CanTouch
        part.CanCollide = LavaOrigState[part].CanCollide
        LavaOrigState[part] = nil
    end
end

_G.UpdateAntiLava = function(enabled)
    pcall(function()
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("BasePart") then
                ApplyAntiLavaPart(obj, enabled)
            end
        end
    end)
end

Workspace.DescendantAdded:Connect(function(obj)
    if _G.Config.AntiLava and obj:IsA("BasePart") then
        local low = string.lower(obj.Name)
        if string.find(low, "lava") or obj.Material == Enum.Material.CrackedLava then
            task.defer(ApplyAntiLavaPart, obj, true)
        end
    end
end)

-- [[ FRUIT ESP + SPAWN NOTIFIER (HIỆN TÊN TRÁI THẬT + TÊN ĐẢO) ]] --
Fruit_Store = {}

BloxGetFruitName = nil
pcall(function()
    local mods = ReplicatedStorage:FindFirstChild("Modules")
    local asset = mods and mods:FindFirstChild("Asset")
    local gfn = asset and asset:FindFirstChild("GetFruitName")
    if gfn then BloxGetFruitName = require(gfn) end
end)

function ResolveFruitDisplayName(obj)
    if not obj then return "Unknown Fruit" end
    local raw = obj:GetAttribute("OriginalName")
    if (not raw or raw == "") and obj:FindFirstChild("Fruit") then
        raw = obj.Fruit:GetAttribute("OriginalName") or obj.Fruit.Name
    end
    if type(raw) == "string" and raw ~= "" then
        if type(BloxGetFruitName) == "function" then
            local ok, pretty = pcall(BloxGetFruitName, raw)
            if ok and type(pretty) == "string" and pretty ~= "" then
                return pretty .. " Fruit"
            end
        end
        return raw
    end
    local cleanName = tostring(obj.Name):gsub("^%s+", ""):gsub("%s+$", "")
    if cleanName == "" or string.lower(cleanName) == "fruit" then
        return "Spawned Fruit"
    end
    return cleanName
end

function ResolveFruitIslandName(pos)
    if typeof(pos) ~= "Vector3" then return "Không rõ đảo" end
    local area = InArea(pos)
    if area and type(area.Name) == "string" and area.Name ~= "" and area.Name ~= "Sea" then
        return area.Name
    end
    local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
    local locs = worldOrigin and worldOrigin:FindFirstChild("Locations")
    if locs then
        local nearestName, nearestDist = nil, math.huge
        for _, loc in ipairs(locs:GetChildren()) do
            if loc:IsA("BasePart") and loc.Name ~= "" and loc.Name ~= "Sea" then
                local d = (loc.Position - pos).Magnitude
                if d < nearestDist then
                    nearestDist = d
                    nearestName = loc.Name
                end
            end
        end
        if nearestName then
            return nearestDist <= 1500 and nearestName or ("Gần " .. nearestName)
        end
    end
    return "Ngoài biển"
end

function IsSpawnedFruit(obj)
    if not obj or not obj.Parent then return false end
    if not (obj:IsA("Tool") or obj:IsA("Model")) then return false end
    if Players:GetPlayerFromCharacter(obj) then return false end
    if obj.Parent ~= Workspace then return false end
    local hasHandle = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart")
    if not hasHandle then return false end
    if obj:GetAttribute("OriginalName") then return true end
    local low = string.lower(obj.Name)
    if string.find(low, "fruit") or obj:FindFirstChild("Fruit") then
        return true
    end
    return false
end

function CleanupFruitESP(obj)
    local data = Fruit_Store[obj]
    if data then
        pcall(function() if data.Bill then data.Bill:Destroy() end end)
        pcall(function() if data.HL then data.HL:Destroy() end end)
        Fruit_Store[obj] = nil
    end
end

function AttachFruitESP(obj, notifyOnSpawn)
    if not IsSpawnedFruit(obj) then return end
    local handle = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart")
    if not handle then return end

    local fruitName = ResolveFruitDisplayName(obj)
    local islandName = ResolveFruitIslandName(handle.Position)

    if notifyOnSpawn and _G.Config.Fruit_SpawnNotify then
        local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local dist = myRoot and math.floor((handle.Position - myRoot.Position).Magnitude) or 0
        AddNotify({
            Title = "FRUIT SPAWN!",
            Description = string.format("🍎 %s\n🏝️ Đảo: %s | Cách: %dm", fruitName, islandName, dist),
            Duration = 10
        })
    end

    if not Fruit_Store[obj] then
        local bb = Instance.new("BillboardGui", ScreenGui)
        bb.Size = UDim2.new(0, 240, 0, 52)
        bb.StudsOffset = Vector3.new(0, 2.8, 0)
        bb.AlwaysOnTop = true
        bb.Adornee = handle
        bb.Enabled = _G.Config.ESP_Fruit

        local tl = Instance.new("TextLabel", bb)
        tl.Size = UDim2.new(1, 0, 1, 0)
        tl.BackgroundTransparency = 1
        tl.Font = Enum.Font.GothamBlack
        tl.TextSize = 13
        tl.TextColor3 = Color3.fromRGB(255, 215, 0)
        tl.TextStrokeTransparency = 0
        tl.TextStrokeColor3 = Color3.new(0, 0, 0)
        tl.Text = string.format("🍎 %s\n🏝️ %s", fruitName, islandName)

        local hl = Instance.new("Highlight", obj)
        hl.Name = "ArisFruitHL"
        hl.FillColor = Color3.fromRGB(255, 170, 0)
        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        hl.FillTransparency = 0.5
        hl.Enabled = _G.Config.ESP_Fruit

        Fruit_Store[obj] = { Bill = bb, Text = tl, Handle = handle, HL = hl, FruitName = fruitName, IslandName = islandName }
    end
end

for _, child in ipairs(Workspace:GetChildren()) do
    if IsSpawnedFruit(child) then
        AttachFruitESP(child, false)
    end
end

Workspace.ChildAdded:Connect(function(child)
    task.wait(0.15)
    if child and child.Parent and IsSpawnedFruit(child) then
        AttachFruitESP(child, true)
    end
end)

Workspace.ChildRemoved:Connect(function(child)
    if Fruit_Store[child] then
        CleanupFruitESP(child)
    end
end)

function CheckAndCacheNPC(obj)
    if obj and obj:IsA("Model") and obj ~= LocalPlayer.Character and not Players:GetPlayerFromCharacter(obj) then
        if obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then CachedNPCs[obj] = true end
    end
end
enemiesFolder = Workspace:FindFirstChild("Enemies")
if enemiesFolder then
    for _, v in ipairs(enemiesFolder:GetChildren()) do CheckAndCacheNPC(v) end
    enemiesFolder.ChildAdded:Connect(function(child)
        task.delay(0.3, function() if child and child.Parent then CheckAndCacheNPC(child) end end)
    end)
else
    for _, v in ipairs(Workspace:GetDescendants()) do CheckAndCacheNPC(v) end
    Workspace.DescendantAdded:Connect(function(descendant)
        if descendant:IsA("Model") then
            task.delay(0.5, function() if descendant and descendant.Parent then CheckAndCacheNPC(descendant) end end)
        end
    end)
end

function CleanupHitboxAttributes(hrp)
    if hrp and hrp:GetAttribute("ArisHitboxActive") then
        hrp:SetAttribute("ArisHitboxActive", nil)
        local origSize = hrp:GetAttribute("ArisOrigSize")
        hrp.Size = (typeof(origSize) == "Vector3") and origSize or Vector3.new(2, 2, 1)
        local origTrans = hrp:GetAttribute("ArisOrigTransparency")
        hrp.Transparency = (type(origTrans) == "number") and origTrans or 1
        local origCollide = hrp:GetAttribute("ArisOrigCanCollide")
        hrp.CanCollide = (type(origCollide) == "boolean") and origCollide or true
        hrp:SetAttribute("ArisOrigSize", nil)
        hrp:SetAttribute("ArisOrigTransparency", nil)
        hrp:SetAttribute("ArisOrigCanCollide", nil)
    end
end

function CleanupHitboxAttributesNPC(hrp)
    if hrp and hrp:GetAttribute("ArisHitboxActiveNPC") then
        hrp:SetAttribute("ArisHitboxActiveNPC", nil)
        local origSize = hrp:GetAttribute("ArisOrigSizeNPC")
        hrp.Size = (typeof(origSize) == "Vector3") and origSize or Vector3.new(2, 2, 1)
        local origTrans = hrp:GetAttribute("ArisOrigTransparencyNPC")
        hrp.Transparency = (type(origTrans) == "number") and origTrans or 1
        local origCollide = hrp:GetAttribute("ArisOrigCanCollideNPC")
        hrp.CanCollide = (type(origCollide) == "boolean") and origCollide or true
        hrp:SetAttribute("ArisOrigSizeNPC", nil)
        hrp:SetAttribute("ArisOrigTransparencyNPC", nil)
        hrp:SetAttribute("ArisOrigCanCollideNPC", nil)
    end
end

function GetHealthColor(pct)
    if pct>0.7 then return Color3.new(0,1,0) elseif pct>0.5 then return Color3.new(1,1,0) elseif pct>0.3 then return Color3.new(1,0.5,0) else return Color3.new(1,0,0) end
end

function CleanupESP(playerName)
    if UI.ESP_Store[playerName]then pcall(function() if UI.ESP_Store[playerName].BoxBill then UI.ESP_Store[playerName].BoxBill:Destroy() end; if UI.ESP_Store[playerName].TextBill then UI.ESP_Store[playerName].TextBill:Destroy() end end) UI.ESP_Store[playerName]=nil end
    local p = Players:FindFirstChild(playerName)
    if p and p.Character then
        if p.Character:FindFirstChild("ArisHL") then p.Character.ArisHL:Destroy() end
        local hrp = p.Character:FindFirstChild("HumanoidRootPart")
        if hrp then if hrp:FindFirstChild("ArisHitboxBox") then hrp.ArisHitboxBox:Destroy() end CleanupHitboxAttributes(hrp) end
    end
end

function CleanupNPC(m)
    if NPC_Store[m]then pcall(function() if NPC_Store[m].Bill then NPC_Store[m].Bill:Destroy() end if NPC_Store[m].BoxBill then NPC_Store[m].BoxBill:Destroy() end end); NPC_Store[m]=nil end
    if m then
        if m:FindFirstChild("ArisHL_NPC") then m.ArisHL_NPC:Destroy() end
        local hrp = m:FindFirstChild("HumanoidRootPart")
        if hrp then if hrp:FindFirstChild("ArisHitboxBoxNPC") then hrp.ArisHitboxBoxNPC:Destroy() end CleanupHitboxAttributesNPC(hrp) end
    end
end

Workspace.DescendantRemoving:Connect(function(descendant) if CachedNPCs[descendant] then CachedNPCs[descendant] = nil; CleanupNPC(descendant) end end)

function toggleNoclip(active)
    if active then
        if not noclipConnection then
            noclipConnection = RunService.Stepped:Connect(function()
                if LocalPlayer.Character then
                    for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
                        if v:IsA("BasePart") and v.CanCollide then
                            v.CanCollide = false
                        end
                    end
                end
            end)
        end
    else
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
    end
end

UI.isFarming = false
UI.lastTargetPos = nil
UI.currentTargetId = nil

function doMagnetLoop()
    if UI.isFarming then return end UI.isFarming = true
    task.spawn(function()
        while _G.Config.TP_NPC or _G.Config.TP_Player do
            if _G.IsFleeing or _G.IsForcedDropping then
                task.wait(0.1)
                continue
            end

            local char = LocalPlayer.Character local myRoot = char and char:FindFirstChild("HumanoidRootPart")
            if myRoot then
                local keepCurrentTarget = false
                if currentTarget and currentTarget.Parent then
                    local hum = currentTarget.Parent:FindFirstChild("Humanoid")
                    if hum and hum.Health > 0 then
                        if _G.Config.TP_Player then
                            local p = Players:GetPlayerFromCharacter(currentTarget.Parent)
                            if p and not TempSkipPlayer[p.Name] then
                                local validToKeep = true
                                if _G.Config.PVPCheck then
                                    local isPvpOn = GetTrueStatus(p)
                                    if not isPvpOn then validToKeep = false end
                                end

                                if validToKeep then
                                    if _G.Config.SelectedTargetPlayer and _G.Config.SelectedTargetPlayer ~= "" then
                                        if p.Name == _G.Config.SelectedTargetPlayer then keepCurrentTarget = true end
                                    else
                                        keepCurrentTarget = true
                                    end
                                end
                            end
                        elseif _G.Config.TP_NPC then
                            if not TempSkipNPC[currentTarget.Parent] and not _G.Config.BlacklistedNPCs[currentTarget.Parent.Name] then
                                if _G.Config.SelectedTargetNPC and _G.Config.SelectedTargetNPC ~= "" then
                                    if currentTarget.Parent.Name == _G.Config.SelectedTargetNPC then keepCurrentTarget = true end
                                else
                                    keepCurrentTarget = true
                                end
                            end
                        end
                    end
                end

                if not keepCurrentTarget then
                    local nearest = nil local shortestDist = 5000
                    if _G.Config.TP_NPC then
                        for npc, _ in pairs(CachedNPCs) do
                            if npc and npc.Parent then
                                if _G.Config.BlacklistedNPCs[npc.Name] or TempSkipNPC[npc] then continue end
                                if _G.Config.SelectedTargetNPC and _G.Config.SelectedTargetNPC ~= "" then
                                    if npc.Name ~= _G.Config.SelectedTargetNPC then continue end
                                end
                                local hum = npc:FindFirstChild("Humanoid") local root = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Hitbox") or npc:FindFirstChild("Torso") or npc:FindFirstChild("UpperTorso")
                                if hum and root and hum.Health > 0 and hum.MaxHealth > 0 and root:IsA("BasePart") then
                                    local dist = (myRoot.Position - root.Position).Magnitude if dist < shortestDist then shortestDist = dist nearest = root end
                                end
                            end
                        end
                    elseif _G.Config.TP_Player then
                        if _G.Config.SelectedTargetPlayer and _G.Config.SelectedTargetPlayer ~= "" then
                            local p = Players:FindFirstChild(_G.Config.SelectedTargetPlayer)
                            if p and p.Character and p ~= LocalPlayer and not TempSkipPlayer[p.Name] then
                                local isSameTeam = (LocalPlayer.Team ~= nil and p.Team == LocalPlayer.Team)
                                if not (_G.Config.TeamCheck and isSameTeam) then
                                    local passPVP = true
                                    if _G.Config.PVPCheck then
                                        local isPvpOn = GetTrueStatus(p)
                                        if not isPvpOn then passPVP = false end
                                    end
                                    if passPVP then
                                        local hum = p.Character:FindFirstChild("Humanoid")
                                        local root = p.Character:FindFirstChild("HumanoidRootPart") or p.Character:FindFirstChild("Torso") or p.Character:FindFirstChild("UpperTorso")
                                        if hum and root and hum.Health > 0 and hum.MaxHealth > 0 and root:IsA("BasePart") then
                                            nearest = root
                                        end
                                    end
                                end
                            end
                        else
                            for _, p in ipairs(Players:GetPlayers()) do
                                if p ~= LocalPlayer and p.Character and not TempSkipPlayer[p.Name] then
                                    local isSameTeam = (LocalPlayer.Team ~= nil and p.Team == LocalPlayer.Team)
                                    if not (_G.Config.TeamCheck and isSameTeam) then
                                        local passPVP = true
                                        if _G.Config.PVPCheck then
                                            local isPvpOn = GetTrueStatus(p)
                                            if not isPvpOn then passPVP = false end
                                        end
                                        if passPVP then
                                            local hum = p.Character:FindFirstChild("Humanoid") local root = p.Character:FindFirstChild("HumanoidRootPart") or p.Character:FindFirstChild("Torso") or p.Character:FindFirstChild("UpperTorso")
                                            if hum and root and hum.Health > 0 and hum.MaxHealth > 0 and root:IsA("BasePart") then
                                                local dist = (myRoot.Position - root.Position).Magnitude if dist < shortestDist then shortestDist = dist nearest = root end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    currentTarget = nearest
                    if currentTween then currentTween:Cancel() end
                end

                if currentTarget then
                    if not noclipConnection then toggleNoclip(true) end

                    if currentTarget ~= UI.currentTargetId then
                        UI.lastTargetPos = currentTarget.Position
                        UI.currentTargetId = currentTarget
                    end

                    local targetPos = CFrame.new(currentTarget.Position + Vector3.new(0, _G.Config.TP_Height, 0))

                    if _G.Config.Prediction_Enabled and currentTarget:IsA("BasePart") then
                        local vel = currentTarget.AssemblyLinearVelocity
                        targetPos = targetPos + (Vector3.new(vel.X, 0, vel.Z) * _G.Config.Prediction)
                    end

                    local currentTargetPos = currentTarget.Position
                    local targetTeleported = UI.lastTargetPos and (currentTargetPos - UI.lastTargetPos).Magnitude > 80
                    local isTargetHighInSky = currentTargetPos.Y > 30000

                    if targetTeleported or isTargetHighInSky then
                        if currentTween then currentTween:Cancel() end
                        myRoot.CFrame = targetPos
                    else
                        local dist = (myRoot.Position - targetPos.Position).Magnitude
                        if dist <= 100 then
                            stopTween()
                            myRoot.CFrame = targetPos
                        else
                            stopTween()
                            task.spawn(function()
                                tween(targetPos)
                            end)
                        end
                    end
                    UI.lastTargetPos = currentTargetPos
                else
                    UI.lastTargetPos = nil
                    UI.currentTargetId = nil
                    if noclipConnection then toggleNoclip(false) end
                end
            end task.wait(0.1)
        end
        if noclipConnection then toggleNoclip(false) end UI.isFarming = false
    end)
end

UI.tpNPCTab = UI.ContentFrames["TP NPC"].Frame
UI.dualRowNPC = Instance.new("Frame", UI.tpNPCTab)
UI.dualRowNPC.Size = UDim2.new(1, -16, 0, 36)
UI.dualRowNPC.BackgroundTransparency = 1

UI.tpSelNPCBtn = Instance.new("TextButton", UI.dualRowNPC)
UI.tpSelNPCBtn.Size = UDim2.new(0.48, 0, 1, 0)
UI.tpSelNPCBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.tpSelNPCBtn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.tpSelNPCBtn, _G.Config.TP_NPC)
CreateBorder(UI.tpSelNPCBtn)
UI.tpSelNPCTxt = CreateButtonText(UI.tpSelNPCBtn, "🎯 ENABLE TP: OFF", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.tpSelNPCBtn)
ToggleButtons["TP_NPC"] = {Btn = UI.tpSelNPCBtn, Txt = UI.tpSelNPCTxt, Name = "🎯 ENABLE TP"}

UI.tpSelNPCBtn.MouseButton1Click:Connect(function()
    _G.Config.TP_NPC = not _G.Config.TP_NPC
    ApplyToggleGradient(UI.tpSelNPCBtn, _G.Config.TP_NPC)
    UI.tpSelNPCTxt.Text = "🎯 ENABLE TP: " .. (_G.Config.TP_NPC and "ON" or "OFF")
    if _G.Config.TP_NPC then
        _G.Config.TP_Player = false
        local b = ToggleButtons["TP_Player"]
        if b then b.Txt.Text = "🎯 ENABLE TP: OFF" ApplyToggleGradient(b.Btn, false) end
        doMagnetLoop()
    else
        TempSkipNPC = {}
        if not _G.Config.TP_NPC then currentTarget = nil if currentTween then currentTween:Cancel() end end
        AddNotify({Title="RESET",Description="Cleared skipped NPC list!",Duration=3})
    end
end)

UI.skipNPCBtn = Instance.new("TextButton", UI.dualRowNPC)
UI.skipNPCBtn.Size = UDim2.new(0.48, 0, 1, 0)
UI.skipNPCBtn.Position = UDim2.new(0.52, 0, 0, 0)
UI.skipNPCBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.skipNPCBtn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.skipNPCBtn, false)
CreateBorder(UI.skipNPCBtn)
CreateButtonText(UI.skipNPCBtn, "⏭️ SKIP NPC", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.skipNPCBtn)

UI.skipNPCBtn.MouseButton1Click:Connect(function()
    if currentTarget and currentTarget.Parent then
        TempSkipNPC[currentTarget.Parent] = true
        currentTarget = nil
        if currentTween then currentTween:Cancel() end
        AddNotify({Title="SKIP NPC",Description="Temporarily skipped this NPC!",Duration=3})
    end
end)

AddAdjust("TP NPC", "HEIGHT (Y)", "TP_Height", 5)
AddAdjust("TP NPC", "FLY SPEED", "TP_Speed", 50)

UI.speed1kNPCFrame = Instance.new("Frame", UI.tpNPCTab)
UI.speed1kNPCFrame.Size = UDim2.new(1, -16, 0, 36)
UI.speed1kNPCFrame.BackgroundTransparency = 1

UI.min1kNPCBtn = Instance.new("TextButton", UI.speed1kNPCFrame)
UI.min1kNPCBtn.Size = UDim2.new(0.32, 0, 1, 0)
UI.min1kNPCBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.min1kNPCBtn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.min1kNPCBtn, false)
CreateBorder(UI.min1kNPCBtn)
CreateButtonText(UI.min1kNPCBtn, "-1000", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.min1kNPCBtn)
UI.min1kNPCBtn.MouseButton1Click:Connect(function()
    _G.Config.TP_Speed = math.clamp(_G.Config.TP_Speed - 1000, 50, 99999)
    for _, lblData in ipairs(AdjustLabels["TP_Speed"]) do lblData.Label.Text = lblData.Name..": ".._G.Config.TP_Speed end
end)

UI.set350NPCBtn = Instance.new("TextButton", UI.speed1kNPCFrame)
UI.set350NPCBtn.Size = UDim2.new(0.32, 0, 1, 0)
UI.set350NPCBtn.Position = UDim2.new(0.34, 0, 0, 0)
UI.set350NPCBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.set350NPCBtn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.set350NPCBtn, false)
CreateBorder(UI.set350NPCBtn)
CreateButtonText(UI.set350NPCBtn, "350 Speed", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.set350NPCBtn)
UI.set350NPCBtn.MouseButton1Click:Connect(function()
    _G.Config.TP_Speed = 350
    for _, lblData in ipairs(AdjustLabels["TP_Speed"]) do lblData.Label.Text = lblData.Name..": ".._G.Config.TP_Speed end
end)

UI.plus1kNPCBtn = Instance.new("TextButton", UI.speed1kNPCFrame)
UI.plus1kNPCBtn.Size = UDim2.new(0.32, 0, 1, 0)
UI.plus1kNPCBtn.Position = UDim2.new(0.68, 0, 0, 0)
UI.plus1kNPCBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.plus1kNPCBtn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.plus1kNPCBtn, false)
CreateBorder(UI.plus1kNPCBtn)
CreateButtonText(UI.plus1kNPCBtn, "+1000", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.plus1kNPCBtn)
UI.plus1kNPCBtn.MouseButton1Click:Connect(function()
    _G.Config.TP_Speed = math.clamp(_G.Config.TP_Speed + 1000, 50, 99999)
    for _, lblData in ipairs(AdjustLabels["TP_Speed"]) do lblData.Label.Text = lblData.Name..": ".._G.Config.TP_Speed end
end)

UI.SelectedNPCLabel = Instance.new("TextLabel", UI.tpNPCTab)
UI.SelectedNPCLabel.Size = UDim2.new(1, -16, 0, 25)
UI.SelectedNPCLabel.BackgroundTransparency = 1
UI.SelectedNPCLabel.Text = "Target: Auto (Nearest)"
UI.SelectedNPCLabel.Font = Enum.Font.GothamBold
UI.SelectedNPCLabel.TextSize = 13
CreateTextGradient(UI.SelectedNPCLabel)

UI.NPCListContainer = Instance.new("Frame", UI.tpNPCTab)
UI.NPCListContainer.Size = UDim2.new(1, -16, 0, 0)
UI.NPCListContainer.BackgroundTransparency = 1
UI.nListLayout = Instance.new("UIGridLayout", UI.NPCListContainer)
UI.nListLayout.CellSize = UDim2.new(0.48, 0, 0, 36)
UI.nListLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
UI.nListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UI.nListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    UI.NPCListContainer.Size = UDim2.new(1, -16, 0, UI.nListLayout.AbsoluteContentSize.Y)
end)

AddButton("TP NPC", "🔄 REFRESH NPC LIST", function()
    for _, child in ipairs(UI.NPCListContainer:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end

    local count = 0
    local autoBtn = Instance.new("TextButton", UI.NPCListContainer)
    autoBtn.Size = UDim2.new(1, 0, 0, 36)
    autoBtn.Text = ""
    autoBtn.BackgroundColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", autoBtn).CornerRadius = UDim.new(0, 20)
    ApplyToggleGradient(autoBtn, _G.Config.SelectedTargetNPC == nil)
    CreateBorder(autoBtn)
    local autoTxt = CreateButtonText(autoBtn, "🎯 Auto", Enum.Font.GothamBold, 12)
    ApplyButtonAnimation(autoBtn)

    autoBtn.MouseButton1Click:Connect(function()
        _G.Config.SelectedTargetNPC = nil
        UI.SelectedNPCLabel.Text = "Target: Auto (Nearest)"
        for _, child in ipairs(UI.NPCListContainer:GetChildren()) do
            if child:IsA("TextButton") then ApplyToggleGradient(child, false) end
        end
        ApplyToggleGradient(autoBtn, true)
    end)

    local uniqueNPCs = {}
    for npc, _ in pairs(CachedNPCs) do
        if npc and npc.Parent then uniqueNPCs[npc.Name] = true end
    end

    for npcName, _ in pairs(uniqueNPCs) do
        count = count + 1
        local btn = Instance.new("TextButton", UI.NPCListContainer)
        btn.Size = UDim2.new(1, 0, 0, 36)
        btn.Text = ""
        btn.BackgroundColor3 = Color3.new(1,1,1)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 20)

        local isSelected = (_G.Config.SelectedTargetNPC == npcName)
        ApplyToggleGradient(btn, isSelected)
        CreateBorder(btn)

        local txt = CreateButtonText(btn, "👹 " .. npcName, Enum.Font.GothamBold, 11)
        if isSelected then txt.TextColor3 = Color3.fromRGB(0,0,0) end
        ApplyButtonAnimation(btn)

        btn.MouseButton1Click:Connect(function()
            _G.Config.SelectedTargetNPC = npcName
            UI.SelectedNPCLabel.Text = "Target: " .. npcName
            for _, child in ipairs(UI.NPCListContainer:GetChildren()) do
                if child:IsA("TextButton") then ApplyToggleGradient(child, false) end
            end
            ApplyToggleGradient(btn, true)
            txt.TextColor3 = Color3.fromRGB(0,0,0)
        end)
    end
    AddNotify({Title="LIST REFRESHED",Description="Loaded "..count.." NPCs",Duration=3})
end)

UI.BlacklistContainer = Instance.new("Frame", UI.tpNPCTab)
UI.BlacklistContainer.Size = UDim2.new(1, -16, 0, 0)
UI.BlacklistContainer.BackgroundTransparency = 1
UI.blLayout = Instance.new("UIGridLayout", UI.BlacklistContainer)
UI.blLayout.CellSize = UDim2.new(0.48, 0, 0, 36)
UI.blLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
UI.blLayout.SortOrder = Enum.SortOrder.LayoutOrder
UI.blLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() UI.BlacklistContainer.Size = UDim2.new(1, -16, 0, UI.blLayout.AbsoluteContentSize.Y) end)
AddButton("TP NPC", "🔄 REFRESH BLACKLIST (1KM)", function()
    for _, child in ipairs(UI.BlacklistContainer:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") if not myRoot then return end
    local foundNPCs = {} for npc, _ in pairs(CachedNPCs) do if npc and npc.Parent then local root = npc:FindFirstChild("HumanoidRootPart") if root and (root.Position - myRoot.Position).Magnitude <= 1000 then foundNPCs[npc.Name] = true end end end
    local count = 0
    for npcName, _ in pairs(foundNPCs) do
        count = count + 1 local btn = Instance.new("TextButton", UI.BlacklistContainer) btn.Size = UDim2.new(1, 0, 0, 36) btn.Text = "" btn.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 20)
        local isBlacklisted = _G.Config.BlacklistedNPCs[npcName] or false ApplyToggleGradient(btn, isBlacklisted) CreateBorder(btn)
        local txt = CreateButtonText(btn, "🚫 BL: " .. npcName, Enum.Font.GothamBold, 11) if isBlacklisted then txt.TextColor3 = Color3.fromRGB(0,0,0) end ApplyButtonAnimation(btn)
        btn.MouseButton1Click:Connect(function() _G.Config.BlacklistedNPCs[npcName] = not _G.Config.BlacklistedNPCs[npcName] local state = _G.Config.BlacklistedNPCs[npcName] ApplyToggleGradient(btn, state) txt.TextColor3 = state and Color3.fromRGB(0,0,0) or Color3.new(1,1,1) end)
    end
    AddNotify({Title="NPC SEARCH",Description="Found "..count.." NPCs nearby",Duration=3})
end)

UI.tpPlayerTab = UI.ContentFrames["TP Player"].Frame

UI.dualRow = Instance.new("Frame", UI.tpPlayerTab)
UI.dualRow.Size = UDim2.new(1, -16, 0, 36)
UI.dualRow.BackgroundTransparency = 1

UI.tpSelBtn = Instance.new("TextButton", UI.dualRow)
UI.tpSelBtn.Size = UDim2.new(0.48, 0, 1, 0)
UI.tpSelBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.tpSelBtn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.tpSelBtn, _G.Config.TP_Player)
CreateBorder(UI.tpSelBtn)
UI.tpSelTxt = CreateButtonText(UI.tpSelBtn, "🎯 ENABLE TP: OFF", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.tpSelBtn)
ToggleButtons["TP_Player"] = {Btn = UI.tpSelBtn, Txt = UI.tpSelTxt, Name = "🎯 ENABLE TP"}

UI.tpSelBtn.MouseButton1Click:Connect(function()
    _G.Config.TP_Player = not _G.Config.TP_Player
    ApplyToggleGradient(UI.tpSelBtn, _G.Config.TP_Player)
    UI.tpSelTxt.Text = "🎯 ENABLE TP: " .. (_G.Config.TP_Player and "ON" or "OFF")
    if _G.Config.TP_Player then
        _G.Config.TP_NPC = false
        local b = ToggleButtons["TP_NPC"]
        if b then b.Txt.Text = "🎯 ENABLE TP: OFF" ApplyToggleGradient(b.Btn, false) end
        doMagnetLoop()
    else
        TempSkipPlayer = {}
        if not _G.Config.TP_Player then currentTarget = nil if currentTween then currentTween:Cancel() end end
        AddNotify({Title="RESET",Description="Cleared skipped Player list!",Duration=3})
    end
end)

UI.skipBtn = Instance.new("TextButton", UI.dualRow)
UI.skipBtn.Size = UDim2.new(0.48, 0, 1, 0)
UI.skipBtn.Position = UDim2.new(0.52, 0, 0, 0)
UI.skipBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.skipBtn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.skipBtn, false)
CreateBorder(UI.skipBtn)
CreateButtonText(UI.skipBtn, "⏭️ SKIP PLAYER", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.skipBtn)

UI.skipBtn.MouseButton1Click:Connect(function()
    if currentTarget and currentTarget.Parent then
        local p = Players:GetPlayerFromCharacter(currentTarget.Parent)
        if p then
            TempSkipPlayer[p.Name] = true
            currentTarget = nil
            if currentTween then currentTween:Cancel() end
            AddNotify({Title="SKIP PLAYER",Description="Skipped: "..p.Name,Duration=3})
        end
    end
end)

AddAdjust("TP Player", "HEIGHT (Y)", "TP_Height", 5)
AddAdjust("TP Player", "FLY SPEED", "TP_Speed", 50)

UI.speed1kFrame = Instance.new("Frame", UI.tpPlayerTab)
UI.speed1kFrame.Size = UDim2.new(1, -16, 0, 36)
UI.speed1kFrame.BackgroundTransparency = 1

UI.min1kBtn = Instance.new("TextButton", UI.speed1kFrame)
UI.min1kBtn.Size = UDim2.new(0.32, 0, 1, 0)
UI.min1kBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.min1kBtn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.min1kBtn, false)
CreateBorder(UI.min1kBtn)
CreateButtonText(UI.min1kBtn, "-1000", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.min1kBtn)
UI.min1kBtn.MouseButton1Click:Connect(function()
    _G.Config.TP_Speed = math.clamp(_G.Config.TP_Speed - 1000, 50, 99999)
    for _, lblData in ipairs(AdjustLabels["TP_Speed"]) do lblData.Label.Text = lblData.Name..": ".._G.Config.TP_Speed end
end)

UI.set350Btn = Instance.new("TextButton", UI.speed1kFrame)
UI.set350Btn.Size = UDim2.new(0.32, 0, 1, 0)
UI.set350Btn.Position = UDim2.new(0.34, 0, 0, 0)
UI.set350Btn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.set350Btn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.set350Btn, false)
CreateBorder(UI.set350Btn)
CreateButtonText(UI.set350Btn, "350 Speed", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.set350Btn)
UI.set350Btn.MouseButton1Click:Connect(function()
    _G.Config.TP_Speed = 350
    for _, lblData in ipairs(AdjustLabels["TP_Speed"]) do lblData.Label.Text = lblData.Name..": ".._G.Config.TP_Speed end
end)

UI.plus1kBtn = Instance.new("TextButton", UI.speed1kFrame)
UI.plus1kBtn.Size = UDim2.new(0.32, 0, 1, 0)
UI.plus1kBtn.Position = UDim2.new(0.68, 0, 0, 0)
UI.plus1kBtn.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", UI.plus1kBtn).CornerRadius = UDim.new(0, 20)
ApplyToggleGradient(UI.plus1kBtn, false)
CreateBorder(UI.plus1kBtn)
CreateButtonText(UI.plus1kBtn, "+1000", Enum.Font.GothamBold, 11)
ApplyButtonAnimation(UI.plus1kBtn)
UI.plus1kBtn.MouseButton1Click:Connect(function()
    _G.Config.TP_Speed = math.clamp(_G.Config.TP_Speed + 1000, 50, 99999)
    for _, lblData in ipairs(AdjustLabels["TP_Speed"]) do lblData.Label.Text = lblData.Name..": ".._G.Config.TP_Speed end
end)


UI.SelectedPlayerLabel = Instance.new("TextLabel", UI.ContentFrames["TP Player"].Frame)
UI.SelectedPlayerLabel.Size = UDim2.new(1, -16, 0, 25)
UI.SelectedPlayerLabel.BackgroundTransparency = 1
UI.SelectedPlayerLabel.Text = "Target: Auto (Nearest)"
UI.SelectedPlayerLabel.Font = Enum.Font.GothamBold
UI.SelectedPlayerLabel.TextSize = 13
CreateTextGradient(UI.SelectedPlayerLabel)

UI.PlayerListContainer = Instance.new("Frame", UI.ContentFrames["TP Player"].Frame)
UI.PlayerListContainer.Size = UDim2.new(1, -16, 0, 0)
UI.PlayerListContainer.BackgroundTransparency = 1
UI.pListLayout = Instance.new("UIGridLayout", UI.PlayerListContainer)
UI.pListLayout.CellSize = UDim2.new(0.48, 0, 0, 36)
UI.pListLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
UI.pListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UI.pListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    UI.PlayerListContainer.Size = UDim2.new(1, -16, 0, UI.pListLayout.AbsoluteContentSize.Y)
end)

AddButton("TP Player", "🔄 REFRESH PLAYER LIST", function()
    for _, child in ipairs(UI.PlayerListContainer:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end

    local count = 0
    local autoBtn = Instance.new("TextButton", UI.PlayerListContainer)
    autoBtn.Size = UDim2.new(1, 0, 0, 36)
    autoBtn.Text = ""
    autoBtn.BackgroundColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", autoBtn).CornerRadius = UDim.new(0, 20)
    ApplyToggleGradient(autoBtn, _G.Config.SelectedTargetPlayer == nil)
    CreateBorder(autoBtn)
    local autoTxt = CreateButtonText(autoBtn, "🎯 Auto", Enum.Font.GothamBold, 12)
    ApplyButtonAnimation(autoBtn)

    autoBtn.MouseButton1Click:Connect(function()
        _G.Config.SelectedTargetPlayer = nil
        UI.SelectedPlayerLabel.Text = "Target: Auto (Nearest)"
        for _, child in ipairs(UI.PlayerListContainer:GetChildren()) do
            if child:IsA("TextButton") then ApplyToggleGradient(child, false) end
        end
        ApplyToggleGradient(autoBtn, true)
    end)

    for _, p in ipairs(Players:GetPlayers()) do
        if p == LocalPlayer then continue end
        count = count + 1
        local btn = Instance.new("TextButton", UI.PlayerListContainer)
        btn.Size = UDim2.new(1, 0, 0, 36)
        btn.Text = ""
        btn.BackgroundColor3 = Color3.new(1,1,1)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 20)

        local isSelected = (_G.Config.SelectedTargetPlayer == p.Name)
        ApplyToggleGradient(btn, isSelected)
        CreateBorder(btn)

        local txt = CreateButtonText(btn, "👤 " .. p.Name, Enum.Font.GothamBold, 11)
        if isSelected then txt.TextColor3 = Color3.fromRGB(0,0,0) end
        ApplyButtonAnimation(btn)

        btn.MouseButton1Click:Connect(function()
            _G.Config.SelectedTargetPlayer = p.Name
            UI.SelectedPlayerLabel.Text = "Target: " .. p.Name
            for _, child in ipairs(UI.PlayerListContainer:GetChildren()) do
                if child:IsA("TextButton") then ApplyToggleGradient(child, false) end
            end
            ApplyToggleGradient(btn, true)
            txt.TextColor3 = Color3.fromRGB(0,0,0)
        end)
    end
    AddNotify({Title="LIST REFRESHED",Description="Loaded "..count.." Players",Duration=3})
end)

UI.PredContainer = Instance.new("Frame", UI.ContentFrames["TP Player"].Frame) UI.PredContainer.Size = UDim2.new(1, 0, 0, 115) UI.PredContainer.BackgroundTransparency = 1
UI.PredToggle = Instance.new("TextButton", UI.PredContainer) UI.PredToggle.Size = UDim2.new(1, -16, 0, 36) UI.PredToggle.Text = "" UI.PredToggle.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner", UI.PredToggle).CornerRadius = UDim.new(0, 20) ApplyToggleGradient(UI.PredToggle, _G.Config.Prediction_Enabled) CreateBorder(UI.PredToggle) local PredToggleTxt = CreateButtonText(UI.PredToggle, "PREDICTION COUNTER: ON", Enum.Font.GothamBold, 14) ApplyButtonAnimation(UI.PredToggle)
UI.PredSliderBg = Instance.new("Frame", UI.PredContainer) UI.PredSliderBg.Size = UDim2.new(1, -16, 0, 25) UI.PredSliderBg.Position = UDim2.new(0, 0, 0, 48) UI.PredSliderBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20) Instance.new("UICorner", UI.PredSliderBg).CornerRadius = UDim.new(0, 20)
UI.PredSliderFill = Instance.new("Frame", UI.PredSliderBg) UI.PredSliderFill.Size = UDim2.new(_G.Config.Prediction / 10, 0, 1, 0) UI.PredSliderFill.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner", UI.PredSliderFill).CornerRadius = UDim.new(0, 20) ApplyToggleGradient(UI.PredSliderFill, true)
UI.PredValLabel = Instance.new("TextLabel", UI.PredSliderBg) UI.PredValLabel.Size = UDim2.new(1, 0, 1, 0) UI.PredValLabel.BackgroundTransparency = 1 UI.PredValLabel.Text = "Predict Time: " .. string.format("%.1f", _G.Config.Prediction) .. "s" UI.PredValLabel.Font = Enum.Font.GothamBold UI.PredValLabel.TextSize = 12 CreateTextGradient(UI.PredValLabel)
UI.PredBtnFrame = Instance.new("Frame", UI.PredContainer) UI.PredBtnFrame.Size = UDim2.new(1, -16, 0, 32) UI.PredBtnFrame.Position = UDim2.new(0, 0, 0, 82) UI.PredBtnFrame.BackgroundTransparency = 1
function createPredBtn(text, posScale) local btn = Instance.new("TextButton", UI.PredBtnFrame) btn.Size = UDim2.new(0.22, 0, 1, 0) btn.Position = UDim2.new(posScale, 0, 0, 0) btn.Text = "" btn.BackgroundColor3 = Color3.new(1,1,1) Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 20) ApplyToggleGradient(btn, false) CreateBorder(btn) CreateButtonText(btn, text, Enum.Font.GothamBold, 14) ApplyButtonAnimation(btn) return btn end
UI.pm1 = createPredBtn("-1", 0) local pm01 = createPredBtn("-0.1", 0.26) local pp01 = createPredBtn("+0.1", 0.52) local pp1 = createPredBtn("+1", 0.78)
function UpdatePred(val) _G.Config.Prediction = math.clamp(val, 0, 10) local ratio = _G.Config.Prediction / 10 UI.PredSliderFill.Size = UDim2.new(ratio, 0, 1, 0) UI.PredValLabel.Text = "Predict Time: " .. string.format("%.1f", _G.Config.Prediction) .. "s" end
UI.pm1.MouseButton1Click:Connect(function() UpdatePred(_G.Config.Prediction - 1) end) pm01.MouseButton1Click:Connect(function() UpdatePred(_G.Config.Prediction - 0.1) end) pp01.MouseButton1Click:Connect(function() UpdatePred(_G.Config.Prediction + 0.1) end) pp1.MouseButton1Click:Connect(function() UpdatePred(_G.Config.Prediction + 1) end)
UI.PredToggle.MouseButton1Click:Connect(function() _G.Config.Prediction_Enabled = not _G.Config.Prediction_Enabled PredToggleTxt.Text = "PREDICTION COUNTER: " .. (_G.Config.Prediction_Enabled and "ON" or "OFF") ApplyToggleGradient(UI.PredToggle, _G.Config.Prediction_Enabled) end)
UI.draggingPred = false
UI.PredSliderBg.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingPred = true end end)
UI.PredSliderBg.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then UI.draggingPred = false end end)
UserInputService.InputChanged:Connect(function(input) if UI.draggingPred and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then local relX = math.clamp((input.Position.X - UI.PredSliderBg.AbsolutePosition.X) / UI.PredSliderBg.AbsoluteSize.X, 0, 1) UpdatePred(relX * 10) end end)

UserInputService.JumpRequest:Connect(function()
    if _G.Config.InfJump then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- FAST ATTACK V2 (BLOX FRUITS REGISTERATTACK + REGISTERHIT - TẦM MẶC ĐỊNH 200)

_G.FastV2 = true
RS = ReplicatedStorage
P = LocalPlayer

Modules = RS:FindFirstChild("Modules")
NetModule = Modules and Modules:FindFirstChild("Net")
CombatUtilModule = Modules and Modules:FindFirstChild("CombatUtil")
WeaponDataModule = Modules and Modules:FindFirstChild("WeaponData")

N, C, WeaponData, hit, atk = nil, nil, nil, nil, nil
pcall(function()
    if NetModule then N = require(NetModule) end
    if CombatUtilModule then C = require(CombatUtilModule) end
    if WeaponDataModule then WeaponData = require(WeaponDataModule) end
    if N then hit = N:RemoteEvent("RegisterHit", true) end
    if NetModule then atk = NetModule:FindFirstChild("RE/RegisterAttack") end
end)

humanoid, animator = nil, nil
loaded = {}
currentTrack = nil

function stopAnim()
    if currentTrack then
        pcall(function() currentTrack:Stop() end)
        currentTrack = nil
    end
end

function setup(char)
    stopAnim()
    loaded = {}
    humanoid = char:WaitForChild("Humanoid")
    animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)
    humanoid.Died:Connect(stopAnim)
end

if P.Character then setup(P.Character) end
P.CharacterAdded:Connect(setup)

function getTrack(id)
    if loaded[id] then return loaded[id] end
    local anim = Instance.new("Animation")
    anim.AnimationId = id
    local track = animator:LoadAnimation(anim)
    track.Priority = Enum.AnimationPriority.Action4
    track.Looped = true
    loaded[id] = track
    return track
end

function getTargets(root, dist)
    local t = {}
    local enemies = workspace:FindFirstChild("Enemies")
    if enemies then
        for _, m in ipairs(enemies:GetChildren()) do
            local hrp = m:FindFirstChild("HumanoidRootPart")
            local hum = m:FindFirstChild("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local d = (hrp.Position - root.Position).Magnitude
                if d <= dist then
                    t[#t+1] = {m, hrp}
                end
            end
        end
    end
    local sbFolder = workspace:FindFirstChild("SeaBeasts")
    if sbFolder then
        for _, sb in ipairs(sbFolder:GetChildren()) do
            local sbHum = sb:FindFirstChild("Humanoid") or sb:FindFirstChild("Health")
            local sbAlive = sbHum and ((sbHum:IsA("Humanoid") and sbHum.Health > 0) or (sbHum:IsA("ValueBase") and sbHum.Value > 0))
            local sbRoot = sb:FindFirstChild("HumanoidRootPart") or sb.PrimaryPart or sb:FindFirstChildWhichIsA("BasePart")
            if sbAlive and sbRoot then
                local d = (sbRoot.Position - root.Position).Magnitude
                if d <= dist then
                    t[#t+1] = {sb, sbRoot}
                end
            end
        end
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= P and plr.Character then
            local okTeam = not (_G.Config.TeamCheck and plr.Team ~= nil and plr.Team == LocalPlayer.Team)
            local okSZ = not (_G.Config.SafeZoneCheck and IsInSafeZone(plr))
            local okPVP = not (_G.Config.PVPCheck and not GetTrueStatus(plr))
            if okTeam and okSZ and okPVP then
                local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                local hum = plr.Character:FindFirstChild("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local d = (hrp.Position - root.Position).Magnitude
                    if d <= dist then
                        t[#t+1] = {plr.Character, hrp}
                    end
                end
            end
        end
    end
    return t
end

function play(tool)
    if not tool or not humanoid or not C or not WeaponData then return end
    local weaponName = C:GetWeaponName(tool)
    local data = WeaponData[weaponName] or WeaponData[string.lower(weaponName)]
    if not data or data.Type == "Gun" then return end
    if not (data and data.Moveset and data.Moveset.Basic) then return end

    local moves = data.Moveset.Basic
    local index = math.clamp(3, 1, #moves)
    local animData = moves[index]
    if not animData then return end

    local track = getTrack(animData.AnimationId)
    if not track then return end

    if currentTrack ~= track then
        stopAnim()
        currentTrack = track
    end

    track.TimePosition = 0
    track:Play(0.25, 1, 0.02)
end

lastAttack2 = 0
task.spawn(function()
    while task.wait() do
        if not _G.FastV2 or not _G.Config.FastM1 then
            stopAnim()
            continue
        end
        if not hit or not atk or not C or not WeaponData then
            task.wait(2)
            continue
        end
        if tick() - lastAttack2 < (_G.Config.FastM1_Delay or 0) then continue end

        pcall(function()
            local char = P.Character
            if not (char and humanoid and humanoid.Health > 0) then
                stopAnim()
                return
            end

            local root = char:FindFirstChild("HumanoidRootPart")
            local tool = char:FindFirstChildOfClass("Tool")
            if not (root and tool) then
                stopAnim()
                return
            end

            local weaponName = C:GetWeaponName(tool)
            local data = WeaponData[weaponName] or WeaponData[string.lower(weaponName)]
            if not data or data.Type == "Gun" or data.Type == "Blox Fruit" then
                stopAnim()
                return
            end

            local targets = getTargets(root, _G.Config.FastAttack_Range or 200)
            if #targets > 0 then
                atk:FireServer()
                hit:FireServer(root, targets, nil, nil, tostring(os.clock()))
                play(tool)
                lastAttack2 = tick()
            else
                stopAnim()
            end
        end)
    end
end)

-- AUTO SHOOT GUN (BỌC AN TOÀN CHO UNIVERSAL)
_G.Shoot = true
Player = Players.LocalPlayer
VirtualInputManager = game:GetService("VirtualInputManager")

Remotes = RS:FindFirstChild("Remotes")
Net = Modules and Modules:FindFirstChild("Net")
RE_ShootGunEvent = Net and Net:FindFirstChild("RE/ShootGunEvent")
GunValidator = Remotes and Remotes:FindFirstChild("Validator2")

SUCCESS_SHOOT, SHOOT_FUNCTION = pcall(function()
    return getupvalue(require(RS.Controllers.CombatController).Attack, 9)
end)

FastAttack = {
    ShootDebounce = 0,
    ShootsPerTarget = {
        ["Dual Flintlock"] = 2
    },
    SpecialShoots = {
        ["Skull Guitar"] = "TAP",
        ["Bazooka"] = "Position",
        ["Cannon"] = "Position",
        ["Dragonstorm"] = "Overheat"
    },
    Overheat = {
        ["Dragonstorm"] = {
            MaxOverheat = 3,
            Cooldown = 0,
            TotalOverheat = 0,
            Distance = 350,
            Shooting = false
        }
    }
}

function FastAttack:GetValidator2()
    if not SHOOT_FUNCTION then return 0,0 end

    local v1 = getupvalue(SHOOT_FUNCTION,15)
    local v2 = getupvalue(SHOOT_FUNCTION,13)
    local v3 = getupvalue(SHOOT_FUNCTION,16)
    local v4 = getupvalue(SHOOT_FUNCTION,17)
    local v5 = getupvalue(SHOOT_FUNCTION,14)
    local v6 = getupvalue(SHOOT_FUNCTION,12)
    local v7 = getupvalue(SHOOT_FUNCTION,18)

    local v8 = v6 * v2
    local v9 = (v5 * v2 + v6 * v1) % v3

    v9 = (v9 * v3 + v8) % v4
    v5 = math.floor(v9 / v3)
    v6 = v9 - v5 * v3
    v7 = v7 + 1

    setupvalue(SHOOT_FUNCTION,15,v1)
    setupvalue(SHOOT_FUNCTION,13,v2)
    setupvalue(SHOOT_FUNCTION,16,v3)
    setupvalue(SHOOT_FUNCTION,17,v4)
    setupvalue(SHOOT_FUNCTION,14,v5)
    setupvalue(SHOOT_FUNCTION,12,v6)
    setupvalue(SHOOT_FUNCTION,18,v7)

    return math.floor(v9 / v4 * 16777215), v7
end

function IsAlive(char)
    local hum = char and char:FindFirstChild("Humanoid")
    return hum and hum.Health > 0
end

function GetClosestEnemy(range)
    local char = Player.Character
    if not char then return nil, nil end

    local pos = char:GetPivot().Position
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies then return nil, nil end

    local closest, dist = nil, range
    local closestPart = nil

    for _,v in pairs(enemies:GetChildren()) do
        if IsAlive(v) then
            local root = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart
            if root then
                local mag = (root.Position - pos).Magnitude
                if mag < dist then
                    dist = mag
                    closest = v
                    closestPart = root
                end
            end
        end
    end

    return closest, closestPart
end

function GetEnemiesInRange(range)
    local char = Player.Character
    if not char then return {} end

    local pos = char:GetPivot().Position
    local hits = {}

    local enemies = workspace:FindFirstChild("Enemies")
    if enemies then
        for _, enemy in pairs(enemies:GetChildren()) do
            if IsAlive(enemy) then
                local root = enemy:FindFirstChild("HumanoidRootPart") or enemy.PrimaryPart
                if root and (root.Position - pos).Magnitude <= range then
                    table.insert(hits, root)
                end
            end
        end
    end

    local sbFolder = workspace:FindFirstChild("SeaBeasts")
    if sbFolder then
        for _, sb in pairs(sbFolder:GetChildren()) do
            local sbHum = sb:FindFirstChild("Humanoid") or sb:FindFirstChild("Health")
            local sbAlive = sbHum and ((sbHum:IsA("Humanoid") and sbHum.Health > 0) or (sbHum:IsA("ValueBase") and sbHum.Value > 0))
            local root = sb:FindFirstChild("HumanoidRootPart") or sb.PrimaryPart or sb:FindFirstChildWhichIsA("BasePart")
            if sbAlive and root and (root.Position - pos).Magnitude <= range then
                table.insert(hits, root)
            end
        end
    end

    return hits
end

function HandleOverheat(equipped, gunName)
    if not GunValidator or not RE_ShootGunEvent then return end
    local data = FastAttack.Overheat[gunName]
    if not data or data.Shooting then return end

    local target, targetPart = GetClosestEnemy(data.Distance or 100)
    if not target then return end

    data.Shooting = true
    while equipped and equipped.Parent == Player.Character and data.TotalOverheat < data.MaxOverheat do
        target, targetPart = GetClosestEnemy(data.Distance or 100)
        if target and targetPart and IsAlive(target) then
            equipped:SetAttribute("LocalTotalShots", (equipped:GetAttribute("LocalTotalShots") or 0) + 1)
            GunValidator:FireServer(FastAttack:GetValidator2())
            RE_ShootGunEvent:FireServer(targetPart.Position, {targetPart})
            data.TotalOverheat = data.TotalOverheat + 1
            task.wait(data.Cooldown)
        else
            break
        end
    end
    while data.TotalOverheat > 0 do
        data.TotalOverheat = math.clamp(data.TotalOverheat - task.wait(), 0, data.MaxOverheat)
    end

    data.Shooting = false
end

function HandleNormalShoot(equipped)
    if not GunValidator or not RE_ShootGunEvent then return end
    local hits = {}
    if _G.Config.GunMultiTarget then
        local myRoot = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and hrp then
                    local okTeam = not (_G.Config.TeamCheck and p.Team ~= nil and p.Team == LocalPlayer.Team)
                    local okSZ = not (_G.Config.SafeZoneCheck and IsInSafeZone(p))
                    local okPVP = not (_G.Config.PVPCheck and not GetTrueStatus(p))
                    if okTeam and okSZ and okPVP and (not myRoot or (myRoot.Position - hrp.Position).Magnitude <= 350) then
                        table.insert(hits, hrp)
                    end
                end
            end
        end
        for _, npcHit in ipairs(GetEnemiesInRange(350)) do
            table.insert(hits, npcHit)
        end
    else
        hits = GetEnemiesInRange(120)
    end
    if #hits == 0 then return end

    local targetPos = hits[1].Position

    equipped:SetAttribute("LocalTotalShots", (equipped:GetAttribute("LocalTotalShots") or 0) + 1)
    GunValidator:FireServer(FastAttack:GetValidator2())
    local shots = FastAttack.ShootsPerTarget[equipped.Name] or 1
    for i = 1, shots do
        RE_ShootGunEvent:FireServer(targetPos, hits)
        if i < shots then task.wait(0.05) end
    end
end

function HandlePositionShoot(equipped, shootType)
    if not GunValidator or not RE_ShootGunEvent then return end
    local target, targetPart = GetClosestEnemy(200)
    if not target then return end

    equipped:SetAttribute("LocalTotalShots", (equipped:GetAttribute("LocalTotalShots") or 0) + 1)
    GunValidator:FireServer(FastAttack:GetValidator2())

    if shootType == "TAP" and equipped:FindFirstChild("RemoteEvent") then
        equipped.RemoteEvent:FireServer("TAP", targetPart.Position)
    else
        RE_ShootGunEvent:FireServer(targetPart.Position)
    end
end

function HandleGunShoot(equipped)
    if not equipped.Enabled then return end

    local shootType = FastAttack.SpecialShoots[equipped.Name] or "Normal"

    if shootType == "Overheat" then
        HandleOverheat(equipped, equipped.Name)
    elseif shootType == "Normal" then
        HandleNormalShoot(equipped)
    elseif shootType == "Position" or (shootType == "TAP" and equipped:FindFirstChild("RemoteEvent")) then
        HandlePositionShoot(equipped, shootType)
    end
end

RunService.Heartbeat:Connect(function()
    if not _G.Shoot or not isBloxFruits() then return end

    local char = Player.Character
    if not IsAlive(char) then return end

    local tool = char:FindFirstChildOfClass("Tool")
    if not tool or tool.ToolTip ~= "Gun" then return end
    local cooldownValue = tool:FindFirstChild("Cooldown")
    if not cooldownValue then return end

    local currentCooldown = cooldownValue.Value
    if tick() - FastAttack.ShootDebounce < currentCooldown then return end

    if SUCCESS_SHOOT and SHOOT_FUNCTION and RE_ShootGunEvent then
        HandleGunShoot(tool)
        FastAttack.ShootDebounce = tick()
    else
        local target, targetPart = GetClosestEnemy(1000)
        if target and targetPart then
            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
            task.wait(0.05)
            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
            FastAttack.ShootDebounce = tick()
        end
    end
end)

RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")

    if isBloxFruits() then
        pcall(function()
            local waterPlane = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("WaterBase-Plane")
            if waterPlane then
                waterPlane.Size = _G.Config.WalkOnWater and Vector3.new(1000, 112, 1000) or Vector3.new(1000, 80, 1000)
            end
        end)
    end

    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    if _G.Config.SilentAim then
        if FOVCircle then
            FOVCircle.Position = screenCenter
            FOVCircle.Radius = _G.Config.FOV_Radius
            FOVCircle.Visible = not _G.Config.SilentAim_Nearest
        end

        local nowSA = os.clock()
        if nowSA - (_G._LastSATargetScan or 0) >= 0.04 or not SilentAimTarget or not SilentAimTarget.Parent then
            _G._LastSATargetScan = nowSA
            SilentAimTarget = GetClosestTargetForAim()
        end

        if SilentAimTarget then
            local velocity = SilentAimTarget.AssemblyLinearVelocity or Vector3.zero
            SAPredictedPos = SilentAimTarget.Position + (Vector3.new(velocity.X, 0, velocity.Z) * _G.Config.SilentAim_Prediction)

            local rgb = GetRGB()
            if FOVCircle then FOVCircle.Color = rgb end
            if TracerLine then
                local targetPos, targetOnScreen = Camera:WorldToViewportPoint(SAPredictedPos)

                if targetOnScreen then
                    local startX, startY
                    if hrp then
                        local myPos, myOnScreen = Camera:WorldToViewportPoint(hrp.Position)
                        startX = myOnScreen and myPos.X or screenCenter.X
                        startY = myOnScreen and myPos.Y or Camera.ViewportSize.Y
                    else
                        startX = screenCenter.X; startY = Camera.ViewportSize.Y
                    end
                    TracerLine.From = Vector2.new(startX, startY)
                    TracerLine.To = Vector2.new(targetPos.X, targetPos.Y)
                    TracerLine.Color = rgb
                    TracerLine.Visible = true
                else
                    TracerLine.Visible = false
                end
            end
        else
            if FOVCircle then FOVCircle.Color = Color3.fromRGB(255, 255, 255) end
            if TracerLine then TracerLine.Visible = false end
        end
    else
        SilentAimTarget = nil
        if FOVCircle then FOVCircle.Visible = false end
        if TracerLine then TracerLine.Visible = false end
    end
end)

ContextActionService = game:GetService("ContextActionService")
_G.RestoreAntiStun = function()
    local c = LocalPlayer.Character
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if hum then
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        end)
    end
end

function ApplyAntiStun()
    if not _G.Config.AntiStun then return end
    local c = LocalPlayer.Character
    if not c then return end
    pcall(function() ContextActionService:UnbindAction("AttributeCounterDisableMovement") end)
    local hum = c:FindFirstChildOfClass("Humanoid")
    local hrp = c:FindFirstChild("HumanoidRootPart")

    local stun = c:FindFirstChild("Stun")
    local wasStunned = false
    if stun and stun:IsA("ValueBase") and stun.Value > 0 then
        stun.Value = 0
        wasStunned = true
    end
    local busy = c:FindFirstChild("Busy")
    if busy and busy:IsA("ValueBase") and busy.Value == true then
        busy.Value = false
    end
    local stunObjs = c:FindFirstChild("StunObjects")
    if stunObjs then
        wasStunned = true
        pcall(function() stunObjs:Destroy() end)
    end
    local dm = c:FindFirstChild("DisableMovement")
    if dm then
        wasStunned = true
        pcall(function() dm:Destroy() end)
    end
    pcall(function()
        if c:GetAttribute("DisableMovement") and c:GetAttribute("DisableMovement") > 0 then
            c:SetAttribute("DisableMovement", 0)
            wasStunned = true
        end
        if c:GetAttribute("NoDashing") then c:SetAttribute("NoDashing", nil) end
        if c:GetAttribute("FORCED_WALKING_STATE") and c:GetAttribute("FORCED_WALKING_STATE") > 0 then
            c:SetAttribute("FORCED_WALKING_STATE", 0)
        end
    end)
    if hrp then
        if hrp.Anchored then hrp.Anchored = false end
        if wasStunned then
            for _, m in ipairs(hrp:GetChildren()) do
                if m.Name ~= "AntiFallVelocity" and (m:IsA("BodyPosition") or m:IsA("BodyVelocity") or m:IsA("BodyGyro") or m:IsA("AlignPosition") or m:IsA("LinearVelocity")) then
                    pcall(function() m:Destroy() end)
                end
            end
        end
    end
    if hum then
        if hum.PlatformStand then hum.PlatformStand = false end
        if hum.Sit then hum.Sit = false end
        if not hum.AutoRotate then hum.AutoRotate = true end
        if hum.WalkSpeed < 16 then
            hum.WalkSpeed = _G.WalkSpeedEnabled and _G.WalkSpeed or 16
        end
        if hum.JumpPower < 50 then
            hum.JumpPower = _G.JumpPowerEnabled and _G.JumpPower or 50
        end
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            local st = hum:GetState()
            if st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.Physics then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end
end
RunService.Stepped:Connect(ApplyAntiStun)
RunService.RenderStepped:Connect(ApplyAntiStun)

RunService.Heartbeat:Connect(function(dt)
    ApplyAntiStun()

    if _G.Config.SafeMode and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hum and hrp and hum.Health > 0 then
            local hpPct = hum.Health / hum.MaxHealth

            if hpPct <= 0.35 and not _G.IsFleeing then
                _G.IsFleeing = true
            end

            if _G.IsFleeing then
                if currentTween then currentTween:Cancel() end
                if not noclipConnection then toggleNoclip(true) end
                
                hrp.CFrame = hrp.CFrame + Vector3.new(0, 300 * dt, 0)
                
                if hpPct > 0.65 then
                    _G.IsFleeing = false
                    if noclipConnection and not UI.isFarming then toggleNoclip(false) end
                end
            end
        end
    else
        _G.IsFleeing = false
    end

    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if myRoot then
        if _G.Config.AutoDrop and not _G.Config.SafeMode then
            if myRoot.Position.Y > 40000 and not _G.IsFleeing then
                _G.IsForcedDropping = true
            end
        end

        if _G.IsForcedDropping then
            if currentTween then currentTween:Cancel() end
            if not noclipConnection then toggleNoclip(true) end

            myRoot.CFrame = myRoot.CFrame - Vector3.new(0, 50000 * dt, 0)
            if myRoot.Position.Y <= 150 then
                myRoot.CFrame = CFrame.new(myRoot.Position.X, 150, myRoot.Position.Z)
                _G.IsForcedDropping = false
                if noclipConnection and not UI.isFarming then toggleNoclip(false) end
            end
        end
    end

    local nowClock = os.clock()
    local rgb = GetRGB()
    if nowClock - (_G._LastGradTick or 0) >= 0.05 then
        _G._LastGradTick = nowClock
        local shift = tick() * 0.15
        local seqOn = GetMovingColorSequence(Palettes.On, shift)
        local seqOff = GetMovingColorSequence(Palettes.Off, shift)
        local seqText = GetMovingColorSequence(Palettes.Text, shift * 1.5)
        local seqBorder = GetMovingColorSequence(Palettes.Border, shift * 1.8)

        for _, grad in ipairs(UIGradientList) do if grad and grad.Parent then grad.Color = seqBorder end end
        for _, grad in ipairs(TextGradientList) do if grad and grad.Parent and not grad:GetAttribute("CustomOnColor") then grad.Color = seqText end end
        for _, grad in ipairs(BtnGradientList) do if grad and grad.Parent then if grad.Parent:GetAttribute("IsOn") then grad.Color = seqOn else grad.Color = seqOff end end end
    end

    local hasLowHPEnemy = false
    if _G.Config.Hitbox_P and _G.Config.LowHP_KS and myRoot then
        for _, p in Players:GetPlayers() do
            if p == LocalPlayer then continue end
            if _G.Config.TeamCheck and p.Team ~= nil and p.Team == LocalPlayer.Team then continue end
            local char = p.Character local hum = char and char:FindFirstChild("Humanoid") local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if char and hum and hrp and hum.Health > 0 then
                local dist = (hrp.Position - myRoot.Position).Magnitude
                if dist <= 2000 and (hum.Health / hum.MaxHealth) <= 0.3 then hasLowHPEnemy = true; break end
            end
        end
    end

    for _,p in Players:GetPlayers()do
        if p==LocalPlayer then continue end
        local char=p.Character local hrp=char and char:FindFirstChild("HumanoidRootPart") local hum=char and char:FindFirstChild("Humanoid")
        local isTeammate = (_G.Config.TeamCheck and p.Team ~= nil and p.Team == LocalPlayer.Team)

        if not char or not hrp or not hum or hum.Health<=0 or isTeammate then
            CleanupHitboxAttributes(hrp); CleanupESP(p.Name); continue
        end

        local inSafeZone = (_G.Config.SafeZoneCheck and IsInSafeZone(p))

        local hp_percent = hum.Health / hum.MaxHealth
        local dist = myRoot and (hrp.Position - myRoot.Position).Magnitude or math.huge
        local hitboxShouldEnable = false

        if _G.Config.Hitbox_P and not inSafeZone then
            if _G.Config.LowHP_KS then
                if hasLowHPEnemy then if hp_percent <= 0.3 then hitboxShouldEnable = true end else if dist <= 2000 then hitboxShouldEnable = true end end
            else hitboxShouldEnable = true end
        end

        if hitboxShouldEnable then
            local valid = true
            if _G.Config.Hitbox_WallCheck then
                local rp = RaycastParams.new(); rp.FilterDescendantsInstances = {LocalPlayer.Character}; rp.FilterType = Enum.RaycastFilterType.Exclude
                local rr = Workspace:Raycast(Camera.CFrame.Position, (hrp.Position - Camera.CFrame.Position), rp)
                if rr and rr.Instance and not rr.Instance:IsDescendantOf(char) then valid = false end
            end

            if valid then
                if not hrp:GetAttribute("ArisHitboxActive") then
                    if typeof(hrp:GetAttribute("ArisOrigSize")) ~= "Vector3" then
                        hrp:SetAttribute("ArisOrigSize", hrp.Size)
                        hrp:SetAttribute("ArisOrigTransparency", hrp.Transparency)
                        hrp:SetAttribute("ArisOrigCanCollide", hrp.CanCollide)
                    end
                end
                local targetSize = Vector3.new(_G.Config.HitboxSize, _G.Config.HitboxSize, _G.Config.HitboxSize)
                if hrp.Size ~= targetSize then hrp.Size = targetSize end
                if hrp.Transparency ~= 0.6 then hrp.Transparency = 0.6 end
                if hrp.CanCollide ~= false then hrp.CanCollide = false end
                hrp:SetAttribute("ArisHitboxActive", true)
            else CleanupHitboxAttributes(hrp) end
        else CleanupHitboxAttributes(hrp) end

        local hl = char:FindFirstChild("ArisHL")
        if _G.Config.ESP_Chams_P then
            if not hl then hl = Instance.new("Highlight", char); hl.Name = "ArisHL" end hl.FillColor = rgb; hl.Enabled = true
        else if hl then hl:Destroy() end end

        local hbBox = hrp:FindFirstChild("ArisHitboxBox")
        if hrp:GetAttribute("ArisHitboxActive") and _G.Config.Hitbox_Box then
            if not hbBox then hbBox = Instance.new("SelectionBox", hrp); hbBox.Name = "ArisHitboxBox"; hbBox.Adornee = hrp end hbBox.SurfaceColor3 = rgb
        else if hbBox then hbBox:Destroy() end end

        if _G.Config.ESP_Name_P or _G.Config.ESP_Health_P or _G.Config.ESP_Distance_P or _G.Config.ESP_Box_P or _G.Config.ESP_PVP or _G.Config.ESP_Icons_P then
            if not UI.ESP_Store[p.Name] then
                local boxBill = Instance.new("BillboardGui", ScreenGui); boxBill.Size = UDim2.new(4.2,0,5.8,0); boxBill.AlwaysOnTop = true
                local outF = Instance.new("Frame", boxBill); outF.Size = UDim2.new(1,0,1,0); outF.BackgroundTransparency = 1
                Instance.new("UICorner", outF).CornerRadius = UDim.new(0, 16)
                local outS = Instance.new("UIStroke", outF); outS.Thickness = 2.5; outS.Color = Color3.new(1,1,1)
                local grad = Instance.new("UIGradient", outS)
                grad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 230, 255)), ColorSequenceKeypoint.new(0.35, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 0, 0)), ColorSequenceKeypoint.new(0.65, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 50, 200)) })
                local cDot = Instance.new("Frame", boxBill); cDot.Size = UDim2.new(0,4,0,4); cDot.Position = UDim2.new(0.5,-2,0.5,-2); cDot.BackgroundColor3 = Color3.fromRGB(0,230,255); cDot.BorderSizePixel=0; Instance.new("UICorner", cDot).CornerRadius = UDim.new(1,0)
                local hLine = Instance.new("Frame", boxBill); hLine.Size = UDim2.new(0.5,0,0,1); hLine.Position = UDim2.new(0.25,0,0.5,0); hLine.BackgroundColor3 = Color3.new(1,1,1); hLine.BackgroundTransparency = 0.5; hLine.BorderSizePixel=0
                local vLine = Instance.new("Frame", boxBill); vLine.Size = UDim2.new(0,1,0.5,0); vLine.Position = UDim2.new(0.5,0,0.25,0); vLine.BackgroundColor3 = Color3.new(1,1,1); vLine.BackgroundTransparency = 0.5; vLine.BorderSizePixel=0

                local textB = Instance.new("BillboardGui", ScreenGui); textB.Size = UDim2.new(0,200,0,86); textB.StudsOffset = Vector3.new(0,4.0,0); textB.AlwaysOnTop = true
                local txt = Instance.new("TextLabel", textB); txt.Size = UDim2.new(1,0,0,58); txt.BackgroundTransparency = 1; txt.Font = Enum.Font.GothamBold; txt.TextSize = 12
                txt.TextStrokeTransparency = 0; txt.TextStrokeColor3 = Color3.new(0, 0, 0)
                txt.RichText = true

                local iconBar = Instance.new("Frame", textB)
                iconBar.Size = UDim2.new(0, 108, 0, 24)
                iconBar.Position = UDim2.new(0.5, -54, 0, 60)
                iconBar.BackgroundTransparency = 1
                local iconLayout = Instance.new("UIListLayout", iconBar)
                iconLayout.FillDirection = Enum.FillDirection.Horizontal
                iconLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                iconLayout.Padding = UDim.new(0, 4)

                local slotImgs = {}
                for _, slotKey in ipairs({"M", "B", "S", "G"}) do
                    local bg = Instance.new("Frame", iconBar)
                    bg.Size = UDim2.new(0, 24, 0, 24)
                    bg.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
                    bg.BackgroundTransparency = 0.3
                    bg.Visible = false
                    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 5)
                    local st = Instance.new("UIStroke", bg)
                    st.Thickness = 1
                    st.Color = Color3.fromRGB(0, 230, 255)
                    local img = Instance.new("ImageLabel", bg)
                    img.Size = UDim2.new(1, -2, 1, -2)
                    img.Position = UDim2.new(0, 1, 0, 1)
                    img.BackgroundTransparency = 1
                    img.ScaleType = Enum.ScaleType.Fit
                    slotImgs[slotKey] = { Frame = bg, Img = img }
                end

                UI.ESP_Store[p.Name]={BoxBill=boxBill, Grad=grad, TextBill=textB, Text=txt, IconBar=iconBar, SlotImgs=slotImgs, LastIconCheck=0}
            end
            local s=UI.ESP_Store[p.Name]
            s.BoxBill.Adornee = hrp; s.TextBill.Adornee = char:FindFirstChild("Head") or hrp
            local isHitboxActive = hrp:GetAttribute("ArisHitboxActive") == true
            s.BoxBill.Enabled = _G.Config.ESP_Box_P or (isHitboxActive and _G.Config.ESP_2D_Hitbox)
            if s.Grad then s.Grad.Rotation = (tick() * 150) % 360 end
            if isHitboxActive and _G.Config.ESP_2D_Hitbox then s.BoxBill.Size = UDim2.new(_G.Config.HitboxSize, 0, _G.Config.HitboxSize, 0) else s.BoxBill.Size = UDim2.new(4.2, 0, 5.8, 0) end

            local espLines = {}
            if _G.Config.ESP_Name_P then table.insert(espLines, p.Name) end
            if _G.Config.ESP_Health_P then table.insert(espLines, "HP: "..math.floor(hum.Health)) end
            if _G.Config.ESP_Distance_P and (dist ~= math.huge) then table.insert(espLines, "Dist: "..math.floor(dist).."m") end
            if _G.Config.ESP_PVP then
                if GetTrueStatus(p) then
                    table.insert(espLines, "Status: <font color='#00A2FF'>PVP ON</font>")
                else
                    table.insert(espLines, "Status: <font color='#A0A0A0'>PVP OFF</font>")
                end
            end
            s.Text.Text = table.concat(espLines, "\n")
            s.Text.TextColor3 = GetHealthColor(hp_percent)
            if s.IconBar and s.SlotImgs then
                s.IconBar.Visible = _G.Config.ESP_Icons_P == true
                if _G.Config.ESP_Icons_P and tick() - (s.LastIconCheck or 0) >= 0.6 then
                    s.LastIconCheck = tick()
                    local icons = GetPlayerSlotIcons(p)
                    for _, slotKey in ipairs({"M", "B", "S", "G"}) do
                        local slotUI = s.SlotImgs[slotKey]
                        local ic = icons[slotKey]
                        if slotUI then
                            if ic and ic.Image then
                                slotUI.Frame.Visible = true
                                slotUI.Img.Image = ic.Image
                                slotUI.Img.ImageRectSize = ic.ImageRectSize or Vector2.zero
                                slotUI.Img.ImageRectOffset = ic.ImageRectOffset or Vector2.zero
                            else
                                slotUI.Frame.Visible = false
                            end
                        end
                    end
                end
            end
            s.TextBill.Enabled = (_G.Config.ESP_Name_P or _G.Config.ESP_Health_P or _G.Config.ESP_Distance_P or _G.Config.ESP_PVP or _G.Config.ESP_Icons_P)
        else CleanupESP(p.Name) end
    end

    local anyNPCFeature = (_G.Config.Hitbox_NPC or _G.Config.ESP_NPC_Name or _G.Config.ESP_NPC_Box or _G.Config.ESP_NPC_Chams)
    if anyNPCFeature then
        if nowClock - (_G._LastNPCTick or 0) >= 0.08 then
            _G._LastNPCTick = nowClock
            _G._CleanedNPCsOnce = false
    for obj in pairs(CachedNPCs) do
        if not obj.Parent then CachedNPCs[obj] = nil; CleanupNPC(obj); continue end
        local hum = obj:FindFirstChild("Humanoid") local hrp = obj:FindFirstChild("HumanoidRootPart")
        if hum and hrp and hum.Health > 0 then
            local distToNPC = myRoot and (hrp.Position - myRoot.Position).Magnitude or math.huge
            if distToNPC > MAX_NPC_RENDER_DISTANCE then
                CleanupNPC(obj)
                continue
            end

            if _G.Config.Hitbox_NPC then
                if not hrp:GetAttribute("ArisHitboxActiveNPC") then
                    if typeof(hrp:GetAttribute("ArisOrigSizeNPC")) ~= "Vector3" then
                        hrp:SetAttribute("ArisOrigSizeNPC", hrp.Size)
                        hrp:SetAttribute("ArisOrigTransparencyNPC", hrp.Transparency)
                        hrp:SetAttribute("ArisOrigCanCollideNPC", hrp.CanCollide)
                    end
                end
                local targetSizeNPC = Vector3.new(_G.Config.HitboxSize_NPC, _G.Config.HitboxSize_NPC, _G.Config.HitboxSize_NPC)
                if hrp.Size ~= targetSizeNPC then hrp.Size = targetSizeNPC end
                if hrp.Transparency ~= 0.6 then hrp.Transparency = 0.6 end
                if hrp.CanCollide ~= false then hrp.CanCollide = false end
                hrp:SetAttribute("ArisHitboxActiveNPC", true)
            else CleanupHitboxAttributesNPC(hrp) end

            local hbBoxNPC = hrp:FindFirstChild("ArisHitboxBoxNPC")
            if hrp:GetAttribute("ArisHitboxActiveNPC") and _G.Config.Hitbox_Box_NPC then
                if not hbBoxNPC then hbBoxNPC = Instance.new("SelectionBox", hrp); hbBoxNPC.Name = "ArisHitboxBoxNPC"; hbBoxNPC.Adornee = hrp end hbBoxNPC.SurfaceColor3 = rgb
            else if hbBoxNPC then hbBoxNPC:Destroy() end end

            local hlNPC = obj:FindFirstChild("ArisHL_NPC")
            if _G.Config.ESP_NPC_Chams then
                if not hlNPC then hlNPC = Instance.new("Highlight", obj); hlNPC.Name = "ArisHL_NPC" end hlNPC.FillColor = rgb; hlNPC.Enabled = true
            else if hlNPC then hlNPC:Destroy() end end

            if _G.Config.ESP_NPC_Name or _G.Config.ESP_NPC_Box then
                if not NPC_Store[obj] then
                    local textB = Instance.new("BillboardGui", ScreenGui); textB.Size = UDim2.new(0, 200, 0, 60); textB.StudsOffset = Vector3.new(0, 3.5, 0); textB.AlwaysOnTop = true
                    local txt = Instance.new("TextLabel", textB); txt.Size = UDim2.new(1, 0, 1, 0); txt.BackgroundTransparency = 1; txt.Font = Enum.Font.GothamBold; txt.TextSize = 12 txt.TextStrokeTransparency = 0; txt.TextStrokeColor3 = Color3.new(0, 0, 0)
                    local boxBill = Instance.new("BillboardGui", ScreenGui); boxBill.Size = UDim2.new(4,0,5.5,0); boxBill.AlwaysOnTop = true
                    local outF = Instance.new("Frame", boxBill); outF.Size = UDim2.new(1,0,1,0); outF.BackgroundTransparency = 1 Instance.new("UICorner", outF).CornerRadius = UDim.new(0, 6)
                    local inS = Instance.new("UIStroke", outF); inS.Thickness = 1.5; inS.Color = Color3.new(1,1,1)
                    NPC_Store[obj] = {Bill = textB, Text = txt, BoxBill = boxBill, InStroke = inS}
                end
                local ns = NPC_Store[obj]
                ns.Bill.Adornee = obj:FindFirstChild("Head") or hrp
                ns.Text.Text = "NPC: " .. obj.Name .. "\nHP: " .. math.floor(hum.Health)
                ns.Text.TextColor3 = rgb
                ns.Bill.Enabled = _G.Config.ESP_NPC_Name

                local isHitboxActiveNPC = hrp:GetAttribute("ArisHitboxActiveNPC") == true
                ns.BoxBill.Adornee = hrp
                ns.InStroke.Color = rgb
                ns.BoxBill.Enabled = _G.Config.ESP_NPC_Box or (isHitboxActiveNPC and _G.Config.ESP_2D_Hitbox)

                if isHitboxActiveNPC and _G.Config.ESP_2D_Hitbox then ns.BoxBill.Size = UDim2.new(_G.Config.HitboxSize_NPC, 0, _G.Config.HitboxSize_NPC, 0) else ns.BoxBill.Size = UDim2.new(4, 0, 5.5, 0) end
            else
                if NPC_Store[obj] then if NPC_Store[obj].Bill then NPC_Store[obj].Bill:Destroy() end if NPC_Store[obj].BoxBill then NPC_Store[obj].BoxBill:Destroy() end NPC_Store[obj] = nil end
            end
        else CleanupNPC(obj) end
    end
        end
    elseif not _G._CleanedNPCsOnce then
        _G._CleanedNPCsOnce = true
        for obj in pairs(CachedNPCs) do CleanupNPC(obj) end
    end

    for fruitObj, fData in pairs(Fruit_Store) do
        if not fruitObj or not fruitObj.Parent or not fData.Handle or not fData.Handle.Parent then
            CleanupFruitESP(fruitObj)
        else
            local showFruit = _G.Config.ESP_Fruit == true
            fData.Bill.Enabled = showFruit
            if fData.HL then fData.HL.Enabled = showFruit end
            if showFruit then
                local distF = myRoot and math.floor((fData.Handle.Position - myRoot.Position).Magnitude) or 0
                local fName = fData.FruitName or ResolveFruitDisplayName(fruitObj)
                local iName = fData.IslandName or ResolveFruitIslandName(fData.Handle.Position)
                fData.Text.Text = string.format("🍎 %s\n🏝️ %s | %dm", fName, iName, distF)
                fData.Text.TextColor3 = rgb
            end
        end
    end
end)

Players.PlayerRemoving:Connect(function(p) CleanupESP(p.Name) end)
