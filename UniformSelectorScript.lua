-- UniformSelectorScript (Prototype)

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local screenGui = script.Parent
local frame = screenGui:WaitForChild("MainFrame")
local status = frame:WaitForChild("StatusLabel")
local buttons = frame:WaitForChild("Buttons")

local UNIFORMS = {
    VVF = { color = Color3.fromRGB(180, 25, 25) },
    MIL = { color = Color3.fromRGB(80, 100, 60) },
    POL = { color = Color3.fromRGB(20, 40, 120) }
}

local function setStatus(text)
    status.Text = text
end

local function apply(uniform)
    frame.BackgroundColor3 = UNIFORMS[uniform].color
    setStatus("Divisa applicata: " .. uniform)
end

for _, b in ipairs(buttons:GetChildren()) do
    if b:IsA("TextButton") then
        b.Activated:Connect(function()
            apply(b.Name:gsub("Btn_", ""))
        end)
    end
end

setStatus("Seleziona una divisa")
