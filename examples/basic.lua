-- Run after BEST_UI_Library.lua has initialized.
local UI = LiquidGlass
if not UI then
    warn("Load BEST_UI_Library.lua first")
    return
end

local Window = UI:CreateWindow({Title = "Basic Example"})
local Tab = Window:AddTab({Title = "Main", Icon = "visuals"})
local Section = Tab:AddSection("Controls")

Section:AddToggle({
    Title = "Example toggle",
    Default = false,
    Flag = "example_enabled",
    Callback = function(enabled)
        print("Toggle:", enabled)
    end,
})

Section:AddSlider({
    Title = "Power",
    Min = 0,
    Max = 100,
    Default = 50,
    Step = 5,
    Flag = "example_power",
    Callback = function(value)
        print("Power:", value)
    end,
})

Section:AddDropdown({
    Title = "Mode",
    Options = {"A", "B", "C"},
    Default = "A",
    Flag = "example_mode",
    Callback = function(value)
        print("Mode:", value)
    end,
})

Section:AddButton({
    Title = "Show notification",
    Callback = function()
        UI:Notify({Title = "Example", Content = "It works!", Duration = 4})
    end,
})

Window:AddSettingsTab()
