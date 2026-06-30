-- Создаем ScreenGui для меню
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Основное меню
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui
screenGui.ResetOnSpawn = false

-- Функция создания градиента с сакурой
function createSakuraBackground(parent)
    local background = Instance.new("Frame")
    background.Size = UDim2.new(1, 0, 1, 0)
    background.BackgroundColor3 = Color3.fromRGB(255, 240, 245)
    background.Parent = parent
    
    local petals = {}
    local colors = {
        Color3.fromRGB(255, 182, 193),
        Color3.fromRGB(255, 192, 203),
        Color3.fromRGB(255, 160, 180),
        Color3.fromRGB(255, 200, 210)
    }
    
    for i = 1, 20 do
        local petal = Instance.new("Frame")
        petal.Size = UDim2.new(0, math.random(15, 30), 0, math.random(15, 30))
        petal.Position = UDim2.new(math.random() * 0.9, 0, math.random() * 0.9, 0)
        petal.BackgroundColor3 = colors[math.random(1, #colors)]
        petal.BackgroundTransparency = 0.6
        petal.Rotation = math.random(0, 360)
        petal.Parent = background
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0.5, 0)
        corner.Parent = petal
        
        table.insert(petals, petal)
    end
    
    game:GetService("RunService").RenderStepped:Connect(function()
        for _, petal in pairs(petals) do
            local pos = petal.Position
            local newY = pos.Y.Scale + 0.001
            if newY > 1 then
                newY = 0
                petal.Position = UDim2.new(math.random() * 0.9, 0, newY, 0)
            else
                petal.Position = UDim2.new(pos.X.Scale, 0, newY, 0)
            end
        end
    end)
    
    return background
end

-- СОЗДАЕМ ГЛАВНОЕ МЕНЮ
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 350, 0, 450)
mainFrame.Position = UDim2.new(0.5, -175, 0.5, -225)
mainFrame.BackgroundColor3 = Color3.fromRGB(255, 240, 245)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Visible = false -- Скрыто по умолчанию
mainFrame.Parent = screenGui

local sakuraBg = createSakuraBackground(mainFrame)

local glassEffect = Instance.new("Frame")
glassEffect.Size = UDim2.new(1, 0, 1, 0)
glassEffect.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
glassEffect.BackgroundTransparency = 0.7
glassEffect.Parent = mainFrame

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(255, 150, 180)
title.BackgroundTransparency = 0.3
title.Text = "🌸 Меню Сакуры 🌸"
title.TextColor3 = Color3.fromRGB(80, 40, 50)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local line = Instance.new("Frame")
line.Size = UDim2.new(0.9, 0, 0, 2)
line.Position = UDim2.new(0.05, 0, 0.12, 0)
line.BackgroundColor3 = Color3.fromRGB(255, 150, 180)
line.BackgroundTransparency = 0.5
line.Parent = mainFrame

-- Кнопка "Игрок"
local playerButton = Instance.new("TextButton")
playerButton.Size = UDim2.new(0.8, 0, 0, 55)
playerButton.Position = UDim2.new(0.1, 0, 0.2, 10)
playerButton.BackgroundColor3 = Color3.fromRGB(255, 200, 210)
playerButton.BackgroundTransparency = 0.3
playerButton.Text = "👤 Игрок"
playerButton.TextColor3 = Color3.fromRGB(80, 40, 50)
playerButton.TextScaled = true
playerButton.Font = Enum.Font.GothamBold
playerButton.Parent = mainFrame

local corner1 = Instance.new("UICorner")
corner1.CornerRadius = UDim.new(0, 15)
corner1.Parent = playerButton

-- Кнопка "Визуалы"
local visualButton = Instance.new("TextButton")
visualButton.Size = UDim2.new(0.8, 0, 0, 55)
visualButton.Position = UDim2.new(0.1, 0, 0.4, 10)
visualButton.BackgroundColor3 = Color3.fromRGB(200, 180, 255)
visualButton.BackgroundTransparency = 0.3
visualButton.Text = "🎨 Визуалы"
visualButton.TextColor3 = Color3.fromRGB(80, 40, 50)
visualButton.TextScaled = true
visualButton.Font = Enum.Font.GothamBold
visualButton.Parent = mainFrame

local corner2 = Instance.new("UICorner")
corner2.CornerRadius = UDim.new(0, 15)
corner2.Parent = visualButton

