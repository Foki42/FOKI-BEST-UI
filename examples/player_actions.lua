-- Run after BEST_UI_Library.lua has initialized.
local UI = LiquidGlass
if not UI then
    warn("Load BEST_UI_Library.lua first")
    return
end

local Window = UI:CreateWindow({Title = "Player Actions Example"})
Window:AddTab({Title = "Players", Icon = "player"})

local spectateTarget
local action = UI:AddPlayerAction({
    Name = "Example toggle",
    Toggle = true,
    Self = false,
    Condition = function(target)
        return target ~= game:GetService("Players").LocalPlayer
    end,
    Callback = function(target, enabled)
        spectateTarget = enabled and target or nil
        print("Action state:", target.Name, enabled)
    end,
})

-- Example management methods:
-- action:SetVisible(false)
-- action:Refresh()
-- action:Remove()

UI:OnPlayerSelected(function(target)
    if target then
        print("Selected player:", target.Name)
    end
end)

Window:AddSettingsTab()
