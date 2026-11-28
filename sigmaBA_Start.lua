--==============================================================
-- sigmaBA UI
-- Starter Example
-- Version 1.0
--==============================================================

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local sigmaBA = require(
    ReplicatedStorage:WaitForChild("sigmaBA")
)

local Window = sigmaBA:CreateWindow({
    Title = "sigmaBA UI",
    Subtitle = "Original Interface | Version 1.0"
})

-- HOME TAB
local Home = Window:CreateTab("Home")

Home:AddSection("Welcome")

Home:AddLabel("Welcome to sigmaBA UI!")

Home:AddButton("Test Notification", function()
    Window:Notify("sigmaBA UI is working!")
end)

-- MAIN TAB
local Main = Window:CreateTab("Main")

Main:AddSection("Controls")

Main:AddToggle("Example Toggle", false, function(enabled)
    print("Example Toggle:", enabled)
end)

Main:AddButton("Example Button", function()
    print("Example Button clicked!")
end)

-- SETTINGS TAB
local Settings = Window:CreateTab("Settings")

Settings:AddSection("Information")

Settings:AddLabel("Library: sigmaBA UI")
Settings:AddLabel("Version: 1.0")
Settings:AddLabel("Platform: Mobile + PC")

Settings:AddButton("Close Interface", function()
    Window:Destroy()
end)

print("sigmaBA UI loaded successfully!")
