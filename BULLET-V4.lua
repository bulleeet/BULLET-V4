
--==================================================
-- BULLET V4 | BLACK EDITION
-- Designed for LOADSTRING
-- Visual Interface Update
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("BULLET_V4")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "BULLET_V4"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local C = {
    Background = Color3.fromRGB(9, 9, 12),
    Panel = Color3.fromRGB(17, 17, 22),
    Card = Color3.fromRGB(24, 24, 31),
    Accent = Color3.fromRGB(160, 35, 45),
    White = Color3.fromRGB(245, 245, 248),
    Gray = Color3.fromRGB(145, 145, 155),
    Dark = Color3.fromRGB(35, 35, 43)
}

local function create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function corner(parent, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, parent)
end

local function tween(obj, properties, duration)
    TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    ):Play()
end

--==================================================
-- INTRO ANIMATION
--==================================================

local intro = create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0,
    ZIndex = 20
}, gui)

local introTitle = create("TextLabel", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.43),
    Size = UDim2.fromOffset(450, 90),
    BackgroundTransparency = 1,
    Text = "BULLET",
    TextColor3 = C.White,
    TextSize = 65,
    Font = Enum.Font.GothamBlack,
    TextTransparency = 1,
    ZIndex = 21
}, intro)

local introVersion = create("TextLabel", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.52),
    Size = UDim2.fromOffset(300, 30),
    BackgroundTransparency = 1,
    Text = "V4  |  BLACK EDITION",
    TextColor3 = C.Accent,
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    TextTransparency = 1,
    ZIndex = 21
}, intro)

local introOwner = create("TextLabel", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.60),
    Size = UDim2.fromOffset(300, 25),
    BackgroundTransparency = 1,
    Text = "DESIGNED BY LOADSTRING",
    TextColor3 = C.Gray,
    TextSize = 11,
    Font = Enum.Font.Gotham,
    TextTransparency = 1,
    ZIndex = 21
}, intro)

tween(introTitle, {TextTransparency = 0}, 0.8)
task.wait(0.4)
tween(introVersion, {TextTransparency = 0}, 0.6)
tween(introOwner, {TextTransparency = 0}, 0.6)

task.wait(1.5)

tween(introTitle, {
    TextTransparency = 1,
    Position = UDim2.fromScale(0.5, 0.35)
}, 0.5)

tween(introVersion, {TextTransparency = 1}, 0.5)
tween(introOwner, {TextTransparency = 1}, 0.5)

task.wait(0.6)
intro:Destroy()

--==================================================
-- MAIN WINDOW
--==================================================

local main = create("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.53),
    Size = UDim2.fromOffset(760, 480),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0
}, gui)

corner(main, 14)

create("UIStroke", {
    Color = C.Dark,
    Thickness = 1.5,
    Transparency = 0.1
}, main)

local scale = create("UIScale", {
    Scale = 1
}, main)

local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize
    scale.Scale = math.min(
        1,
        viewport.X / 800,
        viewport.Y / 520
    )
end

updateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

--==================================================
-- SIDEBAR
--==================================================

local sidebar = create("Frame", {
    Size = UDim2.new(0, 195, 1, 0),
    BackgroundColor3 = C.Panel,
    BorderSizePixel = 0
}, main)

corner(sidebar, 14)

local brand = create("TextLabel", {
    Position = UDim2.fromOffset(15, 15),
    Size = UDim2.new(1, -30, 0, 38),
    BackgroundTransparency = 1,
    Text = "BULLET",
    TextColor3 = C.White,
    TextSize = 29,
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.GothamBlack
}, sidebar)

local version = create("TextLabel", {
    Position = UDim2.fromOffset(17, 49),
    Size = UDim2.new(1, -30, 0, 20),
    BackgroundTransparency = 1,
    Text = "V4  •  BLACK EDITION",
    TextColor3 = C.Accent,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.GothamBold
}, sidebar)

-- EREN DISPLAY

local erenCard = create("Frame", {
    Position = UDim2.fromOffset(12, 85),
    Size = UDim2.new(1, -24, 0, 145),
    BackgroundColor3 = C.Card,
    BorderSizePixel = 0
}, sidebar)

corner(erenCard, 12)

