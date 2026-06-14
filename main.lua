-- ============================================================
--  PHUCMAX UI LIBRARY - PHẦN 1
--  Khung chính + Title Bar + Tab Bar
--  Phong cách: iOS Modern, Animation Scale, Viền Gradient
-- ============================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

-- ============================================================
--  CONFIG
-- ============================================================
local CONFIG = {
    -- Tên
    Title = "PHUCMAX",
    SubTitle = "by Tên Mày", -- ĐỔI TÊN MÀY VÔ ĐÂY
    
    -- Màu sắc
    BackgroundColor = Color3.fromRGB(15, 15, 20),     -- Đen
    SecondaryColor = Color3.fromRGB(25, 25, 35),      -- Đen nhạt
    PrimaryColor = Color3.fromRGB(0, 150, 255),       -- Xanh dương
    PrimaryDark = Color3.fromRGB(0, 80, 180),         -- Xanh dương đậm
    TextColor = Color3.fromRGB(255, 255, 255),        -- Trắng
    SubTextColor = Color3.fromRGB(150, 150, 150),     -- Xám
    
    -- Kích thước
    MenuWidth = 280,          -- 1/3 màn hình
    MenuHeight = 420,
    TitleHeight = 55,
    SubTitleHeight = 20,
    TabWidth = 70,
    TabHeight = 45,
    ContentWidth = 195,
    CornerRadius = 18,
    BorderThickness = 2.5,
    
    -- Animation
    AnimSpeed = 0.35,
    AnimStyle = Enum.EasingStyle.Quart,
    AnimDirection = Enum.EasingDirection.Out,
    
    -- Icon Tab (ID ảnh từ Roblox)
    TabIcons = {
        Combat = "rbxassetid://7733968884",  -- Kiếm
        Farm = "rbxassetid://7733968981",    -- Cuốc
        Misc = "rbxassetid://7733969100",    -- Bánh răng
        Aimbot = "rbxassetid://7733969200",  -- Mục tiêu
        ESP = "rbxassetid://7733969300",     -- Mắt
    },
    
    -- Icon toggle button
    ToggleIcon = "rbxassetid://7733969400",  -- Logo tròn
}

-- ============================================================
--  GRADIENT BORDER SYSTEM
-- ============================================================
local GradientBorder = {}
GradientBorder.__index = GradientBorder

