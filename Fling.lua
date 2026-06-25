local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local flingStrength = 50000 -- Сила отброса, можно менять

local function flingOthers()
    for _, targetPlayer in ipairs(game.Players:GetPlayers()) do
        if targetPlayer ~= player then
            local targetChar = targetPlayer.Character
            if targetChar then
                local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
                if targetRoot then
                    local direction = (targetRoot.Position - humanoidRootPart.Position).Unit
                    targetRoot.Velocity = direction * flingStrength + Vector3.new(0, flingStrength * 0.5, 0)
                end
            end
        end
    end
end

-- Запуск флинга по нажатию клавиши (например, F)
local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F then
        flingOthers()
    end
end)

-- Альтернатива: автоматический флинг всех, кто подходит близко (раскомментируй если нужно)
--[[
game:GetService("RunService").Heartbeat:Connect(function()
    flingOthers()
end)
--]]