local erenCircle = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 13),
    Size = UDim2.fromOffset(72, 72),
    BackgroundColor3 = C.Accent,
    BorderSizePixel = 0
}, erenCard)

corner(erenCircle, 100)

local erenLetter = create("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "E",
    TextColor3 = C.White,
    TextSize = 43,
    Font = Enum.Font.GothamBlack
}, erenCircle)

local erenName = create("TextLabel", {
    Position = UDim2.fromOffset(0, 91),
    Size = UDim2.new(1, 0, 0, 22),
    BackgroundTransparency = 1,
    Text = "EREN YEAGER",
    TextColor3 = C.White,
    TextSize = 13,
    Font = Enum.Font.GothamBlack
}, erenCard)

local erenSubtitle = create("TextLabel", {
    Position = UDim2.fromOffset(0, 112),
    Size = UDim2.new(1, 0, 0, 18),
    BackgroundTransparency = 1,
    Text = "BULLET CHARACTER",
    TextColor3 = C.Gray,
    TextSize = 9,
    Font = Enum.Font.GothamBold
}, erenCard)

local sideLabel = create("TextLabel", {
    Position = UDim2.fromOffset(17, 245),
    Size = UDim2.new(1, -30, 0, 22),
    BackgroundTransparency = 1,
    Text = "MAIN MENU",
    TextColor3 = C.Gray,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.GothamBold
}, sidebar)

--==================================================
-- CONTENT AREA
--==================================================

local content = create("Frame", {
    Position = UDim2.fromOffset(210, 15),
    Size = UDim2.new(1, -225, 1, -30),
    BackgroundTransparency = 1
}, main)

local topbar = create("Frame", {
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundTransparency = 1
}, content)

local heading = create("TextLabel", {
    Size = UDim2.new(1, -100, 1, 0),
    BackgroundTransparency = 1,
    Text = "HOME",
    TextColor3 = C.White,
    TextSize = 25,
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.GothamBlack
}, topbar)

local status = create("TextLabel", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -45, 0, 12),
    Size = UDim2.fromOffset(100, 25),
    BackgroundTransparency = 1,
    Text = "● ONLINE",
    TextColor3 = Color3.fromRGB(90, 200, 120),
    TextSize = 10,
    Font = Enum.Font.GothamBold
}, topbar)

local close = create("TextButton", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, 0, 0, 5),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = C.Card,
    Text = "×",
    TextColor3 = C.White,
    TextSize = 22,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0
}, topbar)

corner(close, 8)

local page = create("Frame", {
    Position = UDim2.fromOffset(0, 58),
    Size = UDim2.new(1, 0, 1, -58),
    BackgroundTransparency = 1
}, content)

--==================================================
-- PAGE CONTENT
--==================================================

local function clearPage()
    for _, child in ipairs(page:GetChildren()) do
        child:Destroy()
    end
end

local function makeLabel(text, position, size, color, textSize, font)
    return create("TextLabel", {
        Position = position,
        Size = size,
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color,
        TextSize = textSize,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Font = font or Enum.Font.Gotham
    }, page)
end

local function makeCard(title, description, y)
    local card = create("Frame", {
        Position = UDim2.fromOffset(0, y),
        Size = UDim2.new(1, -5, 0, 105),
        BackgroundColor3 = C.Card,
        BorderSizePixel = 0
    }, page)

    corner(card, 10)

    create("TextLabel", {
        Position = UDim2.fromOffset(15, 13),
        Size = UDim2.new(1, -30, 0, 25),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = C.White,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamBold
    }, card)

    create("TextLabel", {
        Position = UDim2.fromOffset(15, 43),
        Size = UDim2.new(1, -30, 0, 45),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = C.Gray,
        TextSize = 11,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Font = Enum.Font.Gotham
    }, card)

    return card
end

