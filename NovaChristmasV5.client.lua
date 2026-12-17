-- NOVA CHRISTMAS V5+
-- LocalScript: StarterPlayer > StarterPlayerScripts
-- For your own Roblox experience.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer

local Settings = {
    ESP = false,
    Fly = false,
    NoClip = false,
    FlySpeed = 50,
    AimAssist = false,
    TeamCheck = true,
    AimFOV = 150,
    AimSmoothness = 18,
    ShowFOV = true,

    -- New combat controls
    RapidFire = false,
    SilentAim = false
}

local Theme = {
    Background = Color3.fromRGB(28, 13, 5),
    Sidebar = Color3.fromRGB(35, 16, 7),
    Panel = Color3.fromRGB(54, 25, 10),
    Card = Color3.fromRGB(65, 30, 11),
    Hover = Color3.fromRGB(91, 42, 13),
    Orange = Color3.fromRGB(194, 104, 43),
    Gold = Color3.fromRGB(235, 174, 111),
    White = Color3.fromRGB(245, 225, 204),
    Muted = Color3.fromRGB(177, 139, 111),
    Green = Color3.fromRGB(77, 190, 130)
}

local function corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 8)
    c.Parent = object
end

local function stroke(object, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Transparency = 0.2
    s.Parent = object
    return s
end

local function make(class, properties, parent)
    local object = Instance.new(class)
    for property, value in pairs(properties) do
        object[property] = value
    end
    object.Parent = parent
    return object
end

local function animate(object, properties)
    TweenService:Create(
        object,
        TweenInfo.new(0.18, Enum.EasingStyle.Quart,
            Enum.EasingDirection.Out),
        properties
    ):Play()
end

-- MAIN GUI

local gui = make("ScreenGui", {
    Name = "NOVA_Christmas_V5",
    ResetOnSpawn = false,
    IgnoreGuiInset = true
}, player:WaitForChild("PlayerGui"))

local main = make("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(790, 540),
    Position = UDim2.new(0.5, -395, 0.5, -270),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, gui)
corner(main, 13)
stroke(main, Theme.Orange, 1.5)

-- SIDEBAR

local sidebar = make("Frame", {
    Size = UDim2.new(0, 190, 1, 0),
    BackgroundColor3 = Theme.Sidebar,
    BorderSizePixel = 0
}, main)

make("TextLabel", {
    Position = UDim2.fromOffset(17, 15),
    Size = UDim2.fromOffset(155, 32),
    BackgroundTransparency = 1,
    Text = "❄ NOVA",
    TextColor3 = Theme.Gold,
    TextSize = 25,
    Font = Enum.Font.GothamBlack,
    TextXAlignment = Enum.TextXAlignment.Left
}, sidebar)

make("TextLabel", {
    Position = UDim2.fromOffset(18, 49),
    Size = UDim2.fromOffset(155, 20),
    BackgroundTransparency = 1,
    Text = "CHRISTMAS EDITION  •  V5+",
    TextColor3 = Theme.Muted,
    TextSize = 9,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, sidebar)

make("Frame", {
    Position = UDim2.fromOffset(12, 77),
    Size = UDim2.new(1, -24, 0, 1),
    BackgroundColor3 = Theme.Orange,
    BackgroundTransparency = 0.45
}, sidebar)

local navHolder = make("Frame", {
    Position = UDim2.fromOffset(9, 91),
    Size = UDim2.new(1, -18, 1, -155),
    BackgroundTransparency = 1
}, sidebar)

make("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder
}, navHolder)

local profile = make("Frame", {
    Position = UDim2.new(0, 10, 1, -57),
    Size = UDim2.new(1, -20, 0, 45),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, sidebar)
corner(profile, 9)
stroke(profile, Theme.Orange, 1)

make("TextLabel", {
    Position = UDim2.fromOffset(10, 5),
    Size = UDim2.new(1, -18, 0, 18),
    BackgroundTransparency = 1,
    Text = player.DisplayName,
    TextColor3 = Theme.White,
    TextSize = 11,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, profile)

make("TextLabel", {
    Position = UDim2.fromOffset(10, 23),
    Size = UDim2.new(1, -18, 0, 15),
    BackgroundTransparency = 1,
    Text = "NOVA CHRISTMAS",
    TextColor3 = Theme.Muted,
    TextSize = 9,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left
}, profile)

-- WORKSPACE

local workspaceFrame = make("Frame", {
    Position = UDim2.fromOffset(190, 0),
    Size = UDim2.new(1, -190, 1, 0),
    BackgroundTransparency = 1
}, main)

local pageTitle = make("TextLabel", {
    Position = UDim2.fromOffset(24, 15),
    Size = UDim2.fromOffset(300, 35),
    BackgroundTransparency = 1,
    Text = "♡  Credit",
    TextColor3 = Theme.White,
    TextSize = 23,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, workspaceFrame)

make("TextLabel", {
    Position = UDim2.fromOffset(26, 48),
    Size = UDim2.fromOffset(300, 19),
    BackgroundTransparency = 1,
    Text = "NOVA CHRISTMAS",
    TextColor3 = Theme.Muted,
    TextSize = 10,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left
}, workspaceFrame)

local search = make("TextBox", {
    Position = UDim2.new(1, -235, 0, 16),
    Size = UDim2.fromOffset(175, 31),
    BackgroundColor3 = Theme.Panel,
    TextColor3 = Theme.White,
    PlaceholderColor3 = Theme.Muted,
    PlaceholderText = "⌕  Search",
    Text = "",
    ClearTextOnFocus = false,
    Font = Enum.Font.Gotham,
    TextSize = 11
}, workspaceFrame)
corner(search, 8)
stroke(search, Theme.Orange, 1)

local hideButton = make("TextButton", {
    Position = UDim2.new(1, -49, 0, 16),
    Size = UDim2.fromOffset(30, 31),
    BackgroundColor3 = Theme.Panel,
    Text = "↗",
    TextColor3 = Theme.Gold,
    Font = Enum.Font.GothamBold,
    TextSize = 18
}, workspaceFrame)
corner(hideButton, 8)

local pages = {}
local currentPage = "Credit"

local pageNames = {
    "Credit", "Combat", "Visual",
    "Movement", "Music", "Settings"
}

local icons = {
    Credit = "♡",
    Combat = "⊕",
    Visual = "◎",
    Movement = "⌁",
    Music = "♫",
    Settings = "⚙"
}

for _, name in ipairs(pageNames) do
    local page = make("ScrollingFrame", {
        Name = name,
        Position = UDim2.fromOffset(18, 82),
        Size = UDim2.new(1, -36, 1, -100),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.Orange,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(),
        Visible = name == "Credit"
    }, workspaceFrame)

    make("UIListLayout", {
        Padding = UDim.new(0, 11),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    pages[name] = page

    local nav = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 36),
        BackgroundColor3 = name == "Credit"
            and Theme.Hover or Theme.Sidebar,
        Text = icons[name] .. "   " .. name,
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    }, navHolder)
    corner(nav, 8)

    local accent = make("Frame", {
        Size = UDim2.new(0, 3, 0, 22),
        Position = UDim2.fromOffset(0, 7),
        BackgroundColor3 = Theme.Orange,
        Visible = name == "Credit"
    }, nav)
    corner(accent, 3)

    nav.MouseButton1Click:Connect(function()
        currentPage = name
        pageTitle.Text = icons[name] .. "  " .. name

        for otherName, otherPage in pairs(pages) do
            otherPage.Visible = otherName == name
        end

        for _, child in ipairs(navHolder:GetChildren()) do
            if child:IsA("TextButton") then
                local selected = child == nav
                animate(child, {
                    BackgroundColor3 = selected
                        and Theme.Hover or Theme.Sidebar
                })
                local bar = child:FindFirstChildOfClass("Frame")
                if bar then bar.Visible = selected end
            end
        end
    end)

    nav.MouseEnter:Connect(function()
        if currentPage ~= name then
            animate(nav, {BackgroundColor3 = Theme.Panel})
        end
    end)

    nav.MouseLeave:Connect(function()
        if currentPage ~= name then
            animate(nav, {BackgroundColor3 = Theme.Sidebar})
        end
    end)
end

-- CARD BUILDER

local function section(pageName, text)
    return make("TextLabel", {
        Size = UDim2.new(1, -4, 0, 25),
        BackgroundTransparency = 1,
        Text = "  " .. text,
        TextColor3 = Theme.Gold,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left
    }, pages[pageName])
end

local function card(pageName, height)
    local frame = make("Frame", {
        Size = UDim2.new(1, -4, 0, height or 64),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0
    }, pages[pageName])
    corner(frame, 10)
    stroke(frame, Theme.Orange, 1)
    return frame
end

local function addInfo(pageName, heading, description)
    local frame = card(pageName, 75)

    make("TextLabel", {
        Position = UDim2.fromOffset(13, 10),
        Size = UDim2.new(1, -25, 0, 22),
        BackgroundTransparency = 1,
        Text = heading,
        TextColor3 = Theme.Gold,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left
    }, frame)

    make("TextLabel", {
        Position = UDim2.fromOffset(13, 35),
        Size = UDim2.new(1, -25, 0, 25),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = Theme.Muted,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, frame)
end

local function addToggle(pageName, label, setting, description)
    local frame = card(pageName, 58)

    make("TextLabel", {
        Position = UDim2.fromOffset(13, 7),
        Size = UDim2.new(1, -100, 0, 22),
        BackgroundTransparency = 1,
        Text = label,
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left
    }, frame)

    make("TextLabel", {
        Position = UDim2.fromOffset(13, 30),
        Size = UDim2.new(1, -100, 0, 16),
        BackgroundTransparency = 1,
        Text = description or "Enable or disable",
        TextColor3 = Theme.Muted,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left
    }, frame)

    local button = make("TextButton", {
        Position = UDim2.new(1, -67, 0.5, -13),
        Size = UDim2.fromOffset(52, 26),
        BackgroundColor3 = Theme.Card,
        Text = Settings[setting] and "ON" or "OFF",
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 10
    }, frame)
    corner(button, 7)

    local function refresh()
        local enabled = Settings[setting]
        button.Text = enabled and "ON" or "OFF"
        animate(button, {
            BackgroundColor3 = enabled and Theme.Orange or Theme.Card
        })
    end

    button.MouseButton1Click:Connect(function()
        Settings[setting] = not Settings[setting]
        refresh()
    end)
end

local function addInput(pageName, label, setting, minimum, maximum)
    local frame = card(pageName, 52)

    make("TextLabel", {
        Position = UDim2.fromOffset(13, 0),
        Size = UDim2.new(1, -110, 1, 0),
        BackgroundTransparency = 1,
        Text = label,
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left
    }, frame)

    local box = make("TextBox", {
        Position = UDim2.new(1, -88, 0.5, -14),
        Size = UDim2.fromOffset(73, 28),
        BackgroundColor3 = Theme.Card,
        Text = tostring(Settings[setting]),
        TextColor3 = Theme.Gold,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        ClearTextOnFocus = false
    }, frame)
    corner(box, 6)

    box.FocusLost:Connect(function()
        local value = tonumber(box.Text)
        if value then
            Settings[setting] = math.clamp(value, minimum, maximum)
        end
        box.Text = tostring(Settings[setting])
    end)
end

-- CREDIT

section("Credit", "NOVA CHRISTMAS")
addInfo("Credit", "Welcome to NOVA",
    "Christmas edition • Premium game interface")
addInfo("Credit", "Made for your experience",
    "Customize your own Roblox experience with NOVA.")
addInfo("Credit", "Controls",
    "Right Shift: show or hide the NOVA interface.")

-- COMBAT

section("Combat", "COMBAT OPTIONS")
addToggle("Combat", "Aim Assist", "AimAssist",
    "Hold right mouse button")
addToggle("Combat", "Team Check", "TeamCheck",
    "Ignore players on your team")
addToggle("Combat", "Rapid Fire", "RapidFire",
    "UI control; connect to your own weapon system")
addToggle("Combat", "Silent Aim", "SilentAim",
    "UI control; connect to server-validated targeting")
addInput("Combat", "Aim FOV Radius", "AimFOV", 20, 500)
addInput("Combat", "Aim Smoothness", "AimSmoothness", 1, 100)

-- VISUAL

section("Visual", "PLAYER VISUALS")
addToggle("Visual", "Player ESP", "ESP",
    "Highlight player characters")
addToggle("Visual", "Show FOV Circle", "ShowFOV",
    "Display aim radius")

-- MOVEMENT

section("Movement", "MOVEMENT OPTIONS")
addToggle("Movement", "Fly", "Fly", "WASD + Space / Ctrl")
addToggle("Movement", "NoClip", "NoClip",
    "Move through solid parts")
addInput("Movement", "Fly Speed", "FlySpeed", 10, 200)

-- MUSIC

section("Music", "CHRISTMAS PLAYER")

local tracks = {
    {Name = "Christmas Track 1", Id = ""},
    {Name = "Christmas Track 2", Id = ""},
    {Name = "Christmas Track 3", Id = ""}
}

local currentTrack = 1
local musicPlaying = false
local musicVolume = 0.35

local music = Instance.new("Sound")
music.Name = "NOVA_Christmas_Music"
music.Volume = musicVolume
music.Looped = false
music.Parent = SoundService

local musicCard = card("Music", 150)

local trackLabel = make("TextLabel", {
    Position = UDim2.fromOffset(13, 12),
    Size = UDim2.new(1, -26, 0, 25),
    BackgroundTransparency = 1,
    Text = "♫  " .. tracks[currentTrack].Name,
    TextColor3 = Theme.Gold,
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left
}, musicCard)

local function musicButton(text, x, width)
    local button = make("TextButton", {
        Position = UDim2.fromOffset(x, 49),
        Size = UDim2.fromOffset(width, 32),
        BackgroundColor3 = Theme.Card,
        Text = text,
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    }, musicCard)
    corner(button, 7)
    return button
end

local previous = musicButton("PREV", 13, 65)
local play = musicButton("PLAY", 88, 75)
local nextButton = musicButton("NEXT", 173, 65)

local function loadTrack()
    music:Stop()
    music.SoundId = tracks[currentTrack].Id
    trackLabel.Text = "♫  " .. tracks[currentTrack].Name
    play.Text = "PLAY"

    if musicPlaying and music.SoundId ~= "" then
        music:Play()
        play.Text = "PAUSE"
    end
end

play.MouseButton1Click:Connect(function()
    if musicPlaying then
        music:Pause()
        musicPlaying = false
        play.Text = "PLAY"
    else
        if music.SoundId == "" then loadTrack() end
        if music.SoundId ~= "" then
            music:Play()
            musicPlaying = true
            play.Text = "PAUSE"
        end
    end
end)

nextButton.MouseButton1Click:Connect(function()
    currentTrack = currentTrack % #tracks + 1
    loadTrack()
end)

previous.MouseButton1Click:Connect(function()
    currentTrack = (currentTrack - 2) % #tracks + 1
    loadTrack()
end)

music.Ended:Connect(function()
    currentTrack = currentTrack % #tracks + 1
    loadTrack()
end)

local musicVolumeLabel = make("TextLabel", {
    Position = UDim2.fromOffset(13, 98),
    Size = UDim2.fromOffset(120, 25),
    BackgroundTransparency = 1,
    Text = "Music: 35%",
    TextColor3 = Theme.Muted,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, musicCard)

local function volumeButton(text, x, callback)
    local b = musicButton(text, x, 35)
    b.Position = UDim2.fromOffset(x, 96)
    b.Size = UDim2.fromOffset(35, 27)
    b.MouseButton1Click:Connect(callback)
end

volumeButton("-", 145, function()
    musicVolume = math.max(0, musicVolume - 0.1)
    music.Volume = musicVolume
    musicVolumeLabel.Text =
        "Music: " .. math.floor(musicVolume * 100) .. "%"
end)

volumeButton("+", 187, function()
    musicVolume = math.min(1, musicVolume + 0.1)
    music.Volume = musicVolume
    musicVolumeLabel.Text =
        "Music: " .. math.floor(musicVolume * 100) .. "%"
end)

addInfo("Music", "Your audio IDs",
    "Replace empty Sound IDs with audio assets permitted for your experience.")

-- SETTINGS

section("Settings", "GAME AUDIO")

local gameVolume = 1
local muted = false

local soundCard = card("Settings", 100)

local volumeText = make("TextLabel", {
    Position = UDim2.fromOffset(13, 10),
    Size = UDim2.new(1, -25, 0, 22),
    BackgroundTransparency = 1,
    Text = "Game Volume: 100%",
    TextColor3 = Theme.White,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left
}, soundCard)

local function gameVolumeButton(text, x, callback)
    local b = make("TextButton", {
        Position = UDim2.fromOffset(x, 47),
        Size = UDim2.fromOffset(55, 32),
        BackgroundColor3 = Theme.Card,
        Text = text,
        TextColor3 = Theme.Gold,
        Font = Enum.Font.GothamBold,
        TextSize = 11
    }, soundCard)
    corner(b, 7)
    b.MouseButton1Click:Connect(callback)
end

local function setGameVolume(value)
    gameVolume = math.clamp(value, 0, 1)
    SoundService.Volume = muted and 0 or gameVolume
    volumeText.Text =
        "Game Volume: " .. math.floor(gameVolume * 100) .. "%"
end

gameVolumeButton("-", 13, function()
    setGameVolume(gameVolume - 0.1)
end)

gameVolumeButton("+", 78, function()
    setGameVolume(gameVolume + 0.1)
end)

gameVolumeButton("MUTE", 143, function()
    muted = not muted
    SoundService.Volume = muted and 0 or gameVolume
end)

addInfo("Settings", "Menu key",
    "Press Right Shift to hide or show NOVA.")

-- SEARCH

search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(search.Text)

    for _, page in pairs(pages) do
        if page.Visible then
            for _, item in ipairs(page:GetChildren()) do
                if item:IsA("Frame") then
                    local found = query == ""

                    for _, descendant in ipairs(item:GetDescendants()) do
                        if descendant:IsA("TextLabel")
                            and string.find(
                                string.lower(descendant.Text),
                                query,
                                1,
                                true
                            ) then
                            found = true
                        end
                    end

                    item.Visible = found
                end
            end
        end
    end
end)

-- DRAG WINDOW

local dragging = false
local dragStart
local startPosition

pageTitle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

hideButton.MouseButton1Click:Connect(function()
    main.Visible = false
end)

UIS.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end)

-- FOV CIRCLE

local fovCircle = make("Frame", {
    Name = "NOVA_FOV",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(300, 300),
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 20
}, gui)
corner(fovCircle, 500)

local fovStroke = stroke(fovCircle, Theme.Gold, 1.5)
fovStroke.Transparency = 0.08

-- ESP

local espObjects = {}

local function removeESP(target)
    local data = espObjects[target]
    if not data then return end

    if data.Highlight then data.Highlight:Destroy() end
    if data.Label then data.Label:Destroy() end

    espObjects[target] = nil
end

local function createESP(target)
    if target == player then return end

    local character = target.Character
    local head = character and character:FindFirstChild("Head")

    if not character or not head then return end

    if espObjects[target]
        and espObjects[target].Character == character then
        return
    end

    removeESP(target)

    local highlight = Instance.new("Highlight")
    highlight.Adornee = character
    highlight.FillColor = Theme.Orange
    highlight.OutlineColor = Theme.Gold
    highlight.FillTransparency = 0.75
    highlight.Parent = character

    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = head
    billboard.Size = UDim2.fromOffset(150, 25)
    billboard.StudsOffset = Vector3.new(0, 2.5, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = gui

    make("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = target.DisplayName,
        TextColor3 = Theme.Gold,
        TextStrokeTransparency = 0.3,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    }, billboard)

    espObjects[target] = {
        Character = character,
        Highlight = highlight,
        Label = billboard
    }
end

local function clearESP()
    for target in pairs(espObjects) do
        removeESP(target)
    end
end

local espElapsed = 0

local espConnection = RunService.Heartbeat:Connect(function(dt)
    espElapsed += dt
    if espElapsed < 0.3 then return end
    espElapsed = 0

    if Settings.ESP then
        for _, target in ipairs(Players:GetPlayers()) do
            createESP(target)
        end
    else
        clearESP()
    end
end)

Players.PlayerRemoving:Connect(removeESP)

-- FLY AND NOCLIP

local flyAttachment
local flyVelocity
local collisionStates = {}
local noclipElapsed = 0

local function stopFly()
    if flyVelocity then flyVelocity:Destroy() end
    if flyAttachment then flyAttachment:Destroy() end

    flyVelocity = nil
    flyAttachment = nil
end

local function restoreCollision()
    for part, oldValue in pairs(collisionStates) do
        if part and part.Parent then
            part.CanCollide = oldValue
        end
    end

    table.clear(collisionStates)
end

local function startFly(root)
    stopFly()

    flyAttachment = Instance.new("Attachment")
    flyAttachment.Parent = root

    flyVelocity = Instance.new("LinearVelocity")
    flyVelocity.Attachment0 = flyAttachment
    flyVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
    flyVelocity.MaxForce = math.huge
    flyVelocity.VectorVelocity = Vector3.zero
    flyVelocity.Parent = root
end

-- AIM ASSIST

local function getClosestEnemy()
    local camera = workspace.CurrentCamera
    if not camera then return nil end

    local closest
    local shortest = Settings.AimFOV
    local center = camera.ViewportSize / 2

    for _, target in ipairs(Players:GetPlayers()) do
        if target ~= player then
            local sameTeam = target.Team == player.Team

            if not (Settings.TeamCheck and sameTeam) then
                local character = target.Character
                local humanoid = character and
                    character:FindFirstChildOfClass("Humanoid")
                local head = character and character:FindFirstChild("Head")

                if humanoid and humanoid.Health > 0 and head then
                    local point, visible =
                        camera:WorldToViewportPoint(head.Position)

                    if visible and point.Z > 0 then
                        local distance = (
                            Vector2.new(point.X, point.Y) - center
                        ).Magnitude

                        if distance < shortest then
                            shortest = distance
                            closest = head
                        end
                    end
                end
            end
        end
    end

    return closest
end

local aimConnection = RunService.RenderStepped:Connect(function()
    fovCircle.Visible = Settings.AimAssist and Settings.ShowFOV

    fovCircle.Size = UDim2.fromOffset(
        Settings.AimFOV * 2,
        Settings.AimFOV * 2
    )

    if not Settings.AimAssist then return end

    if not UIS:IsMouseButtonPressed(
        Enum.UserInputType.MouseButton2
    ) then
        return
    end

    local camera = workspace.CurrentCamera
    local target = getClosestEnemy()

    if camera and target then
        local desired = CFrame.lookAt(
            camera.CFrame.Position,
            target.Position
        )

        local smoothness = math.clamp(
            Settings.AimSmoothness / 100,
            0.01,
            1
        )

        camera.CFrame = camera.CFrame:Lerp(desired, smoothness)
    end
end)

-- MAIN UPDATE

local updateConnection = RunService.Heartbeat:Connect(function(dt)
    local character = player.Character
    local root = character and
        character:FindFirstChild("HumanoidRootPart")

    if not root then
        stopFly()
        restoreCollision()
        return
    end

    if Settings.Fly then
        if not flyVelocity or flyVelocity.Parent ~= root then
            startFly(root)
        end

        local direction = Vector3.zero
        local camera = workspace.CurrentCamera

        if camera then
            if UIS:IsKeyDown(Enum.KeyCode.W) then
                direction += camera.CFrame.LookVector
            end
            if UIS:IsKeyDown(Enum.KeyCode.S) then
                direction -= camera.CFrame.LookVector
            end
            if UIS:IsKeyDown(Enum.KeyCode.D) then
                direction += camera.CFrame.RightVector
            end
            if UIS:IsKeyDown(Enum.KeyCode.A) then
                direction -= camera.CFrame.RightVector
            end
        end

        if UIS:IsKeyDown(Enum.KeyCode.Space) then
            direction += Vector3.yAxis
        end

        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
            direction -= Vector3.yAxis
        end

        if direction.Magnitude > 0 then
            direction = direction.Unit
        end

        flyVelocity.VectorVelocity =
            direction * Settings.FlySpeed
    else
        stopFly()
    end

    noclipElapsed += dt

    if Settings.NoClip and noclipElapsed >= 0.15 then
        noclipElapsed = 0

        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                if collisionStates[part] == nil then
                    collisionStates[part] = part.CanCollide
                end

                part.CanCollide = false
            end
        end
    elseif not Settings.NoClip and next(collisionStates) then
        restoreCollision()
    end
end)

player.CharacterAdded:Connect(function()
    stopFly()
    restoreCollision()
end)

-- CLEANUP

gui.Destroying:Connect(function()
    espConnection:Disconnect()
    updateConnection:Disconnect()
    aimConnection:Disconnect()

    stopFly()
    restoreCollision()
    clearESP()

    music:Stop()
    music:Destroy()
end)

print("NOVA CHRISTMAS V5+ loaded!")