function GradientBorder.new(parent, size, position, cornerRadius, thickness)
    local self = setmetatable({}, GradientBorder)
    
    -- Container cho border
    local container = Instance.new("Frame")
    container.Size = size
    container.Position = position or UDim2.new(0, 0, 0, 0)
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.Parent = parent
    
    -- Tạo 4 cạnh viền riêng biệt để tạo hiệu ứng gradient chạy
    self.Lines = {}
    
    -- Cạnh trên
    local top = Instance.new("Frame")
    top.Size = UDim2.new(1, 0, 0, thickness)
    top.Position = UDim2.new(0, 0, 0, 0)
    top.BackgroundColor3 = CONFIG.PrimaryColor
    top.BorderSizePixel = 0
    top.Parent = container
    self.Lines.Top = top
    
    -- Cạnh dưới
    local bottom = Instance.new("Frame")
    bottom.Size = UDim2.new(1, 0, 0, thickness)
    bottom.Position = UDim2.new(0, 0, 1, -thickness)
    bottom.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    bottom.BorderSizePixel = 0
    bottom.Parent = container
    self.Lines.Bottom = bottom
    
    -- Cạnh trái
    local left = Instance.new("Frame")
    left.Size = UDim2.new(0, thickness, 1, 0)
    left.Position = UDim2.new(0, 0, 0, 0)
    left.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    left.BorderSizePixel = 0
    left.Parent = container
    self.Lines.Left = left
    
    -- Cạnh phải
    local right = Instance.new("Frame")
    right.Size = UDim2.new(0, thickness, 1, 0)
    right.Position = UDim2.new(1, -thickness, 0, 0)
    right.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    right.BorderSizePixel = 0
    right.Parent = container
    self.Lines.Right = right
    
    -- Bo góc cho container (dùng UIStroke thay vì UICorner để đẹp hơn)
    local uicorner = Instance.new("UICorner")
    uicorner.CornerRadius = UDim.new(0, cornerRadius)
    uicorner.Parent = container
    
    -- Hiệu ứng gradient chạy
    self.Phase = 0
    self.Container = container
    
    -- Update connection
    self.Connection = RunService.RenderStepped:Connect(function(dt)
        self.Phase = self.Phase + dt * 2  -- Tốc độ chạy
        
        -- Tính màu gradient dựa trên phase
        local sin1 = (math.sin(self.Phase) + 1) / 2
        local sin2 = (math.sin(self.Phase + math.pi/2) + 1) / 2
        local sin3 = (math.sin(self.Phase + math.pi) + 1) / 2
        local sin4 = (math.sin(self.Phase + math.pi*1.5) + 1) / 2
        
        -- Cập nhật màu các cạnh
        top.BackgroundColor3 = Color3.new(
            CONFIG.PrimaryColor.R * sin1 + CONFIG.BackgroundColor.R * (1 - sin1),
            CONFIG.PrimaryColor.G * sin1 + CONFIG.BackgroundColor.G * (1 - sin1),
            CONFIG.PrimaryColor.B * sin1 + CONFIG.BackgroundColor.B * (1 - sin1)
        )
        
        right.BackgroundColor3 = Color3.new(
            CONFIG.PrimaryColor.R * sin2 + CONFIG.BackgroundColor.R * (1 - sin2),
            CONFIG.PrimaryColor.G * sin2 + CONFIG.BackgroundColor.G * (1 - sin2),
            CONFIG.PrimaryColor.B * sin2 + CONFIG.BackgroundColor.B * (1 - sin2)
        )
        
        bottom.BackgroundColor3 = Color3.new(
            CONFIG.PrimaryColor.R * sin3 + CONFIG.BackgroundColor.R * (1 - sin3),
            CONFIG.PrimaryColor.G * sin3 + CONFIG.BackgroundColor.G * (1 - sin3),
            CONFIG.PrimaryColor.B * sin3 + CONFIG.BackgroundColor.B * (1 - sin3)
        )
        
        left.BackgroundColor3 = Color3.new(
            CONFIG.PrimaryColor.R * sin4 + CONFIG.BackgroundColor.R * (1 - sin4),
            CONFIG.PrimaryColor.G * sin4 + CONFIG.BackgroundColor.G * (1 - sin4),
            CONFIG.PrimaryColor.B * sin4 + CONFIG.BackgroundColor.B * (1 - sin4)
        )
    end)
    
    return self
end

function GradientBorder:Destroy()
    if self.Connection then
        self.Connection:Disconnect()
    end
    self.Container:Destroy()
end

-- ============================================================
--  GRADIENT TEXT SYSTEM
-- ============================================================
local GradientText = {}
GradientText.__index = GradientText

function GradientText.new(parent, size, position, text, fontSize, font)
    local self = setmetatable({}, GradientText)
    
    -- Container
    local container = Instance.new("Frame")
    container.Size = size
    container.Position = position or UDim2.new(0, 0, 0, 0)
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.Parent = parent
    
    -- Text label
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextSize = fontSize or 18
    label.Font = font or Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = CONFIG.TextColor
    label.Parent = container
    
    -- Hiệu ứng gradient text (đổi màu theo thời gian)
    self.Label = label
    self.Phase = math.random() * math.pi * 2
    
    self.Connection = RunService.RenderStepped:Connect(function(dt)
        self.Phase = self.Phase + dt * 1.5
        local t = (math.sin(self.Phase) + 1) / 2
        
        label.TextColor3 = Color3.new(
            CONFIG.PrimaryColor.R * t + CONFIG.BackgroundColor.R * (1 - t),
            CONFIG.PrimaryColor.G * t + CONFIG.BackgroundColor.G * (1 - t),
            CONFIG.PrimaryColor.B * t + CONFIG.BackgroundColor.B * (1 - t)
        )
    end)
    
    return self