local function showPage(name)
    clearPage()
    heading.Text = name

    if name == "HOME" then
        makeLabel(
            "WELCOME TO BULLET V4",
            UDim2.fromOffset(0, 5),
            UDim2.new(1, 0, 0, 35),
            C.White, 20, Enum.Font.GothamBlack
        )

        makeLabel(
            "The next generation of interface.",
            UDim2.fromOffset(0, 40),
            UDim2.new(1, 0, 0, 25),
            C.Gray, 12
        )

        makeCard(
            "BULLET V4",
            "Black Edition interface is ready. Explore the redesigned menu.",
            85
        )

        makeCard(
            "DESIGNED BY LOADSTRING",
            "A new visual experience with a clean and modern design.",
            205
        )

        makeLabel(
            "VERSION 4.0  •  VISUAL EDITION",
            UDim2.fromOffset(0, 330),
            UDim2.new(1, 0, 0, 25),
            C.Accent, 11, Enum.Font.GothamBold
        )

    elseif name == "COMBAT" then
        makeLabel(
            "COMBAT INTERFACE",
            UDim2.fromOffset(0, 10),
            UDim2.new(1, 0, 0, 35),
            C.White, 19, Enum.Font.GothamBlack
        )

        makeCard(
            "COMBAT FEATURES",
            "This section is reserved for future features. No combat functions are active.",
            70
        )

        makeCard(
            "STATUS",
            "Visual layout only - awaiting future development.",
            190
        )

    elseif name == "BLADE" then
        makeLabel(
            "BLADE COLLECTION",
            UDim2.fromOffset(0, 10),
            UDim2.new(1, 0, 0, 35),
            C.White, 19, Enum.Font.GothamBlack
        )

        makeCard(
            "BLADE SECTION",
            "The blade interface will be designed here in a future update.",
            70
        )

    elseif name == "SETTINGS" then
        makeLabel(
            "INTERFACE SETTINGS",
            UDim2.fromOffset(0, 10),
            UDim2.new(1, 0, 0, 35),
            C.White, 19, Enum.Font.GothamBlack
        )

        makeCard(
            "BLACK EDITION",
            "Current theme: Dark / Red",
            70
        )

        makeCard(
            "CREDITS",
            "BULLET V4 created for LOADSTRING.",
            190
        )
    end
end

--==================================================
-- NAVIGATION BUTTONS
--==================================================

local buttons = {}
local pages = {"HOME", "COMBAT", "BLADE", "SETTINGS"}

for i, name in ipairs(pages) do
    local button = create("TextButton", {
        Position = UDim2.fromOffset(12, 275 + ((i - 1) * 43)),
        Size = UDim2.new(1, -24, 0, 36),
        BackgroundColor3 = C.Panel,
        Text = "     " .. name,
        TextColor3 = C.Gray,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0,
        AutoButtonColor = false
    }, sidebar)

    corner(button, 8)
    buttons[name] = button

    button.MouseEnter:Connect(function()
        if heading.Text ~= name then
            tween(button, {BackgroundColor3 = C.Dark}, 0.15)
        end
    end)

    button.MouseLeave:Connect(function()
        if heading.Text ~= name then
            tween(button, {BackgroundColor3 = C.Panel}, 0.15)
        end
    end)

    button.MouseButton1Click:Connect(function()
        showPage(name)

        for pageName, other in pairs(buttons) do
            if pageName == name then
                tween(other, {
                    BackgroundColor3 = C.Accent,
                    TextColor3 = C.White
                }, 0.2)
            else
                tween(other, {
                    BackgroundColor3 = C.Panel,
                    TextColor3 = C.Gray
                }, 0.2)
            end
        end
    end)
end

showPage("HOME")

tween(buttons.HOME, {
    BackgroundColor3 = C.Accent,
    TextColor3 = C.White
}, 0.2)

--==================================================
-- WINDOW DRAG
--==================================================

local dragging = false
local dragStart
local startPosition

topbar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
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

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

--==================================================
-- CLOSE BUTTON
--==================================================

close.MouseEnter:Connect(function()
    tween(close, {BackgroundColor3 = C.Accent}, 0.15)
end)

close.MouseLeave:Connect(function()
    tween(close, {BackgroundColor3 = C.Card}, 0.15)
end)

close.MouseButton1Click:Connect(function()
    tween(main, {
        Size = UDim2.fromOffset(0, 0)
    }, 0.25)

    task.wait(0.3)
    gui:Destroy()
end)

--==================================================
-- FINISH
--==================================================

tween(main, {
    Position = UDim2.fromScale(0.5, 0.5)
}, 0.5)

print("BULLET V4 BLACK EDITION | LOADSTRING")
print("Visual interface loaded successfully.")
