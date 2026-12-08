local Player = game:GetService("Players").LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local Character = Player.Character or Player.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local MobFolder = Workspace["Mobs "]
local Distance = 30

RunService.Heartbeat:Connect(function()
    local tool = Character:FindFirstChildOfClass("Tool")
    if not tool then return end

    local handle = tool:FindFirstChild("Handle")
    if not handle then return end

    for _, folder in MobFolder:GetChildren() do
        for _, obj in folder:GetChildren() do
            local MobRoot = obj:FindFirstChild("HumanoidRootPart")
            local Humanoid = obj:FindFirstChildOfClass("Humanoid")

            if obj:IsA("Model") and Humanoid and Humanoid.Health > 0 and MobRoot then
                if (HumanoidRootPart.Position - MobRoot.Position).Magnitude <= Distance then
                    firetouchinterest(handle, MobRoot, 0)
                    firetouchinterest(handle, MobRoot, 1)
                end
            end
        end
    end
end)