-- Кнопка закрытия (крестик) внутри меню
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 35, 0, 35)
closeButton.Position = UDim2.new(1, -45, 0, 5)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
closeButton.BackgroundTransparency = 0.3
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = mainFrame

local cornerClose = Instance.new("UICorner")
cornerClose.CornerRadius = UDim.new(0.5, 0)
cornerClose.Parent = closeButton

-- КРАСИВАЯ КНОПКА ДЛЯ ОТКРЫТИЯ МЕНЮ
local menuButton = Instance.new("ImageButton")
menuButton.Size = UDim2.new(0, 80, 0, 80)
menuButton.Position = UDim2.new(0, 20, 0, 20)
menuButton.BackgroundColor3 = Color3.fromRGB(255, 200, 210)
menuButton.BackgroundTransparency = 0.1
menuButton.Image = "rbxassetid://10924399610" -- Красивый значок сакуры (можно заменить на другой)
menuButton.ImageColor3 = Color3.fromRGB(255, 150, 180)
menuButton.Parent = screenGui

local cornerMenu = Instance.new("UICorner")
cornerMenu.CornerRadius = UDim.new(0.5, 0)
cornerMenu.Parent = menuButton

-- Создаем свечение для кнопки
local glow = Instance.new("ImageLabel")
glow.Size = UDim2.new(1.5, 0, 1.5, 0)
glow.Position = UDim2.new(-0.25, 0, -0.25, 0)
glow.BackgroundTransparency = 1
glow.Image = "rbxassetid://10924399610"
glow.ImageColor3 = Color3.fromRGB(255, 150, 180)
glow.ImageTransparency = 0.7
glow.Parent = menuButton

-- Добавляем частицы вокруг кнопки
local particles = {}
for i = 1, 8 do
    local particle = Instance.new("Frame")
    particle.Size = UDim2.new(0, 5, 0, 5)
    local angle = (i / 8) * math.pi * 2
    local radius = 60
    particle.Position = UDim2.new(0.5, math.cos(angle) * radius - 2.5, 0.5, math.sin(angle) * radius - 2.5)
    particle.BackgroundColor3 = Color3.fromRGB(255, 150, 180)
    particle.BackgroundTransparency = 0.5
    particle.Parent = menuButton
    
    local cornerPart = Instance.new("UICorner")
    cornerPart.CornerRadius = UDim.new(0.5, 0)
    cornerPart.Parent = particle
    
    table.insert(particles, {frame = particle, angle = angle, radius = radius})
end

-- Анимация кнопки и частиц
local menuVisible = false

game:GetService("RunService").RenderStepped:Connect(function()
    local time = tick()
    
    -- Анимация свечения
    glow.ImageTransparency = 0.5 + math.sin(time * 2) * 0.2
    glow.Rotation = time * 30
    
    -- Анимация частиц
    for _, data in pairs(particles) do
        local newAngle = data.angle + time * 0.5
        local x = math.cos(newAngle) * data.radius
        local y = math.sin(newAngle) * data.radius
        data.frame.Position = UDim2.new(0.5, x - 2.5, 0.5, y - 2.5)
        data.frame.BackgroundTransparency = 0.3 + math.sin(time * 2 + data.angle) * 0.2
    end
end)

-- Функция открытия/закрытия меню с анимацией
local function toggleMenu()
    menuVisible = not menuVisible
    mainFrame.Visible = menuVisible
    
    if menuVisible then
        -- Анимация появления
        mainFrame.Size = UDim2.new(0, 0, 0, 0)
        mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        
        local tweenService = game:GetService("TweenService")
        local goal = {
            Size = UDim2.new(0, 350, 0, 450),
            Position = UDim2.new(0.5, -175, 0.5, -225)
        }
        local info = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        local tween = tweenService:Create(mainFrame, info, goal)
        tween:Play()
        
        menuButton.Size = UDim2.new(0, 70, 0, 70)
    else
        -- Анимация закрытия
        local tweenService = game:GetService("TweenService")
        local goal = {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }
        local info = TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In)
        local tween = tweenService:Create(mainFrame, info, goal)
        tween:Play()
        
        menuButton.Size = UDim2.new(0, 80, 0, 80)
    end
end

-- Нажатие на кнопку меню
menuButton.MouseButton1Click:Connect(toggleMenu)

