-- Adopt Me Fake Trade & Fake Pets GUI
-- Nur visuell | Delta Executor

local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local GuiService = game:GetService("StarterGui")
local RunService = game:GetService("RunService")

local pets = {
    "Shadow Dragon",
    "Bat Dragon",
    "Frost Dragon",
    "Giraffe",
    "Owl",
    "Parrot",
    "Crow",
    "Mega Neon Frost Dragon",
    "Mega Neon Bat Dragon",
    "Mega Neon Shadow Dragon",
    "Mega Neon Giraffe"
}

local gui = Instance.new("ScreenGui")
gui.Name = "FakeTradeGui"
gui.ResetOnSpawn = false
gui.Parent = lp:WaitForChild("PlayerGui")

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,350,0,420)
frame.Position = UDim2.new(0.5,-175,0.5,-210)
frame.BackgroundColor3 = Color3.fromRGB(18,18,18)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true

Instance.new("UICorner", frame).CornerRadius = UDim.new(0,14)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,45)
title.Text = "🔥 Fake Trade Pets"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.TextScaled = true
title.Font = Enum.Font.GothamBold

local list = Instance.new("UIListLayout", frame)
list.Padding = UDim.new(0,6)
list.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function makeBtn(txt, callback)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.new(0.9,0,0,36)
    b.Text = txt
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = Color3.fromRGB(40,40,40)
    b.BorderSizePixel = 0
    b.TextScaled = true
    b.Font = Enum.Font.Gotham
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,10)
    b.MouseButton1Click:Connect(callback)
end

for _,pet in ipairs(pets) do
    makeBtn("+ "..pet, function()
        GuiService:SetCore("SendNotification",{
            Title = "Fake Trade",
            Text = pet.." visuell hinzugefügt",
            Duration = 2
        })
    end)
end

local char = lp.Character or lp.CharacterAdded:Wait()

local fakePet = Instance.new("Part")
fakePet.Shape = Enum.PartType.Ball
fakePet.Size = Vector3.new(1.7,1.7,1.7)
fakePet.Color = Color3.fromRGB(160,0,255)
fakePet.Material = Enum.Material.Neon
fakePet.CanCollide = false
fakePet.Anchored = false
fakePet.Parent = workspace

local bp = Instance.new("BodyPosition", fakePet)
bp.MaxForce = Vector3.new(1e6,1e6,1e6)

RunService.RenderStepped:Connect(function()
    if char:FindFirstChild("HumanoidRootPart") then
        bp.Position = char.HumanoidRootPart.Position + Vector3.new(2,2,2)
    end
end)

print("Fake Trade Script erfolgreich geladen")
