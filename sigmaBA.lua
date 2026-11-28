
--==============================================================
-- sigmaBA UI v1.1
-- Original Roblox UI Library
-- Custom Roblox Style | Mobile + PC
--==============================================================

local sigmaBA = {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer

local Theme = {
    Background = Color3.fromRGB(19, 20, 25),
    Panel = Color3.fromRGB(27, 29, 36),
    Panel2 = Color3.fromRGB(35, 37, 46),
    Accent = Color3.fromRGB(105, 125, 255),
    Text = Color3.fromRGB(245, 246, 250),
    Muted = Color3.fromRGB(155, 160, 175),
    Border = Color3.fromRGB(55, 58, 70),
    Success = Color3.fromRGB(75, 205, 135),
    Danger = Color3.fromRGB(235, 85, 95)
}

local function Create(className, properties, parent)
    local object = Instance.new(className)

    for property, value in pairs(properties or {}) do
        object[property] = value
    end

    object.Parent = parent
    return object
end

local function Round(object, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius or 10)
    }, object)
end

local function Stroke(object, color, transparency)
    Create("UIStroke", {
        Color = color or Theme.Border,
        Transparency = transparency or 0,
        Thickness = 1
    }, object)
end

local function Tween(object, properties, duration)
    TweenService:Create(
        object,
        TweenInfo.new(
            duration or 0.18,
            Enum.EasingStyle.Quart,
            Enum.EasingDirection.Out
        ),
        properties
    ):Play()
end

local function MakeLabel(parent, text, size, color, font)
    return Create("TextLabel", {
        BackgroundTransparency = 1,
        Text = text or "",
        TextColor3 = color or Theme.Text,
        TextSize = size or 14,
        Font = font or Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Size = UDim2.new(1, 0, 0, 24)
    }, parent)
end