-- Нажатие на крестик в меню
closeButton.MouseButton1Click:Connect(toggleMenu)

-- Меню "Игрок"
local playerFrame = Instance.new("Frame")
playerFrame.Size = UDim2.new(1, 0, 1, 0)
playerFrame.Position = UDim2.new(0, 0, 0, 0)
playerFrame.BackgroundColor3 = Color3.fromRGB(255, 240, 245)
playerFrame.BackgroundTransparency = 0.1
playerFrame.Visible = false
playerFrame.Parent = mainFrame

local sakuraBg2 = createSakuraBackground(playerFrame)

local glassEffect2 = Instance.new("Frame")
glassEffect2.Size = UDim2.new(1, 0, 1, 0)
glassEffect2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
glassEffect2.BackgroundTransparency = 0.7
glassEffect2.Parent = playerFrame

local playerTitle = Instance.new("TextLabel")
playerTitle.Size = UDim2.new(1, 0, 0, 50)
playerTitle.Position = UDim2.new(0, 0, 0, 0)
playerTitle.BackgroundColor3 = Color3.fromRGB(255, 150, 180)
playerTitle.BackgroundTransparency = 0.3
playerTitle.Text = "👤 Игрок"
playerTitle.TextColor3 = Color3.fromRGB(80, 40, 50)
playerTitle.TextScaled = true
playerTitle.Font = Enum.Font.GothamBold
playerTitle.Parent = playerFrame

-- Кнопка назад
local backButtonPlayer = Instance.new("TextButton")
backButtonPlayer.Size = UDim2.new(0, 35, 0, 35)
backButtonPlayer.Position = UDim2.new(0, 10, 0, 8)
backButtonPlayer.BackgroundColor3 = Color3.fromRGB(255, 150, 150)
backButtonPlayer.BackgroundTransparency = 0.3
backButtonPlayer.Text = "←"
backButtonPlayer.TextColor3 = Color3.fromRGB(255, 255, 255)
backButtonPlayer.TextScaled = true
backButtonPlayer.Font = Enum.Font.GothamBold
backButtonPlayer.Parent = playerFrame

local cornerBack = Instance.new("UICorner")
cornerBack.CornerRadius = UDim.new(0.5, 0)
cornerBack.Parent = backButtonPlayer

backButtonPlayer.MouseButton1Click:Connect(function()
    playerFrame.Visible = false
    mainFrame.Visible = true
end)

-- Кнопка "Скорость"
local speedButton = Instance.new("TextButton")
speedButton.Size = UDim2.new(0.8, 0, 0, 55)
speedButton.Position = UDim2.new(0.1, 0, 0.2, 10)
speedButton.BackgroundColor3 = Color3.fromRGB(180, 255, 200)
speedButton.BackgroundTransparency = 0.3
speedButton.Text = "🏃 Скорость: Вкл (50)"
speedButton.TextColor3 = Color3.fromRGB(80, 40, 50)
speedButton.TextScaled = true
speedButton.Font = Enum.Font.GothamBold
speedButton.Parent = playerFrame

local cornerSpeed = Instance.new("UICorner")
cornerSpeed.CornerRadius = UDim.new(0, 15)
cornerSpeed.Parent = speedButton

local speedEnabled = true
speedButton.MouseButton1Click:Connect(function()
    speedEnabled = not speedEnabled
    if speedEnabled then
        speedButton.Text = "🏃 Скорость: Вкл (50)"
        humanoid.WalkSpeed = 50
    else
        speedButton.Text = "🏃 Скорость: Выкл (16)"
        humanoid.WalkSpeed = 16
    end
end)

-- Кнопка "Летать"
local flyButton = Instance.new("TextButton")
flyButton.Size = UDim2.new(0.8, 0, 0, 55)
flyButton.Position = UDim2.new(0.1, 0, 0.45, 10)
flyButton.BackgroundColor3 = Color3.fromRGB(180, 200, 255)
flyButton.BackgroundTransparency = 0.3
flyButton.Text = "🕊️ Летать: Выкл"
flyButton.TextColor3 = Color3.fromRGB(80, 40, 50)
flyButton.TextScaled = true
flyButton.Font = Enum.Font.GothamBold
flyButton.Parent = playerFrame

local cornerFly = Instance.new("UICorner")
cornerFly.CornerRadius = UDim.new(0, 15)
cornerFly.Parent = flyButton