end

function GradientText:Destroy()
    if self.Connection then
        self.Connection:Disconnect()
    end
    self.Label.Parent:Destroy()
end

-- ============================================================
--  DRAG SYSTEM
-- ============================================================
local function makeDraggable(frame, dragHandle)
    local dragging = false
    local startPos = nil
    local startMouse = nil
    
    dragHandle = dragHandle or frame
    
    dragHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            startPos = frame.Position
            startMouse = input.Position
        end
    end)
    
    UserInputService.TouchMoved:Connect(function(input)
        if not dragging then return end
        local delta = input.Position - startMouse
        frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end)
    
    UserInputService.TouchEnded:Connect(function()
        dragging = false
    end)
end

-- ============================================================
--  TWEEN HELPER
-- ============================================================
local function createTween(obj, props, duration, easing, direction)
    local tweenInfo = TweenInfo.new(
        duration or CONFIG.AnimSpeed,
        easing or CONFIG.AnimStyle,
        direction or CONFIG.AnimDirection
    )
    local tween = TweenService:Create(obj, tweenInfo, props)
    tween:Play()
    return tween
end

-- ============================================================
--  MAIN UI CONSTRUCTOR
-- ============================================================
local PhucMaxUI = {}

function PhucMaxUI:CreateWindow()
    local window = {}
    
    -- ========================================
    --  SCREEN GUI
    -- ========================================
    local gui = Instance.new("ScreenGui")
    gui.Name = "PhucMaxUI"
    gui.Parent = CoreGui
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    -- ========================================
    --  TOGGLE BUTTON (NÚT BẬT/TẮT UI)
    -- ========================================
    local toggleButton = Instance.new("Frame")
    toggleButton.Name = "ToggleButton"
    toggleButton.Size = UDim2.new(0, 50, 0, 50)
    toggleButton.Position = UDim2.new(0, 15, 0.5, -25)  -- Giữa bên trái
    toggleButton.BackgroundTransparency = 1
    toggleButton.BorderSizePixel = 0
    toggleButton.Parent = gui
    
    -- Viền gradient cho nút toggle
    local toggleBorder = GradientBorder.new(
        toggleButton,
        UDim2.new(1, 0, 1, 0),
        UDim2.new(0, 0, 0, 0),
        30,  -- Corner radius (tròn hoàn toàn)
        CONFIG.BorderThickness
    )
    
    -- Ảnh background nút toggle
    local toggleImage = Instance.new("ImageLabel")
    toggleImage.Size = UDim2.new(1, -6, 1, -6)
    toggleImage.Position = UDim2.new(0, 3, 0, 3)
    toggleImage.BackgroundColor3 = CONFIG.BackgroundColor
    toggleImage.BackgroundTransparency = 0.5
    toggleImage.Image = CONFIG.ToggleIcon
    toggleImage.ScaleType = Enum.ScaleType.Fit
    toggleImage.BorderSizePixel = 0
    toggleImage.Parent = toggleButton
    
    local toggleImageCorner = Instance.new("UICorner")
    toggleImageCorner.CornerRadius = UDim.new(0, 30)
    toggleImageCorner.Parent = toggleImage
    
    -- Chữ trong nút toggle
    local toggleLabel = Instance.new("TextLabel")
    toggleLabel.Size = UDim2.new(1, 0, 1, 0)
    toggleLabel.BackgroundTransparency = 1
    toggleLabel.Text = "🔽"
    toggleLabel.TextSize = 18
    toggleLabel.Font = Enum.Font.GothamBold
    toggleLabel.TextColor3 = CONFIG.PrimaryColor
    toggleLabel.Parent = toggleButton
    
    -- Draggable cho nút toggle
    makeDraggable(toggleButton)
    
    -- ========================================
    --  MAIN MENU FRAME
    -- ========================================
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, CONFIG.MenuWidth, 0, CONFIG.MenuHeight)
    mainFrame.Position = UDim2.new(0.5, -CONFIG.MenuWidth/2, 0.3, 0)
    mainFrame.BackgroundColor3 = CONFIG.BackgroundColor
    mainFrame.BackgroundTransparency = 0.05
    mainFrame.BorderSizePixel = 0
    mainFrame.Visible = true
    mainFrame.Parent = gui
    
    -- Scale ban đầu = 0 (để animate từ nhỏ ra)
    mainFrame.Size = UDim2.new(0, 0, 0, 0)
    mainFrame.Position = UDim2.new(0.5, 0, 0.4, 0)
    
    -- Viền gradient cho menu chính
    local mainBorder = GradientBorder.new(
        mainFrame,
        UDim2.new(1, 0, 1, 0),
        UDim2.new(0, 0, 0, 0),
        CONFIG.CornerRadius,
        CONFIG.BorderThickness
    )
    
    -- Corner cho main frame
    local mainCorner = Instance.new("UICorner")
    mainCorner.CornerRadius = UDim.new(0, CONFIG.CornerRadius)
    mainCorner.Parent = mainFrame
    
    -- ========================================
    --  TITLE BAR
    -- ========================================
    local titleBar = Instance.new("Frame")
    titleBar.Name = "TitleBar"
    titleBar.Size = UDim2.new(1, 0, 0, CONFIG.TitleHeight)
    titleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    titleBar.BackgroundTransparency = 0.3
    titleBar.BorderSizePixel = 0
    titleBar.Parent = mainFrame
    
    -- Title lớn "PHUCMAX"
    local titleText = GradientText.new(
        titleBar,
        UDim2.new(1, -CONFIG.TabWidth - 50, 0, 32),
        UDim2.new(0, CONFIG.TabWidth + 10, 0, 8),
        CONFIG.Title,
        20,
        Enum.Font.GothamBlack
    )
    
    -- Subtitle nhỏ "by Tên Mày"
    local subtitleText = Instance.new("TextLabel")
    subtitleText.Size = UDim2.new(1, -CONFIG.TabWidth - 50, 0, 16)
    subtitleText.Position = UDim2.new(0, CONFIG.TabWidth + 10, 0, 34)
    subtitleText.BackgroundTransparency = 1
    subtitleText.Text = CONFIG.SubTitle
    subtitleText.TextColor3 = CONFIG.SubTextColor
    subtitleText.TextSize = 11
    subtitleText.Font = Enum.Font.Gotham
    subtitleText.TextXAlignment = Enum.TextXAlignment.Left
    subtitleText.Parent = titleBar
    
    -- Close button
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 28, 0, 28)
    closeBtn.Position = UDim2.new(1, -35, 0, 13)
    closeBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    closeBtn.BackgroundTransparency = 0.8
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = CONFIG.TextColor
    closeBtn.TextSize = 16
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.BorderSizePixel = 0
    closeBtn.Parent = titleBar
    
    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 14)
    closeCorner.Parent = closeBtn
    
    -- Minimize button
    local minimizeBtn = Instance.new("TextButton")
    minimizeBtn.Size = UDim2.new(0, 28, 0, 28)
    minimizeBtn.Position = UDim2.new(1, -68, 0, 13)
    minimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
    minimizeBtn.BackgroundTransparency = 0.8
    minimizeBtn.Text = "─"
    minimizeBtn.TextColor3 = CONFIG.TextColor
    minimizeBtn.TextSize = 16
    minimizeBtn.Font = Enum.Font.GothamBold
    minimizeBtn.BorderSizePixel = 0
    minimizeBtn.Parent = titleBar
    
    local minimizeCorner = Instance.new("UICorner")
    minimizeCorner.CornerRadius = UDim.new(0, 14)
    minimizeCorner.Parent = minimizeBtn
    
    -- ========================================
    --  TAB BAR (BÊN TRÁI)
    -- ========================================
    local tabBar = Instance.new("Frame")
    tabBar.Name = "TabBar"
    tabBar.Size = UDim2.new(0, CONFIG.TabWidth, 1, -CONFIG.TitleHeight)
    tabBar.Position = UDim2.new(0, 0, 0, CONFIG.TitleHeight)
    tabBar.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    tabBar.BackgroundTransparency = 0.2
    tabBar.BorderSizePixel = 0
    tabBar.Parent = mainFrame
    
    -- Viền phải cho tab bar
    local tabBarSeparator = Instance.new("Frame")
    tabBarSeparator.Size = UDim2.new(0, 1, 1, -20)
    tabBarSeparator.Position = UDim2.new(1, -1, 0, 10)
    tabBarSeparator.BackgroundColor3 = CONFIG.PrimaryColor
    tabBarSeparator.BackgroundTransparency = 0.6
    tabBarSeparator.BorderSizePixel = 0
    tabBarSeparator.Parent = tabBar
    
    -- Tab list layout
    local tabList = Instance.new("UIListLayout")
    tabList.SortOrder = Enum.SortOrder.LayoutOrder
    tabList.Padding = UDim.new(0, 5)
    tabList.HorizontalAlignment = Enum.HorizontalAlignment.Center
    tabList.Parent = tabBar
    
    -- Padding cho tab bar
    local tabPadding = Instance.new("UIPadding")
    tabPadding.PaddingTop = UDim.new(0, 10)
    tabPadding.PaddingLeft = UDim.new(0, 5)
    tabPadding.PaddingRight = UDim.new(0, 5)
    tabPadding.Parent = tabBar
    
    -- ========================================
    --  CONTENT AREA (BÊN PHẢI)
    -- ========================================
    local contentArea = Instance.new("ScrollingFrame")
    contentArea.Name = "ContentArea"
    contentArea.Size = UDim2.new(1, -CONFIG.TabWidth - 5, 1, -CONFIG.TitleHeight - 10)
    contentArea.Position = UDim2.new(0, CONFIG.TabWidth + 3, 0, CONFIG.TitleHeight + 5)
    contentArea.BackgroundTransparency = 1
    contentArea.BorderSizePixel = 0
    contentArea.ScrollBarThickness = 2
    contentArea.ScrollBarImageColor3 = CONFIG.PrimaryColor
    contentArea.ScrollBarImageTransparency = 0.5
    contentArea.CanvasSize = UDim2.new(0, 0, 0, 0)
    contentArea.Parent = mainFrame
    
    local contentList = Instance.new("UIListLayout")
    contentList.SortOrder = Enum.SortOrder.LayoutOrder
    contentList.Padding = UDim.new(0, 8)
    contentList.Parent = contentArea
    
    -- ========================================
    --  ANIMATION: Scale từ nhỏ ra
    -- ========================================
    local function animateShow()
        -- Set vị trí đích
        mainFrame.Position = UDim2.new(0.5, -CONFIG.MenuWidth/2, 0.3, 0)
        -- Scale từ 0 -> kích thước thật
        createTween(mainFrame, {
            Size = UDim2.new(0, CONFIG.MenuWidth, 0, CONFIG.MenuHeight)
        }, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end
    
    local function animateHide()
        createTween(mainFrame, {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.4, 0)
        }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    end
    
    -- ========================================
    --  TOGGLE MENU
    -- ========================================
    local menuVisible = true
    
    toggleButton.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            menuVisible = not menuVisible
            if menuVisible then
                animateShow()
                toggleLabel.Text = "🔼"
            else
                animateHide()
                toggleLabel.Text = "🔽"
            end
        end
    end)
    
    closeBtn.MouseButton1Click:Connect(function()
        menuVisible = false
        animateHide()
        toggleLabel.Text = "🔽"
    end)
    
    -- Show menu ban đầu
    spawn(function()
        wait(0.5)
        animateShow()
    end)
    
    -- Draggable cho menu chính (kéo bằng title bar)
    makeDraggable(mainFrame, titleBar)
    
    -- ========================================
    --  TAB SYSTEM
    -- ========================================
    local tabs = {}
    local currentTab = nil
    
    function window:CreateTab(tabName, iconId)
        local tab = {}
        tab.Name = tabName
        tab.Active = false
        
        -- Tab button (trong tab bar)
        local tabButton = Instance.new("Frame")
        tabButton.Name = tabName .. "_Tab"
        tabButton.Size = UDim2.new(1, -10, 0, CONFIG.TabHeight)
        tabButton.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
        tabButton.BackgroundTransparency = 0.5
        tabButton.BorderSizePixel = 0
        tabButton.LayoutOrder = #tabs + 1
        tabButton.Parent = tabBar
        
        local tabCorner = Instance.new("UICorner")
        tabCorner.CornerRadius = UDim.new(0, 12)
        tabCorner.Parent = tabButton
        
        -- Icon tab (dùng ImageLabel với ID ảnh)
        local tabIcon = Instance.new("ImageLabel")
        tabIcon.Size = UDim2.new(0, 28, 0, 28)
        tabIcon.Position = UDim2.new(0.5, -14, 0, 3)
        tabIcon.BackgroundTransparency = 1
        tabIcon.Image = iconId or CONFIG.TabIcons.Combat
        tabIcon.ScaleType = Enum.ScaleType.Fit
        tabIcon.BorderSizePixel = 0
        tabIcon.Parent = tabButton
        
        -- Tên tab (nhỏ dưới icon)
        local tabLabel = Instance.new("TextLabel")
        tabLabel.Size = UDim2.new(1, 0, 0, 14)
        tabLabel.Position = UDim2.new(0, 0, 0, 32)
        tabLabel.BackgroundTransparency = 1
        tabLabel.Text = tabName
        tabLabel.TextColor3 = CONFIG.SubTextColor
        tabLabel.TextSize = 9
        tabLabel.Font = Enum.Font.Gotham
        tabLabel.Parent = tabButton
        
        -- Content page cho tab này
        local tabContent = Instance.new("Frame")
        tabContent.Name = tabName .. "_Content"
        tabContent.Size = UDim2.new(1, 0, 1, 0)
        tabContent.BackgroundTransparency = 1
        tabContent.Visible = false
        tabContent.Parent = contentArea
        
        local tabContentList = Instance.new("UIListLayout")
        tabContentList.SortOrder = Enum.SortOrder.LayoutOrder
        tabContentList.Padding = UDim.new(0, 5)
        tabContentList.Parent = tabContent
        
        -- Click handler
        tabButton.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch then
                self:SelectTab(tab)
            end
        end)
        
        function self:SelectTab(tab)
            -- Deactivate all tabs
            for _, t in pairs(tabs) do
                t.Active = false
                t.Content.Visible = false
                t.Button.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
                t.Button.BackgroundTransparency = 0.5
                t.Label.TextColor3 = CONFIG.SubTextColor
            end
            
            -- Activate selected tab
            tab.Active = true
            tab.Content.Visible = true
            tab.Button.BackgroundColor3 = CONFIG.PrimaryColor
            tab.Button.BackgroundTransparency = 0.7
            tab.Label.TextColor3 = CONFIG.TextColor
            
            currentTab = tab
        end
        
        tab.Button = tabButton
        tab.Icon = tabIcon
        tab.Label = tabLabel
        tab.Content = tabContent
        tab.ContentList = tabContentList
        
        tabs[tabName] = tab
        
        -- Auto-select tab đầu tiên
        if #tabs == 1 then
            self:SelectTab(tab)
        end
        
        return tab
    end
    
    -- ========================================
    --  LƯU TRỮ THAM CHIẾU
    -- ========================================
    window.Gui = gui
    window.MainFrame = mainFrame
    window.TitleBar = titleBar
    window.TabBar = tabBar
    window.ContentArea = contentArea
    window.ToggleButton = toggleButton
    window.Tabs = tabs
    window.Config = CONFIG
    
    -- Methods
    window.Show = animateShow
    window.Hide = animateHide
    window.AnimateShow = animateShow
    window.AnimateHide = animateHide
    
    return window
end

-- ============================================================
--  EXPORT
-- ============================================================
return PhucMaxUI