function sigmaBA:CreateWindow(options)
    options = options or {}

    local Window = {}
    Window.Tabs = {}
    Window.ActiveTab = nil
    Window.Destroyed = false

    local playerGui = Player:WaitForChild("PlayerGui")

    local gui = Create("ScreenGui", {
        Name = "sigmaBA_UI",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }, playerGui)

    Window.Gui = gui

    local floating = Create("TextButton", {
        Name = "sigmaBA_Floating",
        Size = UDim2.fromOffset(54, 54),
        Position = UDim2.new(0, 18, 0.5, -27),
        BackgroundColor3 = Theme.Accent,
        Text = "S",
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 24,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false,
        ZIndex = 20
    }, gui)

    Round(floating, 18)
    Stroke(floating, Color3.fromRGB(170, 180, 255), 0.25)

    local main = Create("Frame", {
        Name = "MainWindow",
        Size = UDim2.new(0.92, 0, 0.72, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        ClipsDescendants = true
    }, gui)

    Round(main, 14)
    Stroke(main, Theme.Border)

    Create("UISizeConstraint", {
        MinSize = Vector2.new(260, 260),
        MaxSize = Vector2.new(560, 430)
    }, main)

    local topbar = Create("Frame", {
        Name = "Topbar",
        Size = UDim2.new(1, 0, 0, 54),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0
    }, main)

    local title = MakeLabel(
        topbar,
        options.Title or "sigmaBA UI",
        17,
        Theme.Text,
        Enum.Font.GothamBold
    )

    title.Position = UDim2.fromOffset(17, 4)
    title.Size = UDim2.new(1, -125, 0, 25)

    local subtitle = MakeLabel(
        topbar,
        options.Subtitle or "Custom Roblox Interface",
        10,
        Theme.Muted
    )

    subtitle.Position = UDim2.fromOffset(18, 29)
    subtitle.Size = UDim2.new(1, -125, 0, 17)

    local minimize = Create("TextButton", {
        Size = UDim2.fromOffset(30, 30),
        Position = UDim2.new(1, -77, 0, 12),
        BackgroundColor3 = Theme.Panel2,
        Text = "–",
        TextColor3 = Theme.Text,
        TextSize = 22,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false
    }, topbar)

    Round(minimize, 8)

    local close = Create("TextButton", {
        Size = UDim2.fromOffset(30, 30),
        Position = UDim2.new(1, -39, 0, 12),
        BackgroundColor3 = Theme.Danger,
        Text = "×",
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 20,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false
    }, topbar)

    Round(close, 8)

    local body = Create("Frame", {
        Name = "Body",
        Position = UDim2.fromOffset(0, 54),
        Size = UDim2.new(1, 0, 1, -54),
        BackgroundTransparency = 1
    }, main)

    -- Responsive mobile / PC sidebar
    local function GetSidebarWidth()
        local camera = workspace.CurrentCamera
        local viewport = camera and camera.ViewportSize
            or Vector2.new(800, 600)

        if viewport.X < 600 then
            return 88
        end

        return 125
    end

    local sidebarWidth = GetSidebarWidth()

    local sidebar = Create("ScrollingFrame", {
        Name = "Sidebar",
        Size = UDim2.new(0, sidebarWidth, 1, 0),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Theme.Accent,
        AutomaticCanvasSize = Enum.AutomaticSize.Y
    }, body)

    Create("UIPadding", {
        PaddingTop = UDim.new(0, 10),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 10)
    }, sidebar)

    Create("UIListLayout", {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, sidebar)

    local content = Create("Frame", {
        Name = "Content",
        Position = UDim2.new(0, sidebarWidth, 0, 0),
        Size = UDim2.new(1, -sidebarWidth, 1, 0),
        BackgroundTransparency = 1
    }, body)

    local function UpdateResponsiveLayout()
        sidebarWidth = GetSidebarWidth()

        sidebar.Size = UDim2.new(0, sidebarWidth, 1, 0)
        content.Position = UDim2.new(0, sidebarWidth, 0, 0)
        content.Size = UDim2.new(1, -sidebarWidth, 1, 0)

        for _, tab in ipairs(Window.Tabs) do
            if tab.Button then
                tab.Button.TextSize = sidebarWidth == 88 and 10 or 12
            end
        end
    end

    local camera = workspace.CurrentCamera
    local viewportConnection

    local function ConnectViewport()
        if viewportConnection then
            viewportConnection:Disconnect()
            viewportConnection = nil
        end

        camera = workspace.CurrentCamera

        if camera then
            viewportConnection =
                camera:GetPropertyChangedSignal("ViewportSize"):Connect(
                    UpdateResponsiveLayout
                )
        end

        UpdateResponsiveLayout()
    end

    local cameraConnection =
        workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(
            ConnectViewport
        )

    ConnectViewport()

    -- Window dragging
    local dragging = false
    local dragStart
    local startPosition
    local dragInput

    topbar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = main.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    topbar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    local moveConnection = UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart

            main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    -- Floating icon dragging
    local floatingDragging = false
    local floatingStart
    local floatingPosition

    floating.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            floatingDragging = true
            floatingStart = input.Position
            floatingPosition = floating.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    floatingDragging = false
                end
            end)
        end
    end)

    local floatingMoveConnection =
        UserInputService.InputChanged:Connect(function(input)
            if floatingDragging then
                if input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch then
                    local delta = input.Position - floatingStart

                    floating.Position = UDim2.new(
                        floatingPosition.X.Scale,
                        floatingPosition.X.Offset + delta.X,
                        floatingPosition.Y.Scale,
                        floatingPosition.Y.Offset + delta.Y
                    )
                end
            end
        end)

    local function SetVisible(visible)
        main.Visible = visible
        floating.Visible = not visible
    end

    floating.Activated:Connect(function()
        SetVisible(true)
    end)

    minimize.Activated:Connect(function()
        SetVisible(false)
    end)

    close.Activated:Connect(function()
        SetVisible(false)
    end)

    -- Notifications
    function Window:Notify(message, duration)
        local notice = Create("TextLabel", {
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -15, 0, 15),
            Size = UDim2.fromOffset(220, 48),
            BackgroundColor3 = Theme.Panel2,
            Text = tostring(message),
            TextColor3 = Theme.Text,
            TextSize = 13,
            Font = Enum.Font.Gotham,
            TextWrapped = true,
            ZIndex = 50
        }, gui)

        Round(notice, 10)
        Stroke(notice, Theme.Accent)

        task.delay(duration or 2.5, function()
            if notice.Parent then
                Tween(notice, {
                    BackgroundTransparency = 1,
                    TextTransparency = 1
                }, 0.2)

                task.wait(0.22)
                notice:Destroy()
            end
        end)
    end

    -- Tabs
    function Window:CreateTab(tabName)
        local Tab = {}
        Tab.Name = tabName

        local tabButton = Create("TextButton", {
            Size = UDim2.new(1, 0, 0, 37),
            BackgroundColor3 = Theme.Panel2,
            Text = tabName,
            TextColor3 = Theme.Muted,
            TextSize = sidebarWidth == 88 and 10 or 12,
            TextWrapped = true,
            Font = Enum.Font.GothamSemibold,
            AutoButtonColor = false
        }, sidebar)

        Round(tabButton, 8)

        local page = Create("ScrollingFrame", {
            Name = tabName .. "_Page",
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.Accent,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            Visible = false
        }, content)

        Create("UIPadding", {
            PaddingTop = UDim.new(0, 12),
            PaddingLeft = UDim.new(0, 12),
            PaddingRight = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 12)
        }, page)

        Create("UIListLayout", {
            Padding = UDim.new(0, 9),
            SortOrder = Enum.SortOrder.LayoutOrder
        }, page)

        local function SelectTab()
            for _, existing in ipairs(Window.Tabs) do
                existing.Page.Visible = false

                Tween(existing.Button, {
                    BackgroundColor3 = Theme.Panel2,
                    TextColor3 = Theme.Muted
                })
            end

            page.Visible = true

            Tween(tabButton, {
                BackgroundColor3 = Theme.Accent,
                TextColor3 = Color3.new(1, 1, 1)
            })

            Window.ActiveTab = Tab
        end

        tabButton.Activated:Connect(SelectTab)

        Tab.Page = page
        Tab.Button = tabButton

        function Tab:AddSection(sectionName)
            local section = MakeLabel(
                page,
                string.upper(sectionName),
                11,
                Theme.Accent,
                Enum.Font.GothamBold
            )

            section.Size = UDim2.new(1, 0, 0, 25)
            return section
        end

        function Tab:AddLabel(labelText)
            local label = Create("TextLabel", {
                Size = UDim2.new(1, 0, 0, 38),
                BackgroundColor3 = Theme.Panel,
                Text = tostring(labelText),
                TextColor3 = Theme.Text,
                TextSize = 12,
                Font = Enum.Font.Gotham,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left
            }, page)

            Create("UIPadding", {
                PaddingLeft = UDim.new(0, 12),
                PaddingRight = UDim.new(0, 8)
            }, label)

            Round(label, 8)
            Stroke(label)

            return {
                Set = function(_, newText)
                    label.Text = tostring(newText)
                end,
                Object = label
            }
        end

        function Tab:AddButton(buttonText, callback)
            local button = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, 42),
                BackgroundColor3 = Theme.Panel2,
                Text = tostring(buttonText),
                TextColor3 = Theme.Text,
                TextSize = 13,
                Font = Enum.Font.GothamSemibold,
                AutoButtonColor = false
            }, page)

            Round(button, 9)
            Stroke(button)

            button.Activated:Connect(function()
                Tween(button, {
                    BackgroundColor3 = Theme.Accent
                }, 0.1)

                task.delay(0.15, function()
                    if button.Parent then
                        Tween(button, {
                            BackgroundColor3 = Theme.Panel2
                        }, 0.15)
                    end
                end)

                if callback then
                    local success, err = pcall(callback)

                    if not success then
                        warn("[sigmaBA UI] Button error:", err)
                    end
                end
            end)

            return button
        end

        function Tab:AddToggle(toggleText, defaultValue, callback)
            local state = defaultValue == true

            local holder = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 45),
                BackgroundColor3 = Theme.Panel,
                BorderSizePixel = 0
            }, page)

            Round(holder, 9)
            Stroke(holder)

            local label = MakeLabel(holder, toggleText, 12, Theme.Text)
            label.Position = UDim2.fromOffset(11, 0)
            label.Size = UDim2.new(1, -65, 1, 0)

            local switch = Create("TextButton", {
                Size = UDim2.fromOffset(38, 21),
                Position = UDim2.new(1, -49, 0.5, -10),
                BackgroundColor3 = state and Theme.Accent or Theme.Panel2,
                Text = "",
                AutoButtonColor = false
            }, holder)

            Round(switch, 20)

            local knob = Create("Frame", {
                Size = UDim2.fromOffset(15, 15),
                Position = state and UDim2.new(1, -18, 0.5, -7)
                    or UDim2.new(0, 3, 0.5, -7),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0
            }, switch)

            Round(knob, 20)

            local function SetState(value)
                state = value == true

                Tween(switch, {
                    BackgroundColor3 = state and Theme.Accent or Theme.Panel2
                })

                Tween(knob, {
                    Position = state and UDim2.new(1, -18, 0.5, -7)
                        or UDim2.new(0, 3, 0.5, -7)
                })

                if callback then
                    local success, err = pcall(callback, state)

                    if not success then
                        warn("[sigmaBA UI] Toggle error:", err)
                    end
                end
            end

            switch.Activated:Connect(function()
                SetState(not state)
            end)

            return {
                Set = SetState,
                Get = function()
                    return state
                end,
                Object = holder
            }
        end

        function Tab:AddDropdown(dropdownText, optionsList, callback)
            optionsList = optionsList or {}

            local selected = optionsList[1] or "Select"

            local holder = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 43),
                BackgroundColor3 = Theme.Panel,
                ClipsDescendants = true
            }, page)

            Round(holder, 9)
            Stroke(holder)

            local header = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, 43),
                BackgroundTransparency = 1,
                Text = dropdownText .. "   ▼",
                TextColor3 = Theme.Text,
                TextSize = 12,
                Font = Enum.Font.GothamSemibold
            }, holder)

            local choices = Create("Frame", {
                Position = UDim2.fromOffset(0, 43),
                Size = UDim2.new(1, 0, 0, 0),
                BackgroundTransparency = 1
            }, holder)

            Create("UIListLayout", {
                Padding = UDim.new(0, 4)
            }, choices)

            local expanded = false

            local function BuildChoices()
                for _, child in ipairs(choices:GetChildren()) do
                    if child:IsA("TextButton") then
                        child:Destroy()
                    end
                end

                for _, option in ipairs(optionsList) do
                    local choice = Create("TextButton", {
                        Size = UDim2.new(1, -12, 0, 32),
                        BackgroundColor3 = Theme.Panel2,
                        Text = tostring(option),
                        TextColor3 = Theme.Text,
                        TextSize = 12,
                        Font = Enum.Font.Gotham
                    }, choices)

                    Round(choice, 7)

                    choice.Activated:Connect(function()
                        selected = option
                        header.Text = dropdownText .. ": "
                            .. tostring(selected) .. "   ▼"

                        expanded = false

                        Tween(holder, {
                            Size = UDim2.new(1, 0, 0, 43)
                        })

                        if callback then
                            callback(selected)
                        end
                    end)
                end
            end

            BuildChoices()

            header.Activated:Connect(function()
                expanded = not expanded

                local height = expanded
                    and (43 + (#optionsList * 36))
                    or 43

                Tween(holder, {
                    Size = UDim2.new(1, 0, 0, height)
                })

                header.Text = dropdownText
                    .. (expanded and "   ▲" or "   ▼")
            end)

            return {
                Set = function(_, value)
                    selected = value
                    header.Text = dropdownText .. ": "
                        .. tostring(value) .. "   ▼"
                end,

                Get = function()
                    return selected
                end,

                Refresh = function(_, newOptions)
                    optionsList = newOptions or {}
                    selected = optionsList[1] or "Select"
                    BuildChoices()
                end,

                Object = holder
            }
        end

        table.insert(Window.Tabs, Tab)

        if #Window.Tabs == 1 then
            SelectTab()
        end

        return Tab
    end

    function Window:SetTitle(newTitle)
        title.Text = tostring(newTitle)
    end

    function Window:SetSubtitle(newSubtitle)
        subtitle.Text = tostring(newSubtitle)
    end

    function Window:SetTheme(newTheme)
        for key, value in pairs(newTheme or {}) do
            if Theme[key] ~= nil then
                Theme[key] = value
            end
        end

        main.BackgroundColor3 = Theme.Background
        topbar.BackgroundColor3 = Theme.Panel
        sidebar.BackgroundColor3 = Theme.Panel
        floating.BackgroundColor3 = Theme.Accent
    end

    function Window:Destroy()
        if Window.Destroyed then
            return
        end

        Window.Destroyed = true

        moveConnection:Disconnect()
        floatingMoveConnection:Disconnect()

        if viewportConnection then
            viewportConnection:Disconnect()
        end

        if cameraConnection then
            cameraConnection:Disconnect()
        end

        gui:Destroy()
    end

    return Window
end

return sigmaBA