local flyEnabled = false
local flying = false
local bodyVelocity

flyButton.MouseButton1Click:Connect(function()
    flyEnabled = not flyEnabled
    if flyEnabled then
        flyButton.Text = "🕊️ Летать: Вкл"
        flyButton.BackgroundColor3 = Color3.fromRGB(180, 255, 180)
        flying = true
        if character:FindFirstChild("HumanoidRootPart") then
            bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
            bodyVelocity.Velocity = Vector3.new(0, 0, 0)
            bodyVelocity.Parent = character.HumanoidRootPart
        end
    else
        flyButton.Text = "🕊️ Летать: Выкл"
        flyButton.BackgroundColor3 = Color3.fromRGB(180, 200, 255)
        flying = false
        if bodyVelocity then
            bodyVelocity:Destroy()
            bodyVelocity = nil
        end
    end
end)

-- Обработка полета
game:GetService("RunService").RenderStepped:Connect(function()
    if flying and character and character:FindFirstChild("HumanoidRootPart") and bodyVelocity then
        local moveDirection = humanoid.MoveDirection
        if moveDirection.Magnitude > 0 then
            bodyVelocity.Velocity = moveDirection * 50
        else
            bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        end
    end
end)

-- Меню "Визуалы"
local visualFrame = Instance.new("Frame")
visualFrame.Size = UDim2.new(1, 0, 1, 0)
visualFrame.Position = UDim2.new(0, 0, 0, 0)
visualFrame.BackgroundColor3 = Color3.fromRGB(255, 240, 245)
visualFrame.BackgroundTransparency = 0.1
visualFrame.Visible = false
visualFrame.Parent = mainFrame

local sakuraBg3 = createSakuraBackground(visualFrame)

local glassEffect3 = Instance.new("Frame")
glassEffect3.Size = UDim2.new(1, 0, 1, 0)
glassEffect3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
glassEffect3.BackgroundTransparency = 0.7
glassEffect3.Parent = visualFrame

local visualTitle = Instance.new("TextLabel")
visualTitle.Size = UDim2.new(1, 0, 0, 50)
visualTitle.Position = UDim2.new(0, 0, 0, 0)
visualTitle.BackgroundColor3 = Color3.fromRGB(200, 180, 255)
visualTitle.BackgroundTransparency = 0.3
visualTitle.Text = "🎨 Визуалы"
visualTitle.TextColor3 = Color3.fromRGB(80, 40, 50)
visualTitle.TextScaled = true
visualTitle.Font = Enum.Font.GothamBold
visualTitle.Parent = visualFrame

-- Кнопка назад
local backButtonVisual = Instance.new("TextButton")
backButtonVisual.Size = UDim2.new(0, 35, 0, 35)
backButtonVisual.Position = UDim2.new(0, 10, 0, 8)
backButtonVisual.BackgroundColor3 = Color3.fromRGB(255, 150, 150)
backButtonVisual.BackgroundTransparency = 0.3
backButtonVisual.Text = "←"
backButtonVisual.TextColor3 = Color3.fromRGB(255, 255, 255)
backButtonVisual.TextScaled = true
backButtonVisual.Font = Enum.Font.GothamBold
backButtonVisual.Parent = visualFrame

local cornerBackV = Instance.new("UICorner")
cornerBackV.CornerRadius = UDim.new(0.5, 0)
cornerBackV.Parent = backButtonVisual

backButtonVisual.MouseButton1Click:Connect(function()
    visualFrame.Visible = false
    mainFrame.Visible = true
end)

-- Кнопка "Шляпа"
local hatButton = Instance.new("TextButton")
hatButton.Size = UDim2.new(0.8, 0, 0, 55)
hatButton.Position = UDim2.new(0.1, 0, 0.2, 10)
hatButton.BackgroundColor3 = Color3.fromRGB(255, 200, 255)
hatButton.BackgroundTransparency = 0.3
hatButton.Text = "👒 Шляпа: Надеть"
hatButton.TextColor3 = Color3.fromRGB(80, 40, 50)
hatButton.TextScaled = true
hatButton.Font = Enum.Font.GothamBold
hatButton.Parent = visualFrame

local cornerHat = Instance.new("UICorner")
cornerHat.CornerRadius = UDim.new(0, 15)
cornerHat.Parent = hatButton

