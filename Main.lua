--[[
    Heroes World Script (Atualizado para Delta Executor)
    Desenvolvido por ChatGPT
    Última atualização: 2025-09-06
--]]

-- Configurações
local Settings = {
    AutoFarm = false,
    AutoSkills = false,
    AutoStats = false,
    StatType = "Strength", -- Strength, Quirk, Defense, Speed
    SkillDelay = 1.5,
    TeleportToBoss = false
}

-- GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "HeroesWorldGUI"

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 200, 0, 260)
Frame.Position = UDim2.new(0, 20, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0

local UIListLayout = Instance.new("UIListLayout", Frame)
UIListLayout.Padding = UDim.new(0, 4)

local function CreateToggle(name, default, callback)
    local Button = Instance.new("TextButton", Frame)
    Button.Size = UDim2.new(1, 0, 0, 30)
    Button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.Text = name .. ": OFF"
    local state = default
    Button.MouseButton1Click:Connect(function()
        state = not state
        Button.Text = name .. ": " .. (state and "ON" or "OFF")
        callback(state)
    end)
end

local function CreateDropdown(name, options, default, callback)
    local DropDown = Instance.new("TextButton", Frame)
    DropDown.Size = UDim2.new(1, 0, 0, 30)
    DropDown.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    DropDown.TextColor3 = Color3.new(1, 1, 1)
    DropDown.Text = name .. ": " .. default
    local index = table.find(options, default)
    DropDown.MouseButton1Click:Connect(function()
        index = index + 1
        if index > #options then index = 1 end
        DropDown.Text = name .. ": " .. options[index]
        callback(options[index])
    end)
end

-- BOTÕES
CreateToggle("Auto Farm", false, function(v) Settings.AutoFarm = v end)
CreateToggle("Auto Skills", false, function(v) Settings.AutoSkills = v end)
CreateToggle("Auto Stats", false, function(v) Settings.AutoStats = v end)
CreateDropdown("Stats", {"Strength", "Speed", "Defense", "Quirk"}, "Strength", function(v) Settings.StatType = v end)
CreateToggle("Teleport Boss", false, function(v) Settings.TeleportToBoss = v end)

-- FUNÇÕES
spawn(function()
    while task.wait() do
        if Settings.AutoFarm then
            pcall(function()
                for _, npc in pairs(game:GetService("Workspace").NPCs:GetChildren()) do
                    if npc:FindFirstChild("Humanoid") and npc.Humanoid.Health > 0 then
                        local hrp = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            hrp.CFrame = npc.HumanoidRootPart.CFrame * CFrame.new(0, 4, 0)
                            wait(0.3)
                        end
                    end
                end
            end)
        end
    end
end)

spawn(function()
    while task.wait(Settings.SkillDelay) do
        if Settings.AutoSkills then
            pcall(function()
                for _, key in ipairs({"Z", "X", "C", "V"}) do
                    keypress(Enum.KeyCode[key])
                    wait(0.1)
                    keyrelease(Enum.KeyCode[key])
                end
            end)
        end
    end
end)

spawn(function()
    while task.wait(2) do
        if Settings.AutoStats then
            pcall(function()
                game:GetService("ReplicatedStorage").RemoteEvent:FireServer("Stats", Settings.StatType)
            end)
        end
    end
end)

spawn(function()
    while task.wait(1) do
        if Settings.TeleportToBoss then
            local boss = game:GetService("Workspace"):FindFirstChild("Bosses")
            if boss then
                local model = boss:FindFirstChildOfClass("Model")
                if model and model:FindFirstChild("HumanoidRootPart") then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = model.HumanoidRootPart.CFrame + Vector3.new(0, 10, 0)
                end
            end
        end
    end
end)
