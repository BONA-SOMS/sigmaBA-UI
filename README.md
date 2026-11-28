
# sigmaBA UI

**Original Roblox UI Library**

Version: 1.0  
Style: Custom Roblox Style  
Device Support: Mobile + PC

## About

sigmaBA UI is an original Roblox interface library built from scratch.

Our goal is to create a reusable, customizable and mobile-friendly UI system.

## Features

- Custom window
- Floating open button
- Draggable interface
- Mobile touch support
- PC mouse support
- Minimize and close controls
- Tab system
- Sections
- Labels
- Buttons
- Toggles
- Dropdowns
- Notifications
- Theme customization

## Installation

1. Open Roblox Studio.
2. Create a ModuleScript inside ReplicatedStorage.
3. Name it `sigmaBA`.
4. Copy the code from `sigmaBA.lua` into it.
5. Create a LocalScript inside StarterPlayerScripts.
6. Copy the example from `sigmaBA_Start.lua`.
7. Run your Roblox game.

## Example

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local sigmaBA = require(
    ReplicatedStorage:WaitForChild("sigmaBA")
)

local Window = sigmaBA:CreateWindow({
    Title = "sigmaBA UI",
    Subtitle = "My First Interface"
})

local Home = Window:CreateTab("Home")

Home:AddButton("Click Me", function()
    Window:Notify("Hello from sigmaBA UI!")
end)
```

## Project Structure

```text
sigmaBA-UI/
├── sigmaBA.lua
├── sigmaBA_Start.lua
├── README.md
└── LICENSE
```

## Development

Version 1.0 is the initial foundation.

More components and customization features will be added in future updates.

## Credits

Created by the BONA Cambodia sigmaBA UI project.
 
