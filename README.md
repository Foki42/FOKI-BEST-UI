# FOKI BEST UI

A Liquid Glass-inspired Roblox UI library by **Foki42**. Build custom interfaces with tabs, sections, controls, player actions, notifications, themes, and saved configurations.

## Installation

Run the library before any script that uses its API:

```lua
loadstring(game:HttpGet(
    "https://gist.githubusercontent.com/Foki42/37e118b4d53ad45df94a1ceb8d6b84dc/raw/"
))()
```

The library exposes the same instance as `LiquidGlass` and `FokiUI`.

> This loader requires an environment that supports `loadstring`, HTTP requests, and the Roblox APIs used by the library. Configs and session saving additionally require executor file APIs.

## Quick start

```lua
local UI = LiquidGlass

local Window = UI:CreateWindow({
    Title = "My Script",
    Subtitle = "Optional subtitle",
})

local Tab = Window:AddTab({
    Title = "Main",
    Icon = "visuals", -- or "rbxassetid://123456789"
})

local Section = Tab:AddSection("General")

Section:AddToggle({
    Title = "Enable feature",
    Default = false,
    Flag = "feature_enabled",
    Callback = function(enabled)
        print("Enabled:", enabled)
    end,
})

Window:AddSettingsTab()
```

Run custom scripts **after** the library has initialized.

## Controls

All controls are added to a section and accept a `Title` and optional `Callback`.

### Toggle

```lua
Section:AddToggle({
    Title = "Enabled",
    Default = false,
    Flag = "enabled",
    Callback = function(value) end,
})
```

### Slider

```lua
Section:AddSlider({
    Title = "Power",
    Min = 0,
    Max = 100,
    Default = 50,
    Step = 1,
    Flag = "power",
    Callback = function(value) end,
})
```

`Step` can be a decimal. `Increment` and `Rounding` are also accepted as step aliases.

### Dropdown

```lua
local dropdown = Section:AddDropdown({
    Title = "Mode",
    Options = {"A", "B", "C"},
    Default = "A",
    Flag = "mode",
    Callback = function(value) end,
})
```

`Values` can be used instead of `Options`.

### Color picker

```lua
Section:AddColorPicker({
    Title = "Tint",
    Default = Color3.fromRGB(255, 255, 255),
    Flag = "tint",
    Callback = function(color) end,
})
```

### Input

```lua
Section:AddInput({
    Title = "Player name",
    Default = "",
    Numeric = false,
    Flag = "player_name",
    Callback = function(text) end,
})
```

Set `Numeric = true` to filter the input to numeric characters.

### Button and label

```lua
Section:AddButton({
    Title = "Run",
    Callback = function() end,
})

Section:AddLabel({Title = "Informational text"})
```

`AddTextbox` and `AddTextBox` are aliases for `AddInput`.

## Tabs and sections

```lua
local Tab = Window:AddTab({Title = "Visuals", Icon = "visuals"})
local Section = Tab:AddSection("World")
```

You can also add controls directly to a tab. The library creates a default section automatically:

```lua
Tab:AddToggle({Title = "Enabled", Callback = function(on) end})
```

Built-in icon aliases include `visuals`, `player`, and `combat`. You can also pass a Roblox asset ID using the `rbxassetid://...` format. Without an icon, the tab uses initials from its title.

## Managing controls

Control methods are available on the object returned by each control constructor:

```lua
local toggle = Section:AddToggle({
    Title = "Enabled",
    Flag = "enabled",
    Callback = function(value) end,
})

toggle:Get()                  -- current value
print(UI.Flags.enabled)       -- same value, when a Flag is set

toggle:Set(true)              -- update and run Callback
 toggle:Set(false, true)      -- update silently (without Callback)

toggle:SetVisible(false)      -- hide
 toggle:SetVisible(true)      -- show

toggle:SetTitle("New title") -- rename
 toggle:Destroy()             -- remove control
```

Dropdowns additionally support replacing their options:

```lua
dropdown:SetOptions({"Easy", "Normal", "Hard"})
```

## Flags and configurations

Set a unique `Flag` on a control to expose its value through `UI.Flags` and include it in saved configurations and session autosave.

```lua
local enabled = UI.Flags.enabled
UI:SaveConfig("my-config")
UI:LoadConfig("my-config")
UI:DeleteConfig("my-config")
print(table.concat(UI:GetConfigs(), ", "))
```

`Window:AddSettingsTab()` creates the built-in Settings tab. It includes theme selection (`Dark`, `Midnight`, `Black`, `Light`), interface options, config management, session autosave, and unload controls.

Config and session files are stored in the `FokiUI` folder. File-backed features are available only when the runtime provides the required file functions (`readfile`, `writefile`, `isfile`, and related functions).

## Notifications

```lua
UI:Notify({
    Title = "Foki UI",
    Content = "Loaded successfully!",
    Duration = 4,
})
```

## Player actions

Add an action to the player interface:

```lua
local action = UI:AddPlayerAction({
    Name = "Spectate",
    Toggle = true,
    Self = false,
    Condition = function(player)
        return true
    end,
    Callback = function(player, enabled)
        print(player.Name, enabled)
    end,
})
```

Short form for a regular button:

```lua
UI:AddPlayerAction("Copy name", function(player)
    print(player.Name)
end)
```

The returned action handle supports `Remove()`, `SetVisible(bool)`, `Refresh()`, `GetState(player)`, and `SetState(player, enabled, silent)`. Library methods also include `RemovePlayerAction(name)`, `GetPlayerActions()`, `GetSelectedPlayer()`, and `OnPlayerSelected(callback)`.

## Library methods

```lua
UI:Open()
UI:Close()
UI:Toggle()
UI:Unload()

UI:SetAccent(Color3.fromRGB(120, 90, 255))
local accent = UI:GetAccent()

UI:SetTheme("Midnight")
local theme = UI:GetTheme()

UI:SetAutoSave(true)
UI:IsAutoSave()
UI:SaveSession()
UI:ClearSession()
```

You can also use the window methods `Open()`, `Close()`, `Toggle()`, `Unload()`, `SetTitle(title)`, `SelectTab(tab)`, `Notify(options)`, and `AddPlayerAction(...)`.

## Cleanup

Register cleanup callbacks for anything your script changes:

```lua
local Lighting = game:GetService("Lighting")
local oldBrightness = Lighting.Brightness

UI:BindToUnload(function()
    Lighting.Brightness = oldBrightness
end)
```

The library also provides `UI:BindToUnload(callback)` so custom scripts can restore game properties and disconnect their own connections when the interface is unloaded.

## Repository layout

```text
FOKI-BEST-UI/
├── src/
│   └── BEST_UI_Library.lua
├── examples/
│   ├── basic.lua
│   ├── visuals.lua
│   └── player_actions.lua
├── README.md
├── LICENSE
└── .gitignore
```

## License

MIT. See [LICENSE](LICENSE).

---

**FOKI BEST UI** · Created by [Foki42](https://github.com/Foki42)

**DISCROD** · [FokiCheats](https://discord.gg/5mCqUtfxfS)
