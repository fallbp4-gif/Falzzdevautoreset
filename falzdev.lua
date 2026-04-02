-- Load Rayfield UI
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Window
local Window = Rayfield:CreateWindow({
    Name = "Auto Reset GUI",
    LoadingTitle = "Loading...",
    LoadingSubtitle = "by falzzdev",
    ConfigurationSaving = {
        Enabled = false
    }
})

-- Tab
local Tab = Window:CreateTab("Main", 4483362458)

-- Variables
local autoReset = false
local delayReset = 3 -- detik

-- Toggle Auto Reset
Tab:CreateToggle({
    Name = "Auto Reset Character",
    CurrentValue = false,
    Callback = function(Value)
        autoReset = Value
        
        while autoReset do
            local player = game.Players.LocalPlayer
            if player.Character then
                player.Character:BreakJoints() -- reset karakter
            end
            task.wait(delayReset)
        end
    end
})

-- Slider Delay
Tab:CreateSlider({
    Name = "Delay Reset (second)",
    Range = {1, 10},
    Increment = 1,
    CurrentValue = 3,
    Callback = function(Value)
        delayReset = Value
    end
})

-- Button Reset Sekali
Tab:CreateButton({
    Name = "Reset Now",
    Callback = function()
        local player = game.Players.LocalPlayer
        if player.Character then
            player.Character:BreakJoints()
        end
    end
})