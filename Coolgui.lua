--[[
    c00lgui Reborn Rc7 - Mobile Edition
    Работает ТОЛЬКО в играх с бэкдором
    Основано на скрипте от v3rx / C4N0F
    Источник: https://scriptblox.com/script/Universal-Script-c00lgui-reborn-rc7-by-v3rx-38831
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")

-- Определяем, мобильное ли устройство
local isMobile = UserInputService.TouchEnabled and not UserInputService.MouseEnabled

-- Цветовая схема (как в оригинальном c00lgui)
local colors = {
    bg = Color3.fromRGB(0, 0, 0),
    border = Color3.fromRGB(255, 0, 0),
    text = Color3.fromRGB(255, 255, 255),
    accent = Color3.fromRGB(255, 0, 0),
    button = Color3.fromRGB(30, 30, 30)
}

-- Создаём GUI
local gui = Instance.new("ScreenGui")
gui.Name = "c00lgui"
gui.ResetOnSpawn = false
gui.Parent = LocalPlayer.PlayerGui

-- Главное окно
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Parent = gui
mainFrame.BackgroundColor3 = colors.bg
mainFrame.BorderColor3 = colors.border
mainFrame.BorderSizePixel = 3
mainFrame.Position = isMobile and UDim2.new(0.05, 0, 0.1, 0) or UDim2.new(0.3, 0, 0.2, 0)
mainFrame.Size = isMobile and UDim2.new(0.9, 0, 0.8, 0) or UDim2.new(0, 400, 0, 500)
mainFrame.Active = true
mainFrame.Draggable = not isMobile -- На телефоне перетаскивание отключено

-- Заголовок
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Parent = mainFrame
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = colors.bg
title.BorderColor3 = colors.border
title.BorderSizePixel = 2
title.Text = "c00lgui Reborn Rc7"
title.TextColor3 = colors.text
title.TextSize = isMobile and 20 or 16
title.Font = Enum.Font.SourceSansBold
title.Parent = mainFrame

-- Кнопка закрытия (для мобильных - переключатель)
local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleBtn"
toggleBtn.Parent = mainFrame
toggleBtn.Size = UDim2.new(0, 60, 0, 35)
toggleBtn.Position = UDim2.new(1, -65, 0, 0)
toggleBtn.BackgroundColor3 = colors.bg
toggleBtn.BorderColor3 = colors.border
toggleBtn.BorderSizePixel = 2
toggleBtn.Text = isMobile and "☰" or "_"
toggleBtn.TextColor3 = colors.text
toggleBtn.TextSize = 18
toggleBtn.Font = Enum.Font.SourceSansBold

local function toggleGUI()
    mainFrame.Visible = not mainFrame.Visible
    toggleBtn.Text = mainFrame.Visible and (isMobile and "☰" or "_") or (isMobile and "☰" or "□")
end

toggleBtn.MouseButton1Click:Connect(toggleGUI)

-- Создаём вкладки
local tabs = {}
local tabNames = {"Главная", "Сканер", "Скрипты", "Настройки"}
local tabButtons = {}
local tabFrames = {}

-- Контейнер для вкладок
local tabContainer = Instance.new("Frame")
tabContainer.Name = "TabContainer"
tabContainer.Parent = mainFrame
tabContainer.Size = UDim2.new(1, 0, 0, 40)
tabContainer.Position = UDim2.new(0, 0, 0, 35)
tabContainer.BackgroundColor3 = colors.bg
tabContainer.BorderColor3 = colors.border
tabContainer.BorderSizePixel = 2

-- Создаём вкладки
for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Name = "Tab_" .. name
    btn.Parent = tabContainer
    btn.Size = UDim2.new(1 / #tabNames, -2, 1, -2)
    btn.Position = UDim2.new((i - 1) / #tabNames, 1, 0, 1)
    btn.BackgroundColor3 = colors.button
    btn.BorderColor3 = colors.border
    btn.BorderSizePixel = 1
    btn.Text = name
    btn.TextColor3 = colors.text
    btn.TextSize = isMobile and 16 or 14
    btn.Font = Enum.Font.SourceSansBold
    tabButtons[i] = btn
    
    -- Контент вкладки
    local frame = Instance.new("ScrollingFrame")
    frame.Name = "Content_" .. name
    frame.Parent = mainFrame
    frame.Size = UDim2.new(1, -10, 1, -90)
    frame.Position = UDim2.new(0, 5, 0, 80)
    frame.BackgroundColor3 = colors.bg
    frame.BorderColor3 = colors.border
    frame.BorderSizePixel = 2
    frame.CanvasSize = UDim2.new(0, 0, 0, 0)
    frame.ScrollBarThickness = 4
    frame.Visible = (i == 1)
    tabFrames[i] = frame
    
    btn.MouseButton1Click:Connect(function()
        for j, f in ipairs(tabFrames) do
            f.Visible = (j == i)
            tabButtons[j].BackgroundColor3 = (j == i) and colors.accent or colors.button
        end
    end)
end

-- ============================================================
-- ВКЛАДКА 1: ГЛАВНАЯ
-- ============================================================
local mainTab = tabFrames[1]
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 4)
layout.Parent = mainTab

local function addButton(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, isMobile and 50 or 35)
    btn.BackgroundColor3 = colors.button
    btn.BorderColor3 = colors.border
    btn.BorderSizePixel = 2
    btn.Text = text
    btn.TextColor3 = colors.text
    btn.TextSize = isMobile and 18 or 14
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = parent
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function addLabel(parent, text)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -10, 0, isMobile and 30 or 25)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = colors.text
    lbl.TextSize = isMobile and 14 or 12
    lbl.Font = Enum.Font.SourceSans
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent
    return lbl
end

addLabel(mainTab, "⚡ Быстрые действия")
addButton(mainTab, "📱 Инжект скрипта", function()
    -- Простой инжект
    local scriptText = "print('c00lgui активирован!')"
    loadstring(scriptText)()
end)

addButton(mainTab, "🔍 Найти бэкдоры", function()
    -- Запускаем сканер
    local success, result = pcall(function()
        return require(script:FindFirstChild("Scanner"))
    end)
    if not success then
        addLabel(mainTab, "❌ Сканер не найден")
    end
end)

addButton(mainTab, "💀 Kill All", function()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local humanoid = player.Character:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.Health = 0
            end
        end
    end
end)

-- ============================================================
-- ВКЛАДКА 2: СКАНЕР БЭКДОРОВ
-- ============================================================
local scanTab = tabFrames[2]

addLabel(scanTab, "🔍 Сканирование удалённых событий")
addLabel(scanTab, "Ищет потенциальные бэкдоры в игре...")

local function scanRemotes()
    local found = 0
    local results = {}
    
    local function checkObject(obj, path)
        if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
            local name = obj.Name:lower()
            local suspicious = false
            local reason = ""
            
            if name:match("backdoor") or name:match("admin") or name:match("exploit") or 
               name:match("exec") or name:match("loadstring") or name:match("cmd") then
                suspicious = true
                reason = "Подозрительное имя"
            end
            
            if obj:IsA("RemoteEvent") and obj.OnServerEvent then
                suspicious = true
                reason = "OnServerEvent доступен"
            end
            
            if obj:IsA("RemoteFunction") and obj.OnServerInvoke then
                suspicious = true
                reason = "OnServerInvoke доступен"
            end
            
            if suspicious then
                found = found + 1
                table.insert(results, {
                    name = obj:GetFullName(),
                    type = obj.ClassName,
                    reason = reason,
                    obj = obj
                })
            end
        end
        
        -- Рекурсивный обход
        for _, child in ipairs(obj:GetChildren()) do
            checkObject(child, path .. "/" .. child.Name)
        end
    end
    
    -- Сканируем основные сервисы
    local services = {
        game:GetService("ReplicatedStorage"),
        game:GetService("ServerStorage"),
        workspace,
        game:GetService("Players")
    }
    
    for _, service in ipairs(services) do
        pcall(function()
            checkObject(service, service.Name)
        end)
    end
    
    -- Показываем результаты
    if found == 0 then
        addLabel(scanTab, "✅ Бэкдоров не найдено")
    else
        addLabel(scanTab, "🔴 Найдено бэкдоров: " .. found)
        for _, result in ipairs(results) do
            local btn = addButton(scanTab, "📡 " .. result.name .. " (" .. result.type .. ")", function()
                -- Пытаемся вызвать бэкдор
                if result.obj:IsA("RemoteEvent") then
                    result.obj:FireServer("print('c00lgui activated!')")
                elseif result.obj:IsA("RemoteFunction") then
                    result.obj:InvokeServer("print('c00lgui activated!')")
                end
            end)
        end
    end
    
    -- Обновляем размер Canvas
    scanTab.CanvasSize = UDim2.new(0, 0, 0, #scanTab:GetChildren() * 40)
end

addButton(scanTab, "🚀 Начать сканирование", scanRemotes)

-- ============================================================
-- ВКЛАДКА 3: СКРИПТЫ
-- ============================================================
local scriptsTab = tabFrames[3]

addLabel(scriptsTab, "📜 Быстрые скрипты")

addButton(scriptsTab, "🚀 Бесконечный прыжок", function()
    local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.JumpPower = 100
        humanoid.WalkSpeed = 50
    end
end)

addButton(scriptsTab, "🛡️ God Mode (клиентский)", function()
    local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
    end
end)

addButton(scriptsTab, "👁️ ESP (очень простой)", function()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local highlight = Instance.new("Highlight")
            highlight.Adornee = player.Character
            highlight.FillColor = Color3.fromRGB(255, 0, 0)
            highlight.FillTransparency = 0.5
            highlight.Parent = player.Character
        end
    end
end)

-- ============================================================
-- ВКЛАДКА 4: НАСТРОЙКИ
-- ============================================================
local settingsTab = tabFrames[4]

addLabel(settingsTab, "⚙️ Настройки GUI")

addButton(settingsTab, "🔘 Скрыть/Показать GUI", toggleGUI)

addButton(settingsTab, isMobile and "📱 Мобильный режим ON" or "💻 ПК режим ON", function()
    -- Переключение между режимами
    local newSize = isMobile and UDim2.new(0, 400, 0, 500) or UDim2.new(0.9, 0, 0.8, 0)
    mainFrame.Size = newSize
    isMobile = not isMobile
end)

addLabel(settingsTab, "ℹ️ Информация")
addLabel(settingsTab, "c00lgui Reborn Rc7")
addLabel(settingsTab, "Работает только в играх с бэкдором")
addLabel(settingsTab, "Для телефонов и ПК")

-- ============================================================
-- ЗАПУСК СКАНЕРА ПРИ СТАРТЕ
-- ============================================================
task.wait(1)
scanRemotes()

-- ============================================================
-- БЭКДОР-СКАНЕР (require скрипт)
-- ============================================================
-- Это отдельный модуль, который может быть вызван через require
-- Если он есть в игре, он будет использован
local scannerScript = Instance.new("ModuleScript")
scannerScript.Name = "Scanner"
scannerScript.Parent = script

local scannerCode = [[
return function()
    print("c00lgui scanner loaded!")
    return "Scanner active"
end
]]
scannerScript.Source = scannerCode

-- ============================================================
-- АВТОМАТИЧЕСКАЯ АДАПТАЦИЯ ПОД ТЕЛЕФОН
-- ============================================================
if isMobile then
    -- Увеличиваем все кнопки
    for _, btn in ipairs(gui:GetDescendants()) do
        if btn:IsA("TextButton") then
            btn.TextSize = math.max(btn.TextSize, 18)
        end
    end
end

print("c00lgui Reborn Rc7 loaded!")
print("Мобильный режим:", isMobile)
