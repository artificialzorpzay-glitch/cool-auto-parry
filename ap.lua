local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

local lp = Players.LocalPlayer
local ws = game.Workspace
local pg = lp:WaitForChild("PlayerGui")

local function pop()
    local s = Instance.new("Sound")
    s.SoundId = "rbxassetid://9120161514"
    s.Volume = 0.5
    s.Parent = SoundService
    return s
end

local gui = Instance.new("ScreenGui")
gui.Name = ""
gui.ResetOnSpawn = false
gui.Parent = pg

local f = Instance.new("Frame")
f.Size = UDim2.new(0, 180, 0, 130)
f.Position = UDim2.new(0.5, -90, 0.3, 0)
f.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
f.BorderSizePixel = 0
f.Active = true
f.Draggable = true
f.Parent = gui

local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, 6)
c.Parent = f

local st = Instance.new("UIStroke")
st.Color = Color3.fromRGB(50, 50, 60)
st.Thickness = 1
st.Parent = f

local tit = Instance.new("TextLabel")
tit.Size = UDim2.new(1, 0, 0, 24)
tit.BackgroundTransparency = 1
tit.Text = ""
tit.TextColor3 = Color3.fromRGB(240, 240, 245)
tit.Font = Enum.Font.GothamBold
tit.TextSize = 12
tit.Parent = f

local con = Instance.new("TextBox")
con.Size = UDim2.new(1, -12, 0, 22)
con.Position = UDim2.new(0, 6, 1, -28)
con.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
con.TextColor3 = Color3.fromRGB(180, 180, 190)
con.Font = Enum.Font.Code
con.TextSize = 9
con.Text = ""
con.TextXAlignment = Enum.TextXAlignment.Left
con.TextYAlignment = Enum.TextYAlignment.Center
con.MultiLine = false
con.TextEditable = false
con.ClearTextOnFocus = false
con.Parent = f

local c2 = Instance.new("UICorner")
c2.CornerRadius = UDim.new(0, 4)
c2.Parent = con

local y = 30

local function addBtn(label, cb)
    local h = Instance.new("Frame")
    h.Size = UDim2.new(1, -12, 0, 28)
    h.Position = UDim2.new(0, 6, 0, y)
    h.BackgroundTransparency = 1
    h.Parent = f

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(0.6, 0, 1, 0)
    l.Position = UDim2.new(0, 4, 0, 0)
    l.BackgroundTransparency = 1
    l.Text = label
    l.TextColor3 = Color3.fromRGB(200, 200, 210)
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 11
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = h

    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 50, 0, 22)
    b.Position = UDim2.new(1, -56, 0.5, -11)
    b.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    b.Text = "Off"
    b.TextColor3 = Color3.fromRGB(200, 200, 210)
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 11
    b.AutoButtonColor = false
    b.Parent = h

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 4)
    bc.Parent = b

    local state = false
    local pp = pop()

    b.MouseButton1Click:Connect(function()
        local d = TweenService:Create(b, TweenInfo.new(0.06, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 46, 0, 20)
        })
        local u = TweenService:Create(b, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 50, 0, 22)
        })
        d:Play()
        d.Completed:Connect(function() u:Play() end)
        pp:Play()

        state = not state
        local bg = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(60, 60, 70)
        local tc = state and Color3.fromRGB(20, 20, 25) or Color3.fromRGB(200, 200, 210)
        local txt = state and "On" or "Off"
        TweenService:Create(b, TweenInfo.new(0.15), {
            BackgroundColor3 = bg,
            TextColor3 = tc
        }):Play()
        b.Text = txt
        cb(state)
    end)

    y = y + 34
    return b
end

local auto = false
local showBubble = false
local conn = nil
local bubble = nil
local oldPos = nil
local oldTime = 0
local lastLog = 0

local function createBubble()
    if bubble then bubble:Destroy() end
    if not showBubble then return end
    bubble = Instance.new("Part")
    bubble.Shape = Enum.PartType.Ball
    bubble.Size = Vector3.new(25, 25, 25)
    bubble.Material = Enum.Material.ForceField
    bubble.Color = Color3.fromRGB(0, 200, 255)
    bubble.Transparency = 0.7
    bubble.Anchored = true
    bubble.CanCollide = false
    bubble.Parent = ws
end

local function updateBubble(pos, col)
    if bubble and showBubble then
        bubble.Position = pos
        if col then bubble.Color = col end
    end
