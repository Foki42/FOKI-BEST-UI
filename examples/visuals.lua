-- Run after BEST_UI_Library.lua has initialized.
local UI = LiquidGlass
if not UI then
    warn("Load BEST_UI_Library.lua first")
    return
end

local Lighting = game:GetService("Lighting")
local camera = workspace.CurrentCamera

local original = {
    fov = camera.FieldOfView,
    brightness = Lighting.Brightness,
    ambient = Lighting.Ambient,
    clockTime = Lighting.ClockTime,
}

local Window = UI:CreateWindow({Title = "Visuals Example"})
local Tab = Window:AddTab({Title = "Visuals", Icon = "visuals"})

local Camera = Tab:AddSection("Camera")
Camera:AddSlider({
    Title = "Field of view",
    Min = 30,
    Max = 120,
    Default = original.fov,
    Step = 1,
    Flag = "visuals_fov",
    Callback = function(value)
        camera.FieldOfView = value
    end,
})

local World = Tab:AddSection("World")
World:AddToggle({
    Title = "Fullbright",
    Default = false,
    Flag = "visuals_fullbright",
    Callback = function(enabled)
        Lighting.Brightness = enabled and 3 or original.brightness
    end,
})

World:AddColorPicker({
    Title = "Ambient color",
    Default = original.ambient,
    Flag = "visuals_ambient",
    Callback = function(color)
        Lighting.Ambient = color
    end,
})

World:AddDropdown({
    Title = "Time preset",
    Options = {"Original", "Day", "Sunset", "Night"},
    Default = "Original",
    Flag = "visuals_time",
    Callback = function(value)
        local times = {Original = original.clockTime, Day = 14, Sunset = 18, Night = 0}
        Lighting.ClockTime = times[value] or original.clockTime
    end,
})

UI:BindToUnload(function()
    camera.FieldOfView = original.fov
    Lighting.Brightness = original.brightness
    Lighting.Ambient = original.ambient
    Lighting.ClockTime = original.clockTime
end)

Window:AddSettingsTab()