local hatEnabled = false
local hat = nil
local rainbowConnection = nil

-- Функция создания радужной шляпы самурая
function createSamuraiHat()
    local hatModel = Instance.new("Model")
    hatModel.Name = "SamuraiHat"
    
    -- Основание шляпы
    local base = Instance.new("Part")
    base.Size = Vector3.new(3, 0.3, 3)
    base.Position = Vector3.new(0, 0, 0)
    base.Shape = Enum.PartType.Cylinder
    base.Anchored = false
    base.CanCollide = false
    base.Transparency = 0.3
    base.Parent = hatModel
    
    -- Конус шляпы
    local cone = Instance.new("Part")
    cone.Size = Vector3.new(2.5, 1.5, 2.5)
    cone.Position = Vector3.new(0, 0.8, 0)
    cone.Shape = Enum.PartType.Cylinder
    cone.Anchored = false
    cone.CanCollide = false
    cone.Transparency = 0.3
    cone.Parent = hatModel
    
    -- Верхушка
    local top = Instance.new("Part")
    top.Size = Vector3.new(0.5, 0.5, 0.5)
    top.Position = Vector3.new(0, 1.6, 0)
    top.Shape = Enum.PartType.Ball
    top.Anchored = false
    top.CanCollide = false
    top.Transparency = 0.3
    top.Parent = hatModel
    
    -- Декоративные элементы
    for i = 1, 3 do
        local stripe = Instance.new("Part")
        stripe.Size = Vector3.new(2.8, 0.1, 0.3)
        stripe.Position = Vector3.new(0, 0.15 + (i * 0.3), 0)
        stripe.Anchored = false
        stripe.CanCollide = false
        stripe.Transparency = 0.3
        stripe.Parent = hatModel
        
        local stripe2 = Instance.new("Part")
        stripe2.Size = Vector3.new(0.3, 0.1, 2.8)
        stripe2.Position = Vector3.new(0, 0.15 + (i * 0.3), 0)
        stripe2.Anchored = false
        stripe2.CanCollide = false
        stripe2.Transparency = 0.3
        stripe2.Parent = hatModel
    end
    
    -- Прикрепляем к голове
    local weld = Instance.new("Weld")
    weld.Parent = hatModel
    weld.Part0 = character:FindFirstChild("Head")
    weld.Part1 = base
    weld.C0 = CFrame.new(0, 1.2, 0)
    
    return hatModel
end

hatButton.MouseButton1Click:Connect(function()
    hatEnabled = not hatEnabled
    if hatEnabled then
        hatButton.Text = "👒 Шляпа: Снять"
        hatButton.BackgroundColor3 = Color3.fromRGB(255, 150, 150)
        
        hat = createSamuraiHat()
        hat.Parent = character
        
        local parts = {}
        for _, child in pairs(hat:GetChildren()) do
            if child:IsA("Part") then
                table.insert(parts, child)
            end
        end
        
        rainbowConnection = game:GetService("RunService").RenderStepped:Connect(function()
            if hat and hat.Parent then
                local time = tick()
                for _, part in pairs(parts) do
                    local r = math.sin(time * 0.8 + part.Position.X) * 0.5 + 0.5
                    local g = math.sin(time * 0.8 + part.Position.Y + 2.094) * 0.5 + 0.5
                    local b = math.sin(time * 0.8 + part.Position.Z + 4.188) * 0.5 + 0.5
                    part.Color = Color3.fromRGB(r * 255, g * 255, b * 255)
                end
            end
        end)
    else
        hatButton.Text = "👒 Шляпа: Надеть"
        hatButton.BackgroundColor3 = Color3.fromRGB(255, 200, 255)
        if rainbowConnection then
            rainbowConnection:Disconnect()
            rainbowConnection = nil
        end
        if hat then
            hat:Destroy()
            hat = nil
        end
    end
end)

-- Переключение меню
playerButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    playerFrame.Visible = true
end)

visualButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    visualFrame.Visible = true
end)

-- Обработка респавна
player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    humanoid = character:WaitForChild("Humanoid")
    humanoid.WalkSpeed = 50
    if flying then
        if character:FindFirstChild("HumanoidRootPart") then
            bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
            bodyVelocity.Velocity = Vector3.new(0, 0, 0)
            bodyVelocity.Parent = character.HumanoidRootPart
        end
    end
end)