end

local function toggleBubble(v)
    showBubble = v
    if v then createBubble() else if bubble then bubble:Destroy() bubble = nil end end
end

local function findButton()
    for _, g in pairs(pg:GetChildren()) do
        if g:IsA("ScreenGui") then
            for _, b in pairs(g:GetDescendants()) do
                if b:IsA("TextButton") or b:IsA("ImageButton") then
                    local n = b.Name:lower()
                    local txt = ""
                    if b:IsA("TextButton") then
                        txt = b.Text:lower()
                    elseif b:FindFirstChild("TextLabel") then
                        txt = b.TextLabel.Text:lower()
                    end
                    if (txt:find("block") or txt:find("parry")) and not txt:find("ability") then return b end
                    if (n:find("block") or n:find("parry")) and not n:find("ability") then return b end
                end
            end
        end
    end
    return nil
end

local function tap(btn)
    if not btn or not (btn:IsA("TextButton") or btn:IsA("ImageButton")) then return false end
    pcall(function()
        btn:Click()
    end)
    return true
end

local function findBall()
    local char = lp.Character
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local rp = root.Position

    local folder = ws:FindFirstChild("Balls")
    local parts = {}
    if folder then
        for _, v in pairs(folder:GetDescendants()) do
            if v:IsA("BasePart") then table.insert(parts, v) end
        end
    else
        for _, v in pairs(ws:GetDescendants()) do
            if v:IsA("BasePart") and v ~= char and not v:IsDescendantOf(char) then
                table.insert(parts, v)
            end
        end
    end

    local best = nil
    local bestScore = -1e9
    for _, part in pairs(parts) do
        local dist = (part.Position - rp).Magnitude
        if dist < 150 and dist > 1 then
            local vel = pcall(part.GetVelocity, part) and part:GetVelocity() or part.Velocity
            if not vel or vel.Magnitude < 5 then continue end
            local toPlayer = (rp - part.Position).Unit
            local align = vel.Unit:Dot(toPlayer)
            if align > 0.1 then
                local score = vel.Magnitude * align / (dist + 1)
                if score > bestScore then
                    bestScore = score
                    best = part
                end
            end
        end
    end
    return best
end

local function scan()
    local char = lp.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local rp = root.Position

    local ball = findBall()
    if not ball then
        oldPos = nil
        if showBubble then updateBubble(rp, Color3.fromRGB(0, 200, 255)) end
        return
    end

    if showBubble then updateBubble(ball.Position, Color3.fromRGB(255, 200, 0)) end

    local now = os.clock()
    local curPos = ball.Position
    local dist = (curPos - rp).Magnitude

    if oldPos and oldTime > 0 then
        local dt = now - oldTime
        if dt > 0.001 then
            local vel = (curPos - oldPos) / dt
            local speed = vel.Magnitude
            if speed > 1 then
                local toPlayer = (rp - curPos).Unit
                local align = vel.Unit:Dot(toPlayer)
                local ping = Stats.Network.ServerToClientPing:GetValue() / 1000
                local ttc = dist / speed
                local critical = ping + (1 / 60) + 0.08

                if os.clock() - lastLog > 0.3 then
                    lastLog = os.clock()
                    con.Text = string.format("d:%.1f v:%.1f a:%.2f t:%.3f", dist, speed, align, ttc)
                end

                if align > 0.1 and speed > 2 and dist < 30 and ttc <= critical and ttc > 0.01 then
                    if showBubble then updateBubble(ball.Position, Color3.fromRGB(255, 0, 0)) end
                    local btn = findButton()
                    if btn then
                        if tap(btn) then
                            con.Text = "parried"
                        else
                            con.Text = "click fail"
                        end
                    else
                        con.Text = "no button"
                    end
                end
            end
        end
    end

    oldPos = curPos
    oldTime = now
end

addBtn("Auto Parry", function(v)
    auto = v
    if v then
        con.Text = "on"
        conn = RunService.Heartbeat:Connect(function()
            if auto then pcall(scan) end
        end)
    else
        if conn then conn:Disconnect() conn = nil end
        oldPos = nil
        con.Text = "off"
    end
end)

addBtn("Show Bubble", function(v)
    toggleBubble(v)
    con.Text = v and "bubble on" or "bubble off"
end)

lp.CharacterAdded:Connect(function()
    task.wait(0.5)
    if showBubble then createBubble() end
end)
