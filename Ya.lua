  local isFlying = false  
  
-- Функция для включения полета  
local function enableFlying()  
    isFlying = true  
    game.Players.LocalPlayer.Character:SetPrimaryPart(workspace.CurrentCamera.CFrame * CFrame.new(0, 50, 0))  
end  
  
-- Функция для отключения полета  
local function disableFlying()  
    isFlying = false  
    game.Players.LocalPlayer.Character:SetPrimaryPart(workspace.CurrentCamera.CFrame * CFrame.new(0, 10, 0))  
end  
  
-- Обработчик нажатия кнопки "F" для включения полета  
game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)  
    if input.KeyCode == Enum.KeyCode.F then  
        if not isFlying then  
            enableFlying()  
        else  
            disableFlying()  
        end  
    end  
end)  
  
-- Обработчик нажатия кнопки "T" для отключения полета  
game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)  
    if input.KeyCode == Enum.KeyCode.T then  
        disableFlying()  
    end  
end)
