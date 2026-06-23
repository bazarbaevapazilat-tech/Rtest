-- ==========================================================
-- NAGI-MACRO V15: UNIVERSAL CLICK-RECORDER
-- ==========================================================
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

-- Создаем простое меню
local screen = Instance.new("ScreenGui", PlayerGui)
local frame = Instance.new("Frame", screen); frame.Size = UDim2.new(0, 150, 0, 100); frame.Position = UDim2.new(0.5, -75, 0.2, 0); frame.Active = true; frame.Draggable = true; frame.BackgroundColor3 = Color3.new(0,0,0)

local recBtn = Instance.new("TextButton", frame); recBtn.Size = UDim2.new(1, 0, 0.5, 0); recBtn.Text = "REC (Запись)"
local playBtn = Instance.new("TextButton", frame); playBtn.Size = UDim2.new(1, 0, 0.5, 0); playBtn.Position = UDim2.new(0, 0, 0.5, 0); playBtn.Text = "PLAY (Старт)"

getgenv().Actions = {}
getgenv().IsRecording = false
getgenv().IsPlaying = false

recBtn.MouseButton1Click:Connect(function()
    getgenv().IsRecording = not getgenv().IsRecording
    recBtn.Text = getgenv().IsRecording and "STOP REC" or "REC (Запись)"
    if getgenv().IsRecording then getgenv().Actions = {} end
end)

playBtn.MouseButton1Click:Connect(function()
    getgenv().IsPlaying = not getgenv().IsPlaying
    playBtn.Text = getgenv().IsPlaying and "STOP PLAY" or "PLAY (Старт)"
end)

-- Запись кликов
UIS.InputBegan:Connect(function(input, gpe)
    if getgenv().IsRecording and input.UserInputType == Enum.UserInputType.Touch then
        table.insert(getgenv().Actions, input.Position)
        print("Click recorded at: " .. tostring(input.Position))
    end
end)

-- Воспроизведение
task.spawn(function()
    while task.wait(1) do
        if getgenv().IsPlaying then
            for _, pos in pairs(getgenv().Actions) do
                if not getgenv().IsPlaying then break end
                -- Имитация нажатия пальцем
                VIM:SendTouchEvent(1, 1, pos.X, pos.Y, game)
                task.wait(0.1)
                VIM:SendTouchEvent(1, 0, pos.X, pos.Y, game)
                task.wait(0.5)
            end
        end
    end
end)
