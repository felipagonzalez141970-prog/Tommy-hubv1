local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({
   Name = "👑 Tommy Jyss🌩️",
   LoadingTitle = "👑 Tommy Jyss🌩️",
   LoadingSubtitle = "Cargando interfaz premium...",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "TommyJyssConfig",
      FileName = "Config"
   },
   Discord = { Enabled = false },
   KeySystem = false,
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local FruitAttack = false
local FastAttackEnabled = false
local FruitAttackConnection = nil
local FruitAttackConnection1 = nil
local FruitAttackConnection12 = nil
local FruitAttackConnection13 = nil
local FruitAttackConnection16662 = nil
local FastAttackConnection = nil
local ESPEnabled = false
local NoClipEnabled = false
local SpeedValue = 16
local InfiniteJumpEnabled = false
local WalkOnWaterEnabled = false
local GUIVisible = true

-- TOGGLE GUI CON TECLA (por defecto: RightShift)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.RightShift then
        GUIVisible = not GUIVisible
        Window:Toggle()
    end
end)

local function GetNearestPlayer()
    local nearest, minDist = nil, math.huge
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local otherHRP = p.Character:FindFirstChild("HumanoidRootPart")
            if otherHRP then
                local dist = (hrp.Position - otherHRP.Position).Magnitude
                if dist < minDist then
                    minDist = dist
                    nearest = p
                end
            end
        end
    end
    return nearest
end

local function RemoveAttackAnim()
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        local animator = humanoid:FindFirstChildOfClass("Animator")
        if animator then
            for _, track in pairs(animator:GetPlayingAnimationTracks()) do
                track:Stop(0)
            end
        end
    end
end

local fruitNames = {
    ["Pain-Pain"] = true,
    ["Dragon-Dragon"] = true,
    ["Tiger-Tiger"] = true,
    ["T-Rex-T-Rex"] = true,
    ["Kitsune-Kitsune"] = true
}

local function StartFastAttack()
    if FastAttackConnection then task.cancel(FastAttackConnection) end
    FastAttackConnection = task.spawn(function()
        while FastAttackEnabled do
            task.wait(0.05)
            local char = LocalPlayer.Character
            if not char then continue end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then continue end
            local targetPlayer = GetNearestPlayer()
            if targetPlayer and targetPlayer.Character then
                local otherHRP = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                if otherHRP then
                    local direction = (otherHRP.Position - hrp.Position).Unit
                    for _, tool in pairs(char:GetChildren()) do
                        if tool:IsA("Tool") and not fruitNames[tool.Name] then
                            local remotes = {
                                tool:FindFirstChild("LeftClickRemote"),
                                tool:FindFirstChild("AttackRemote"),
                                tool:FindFirstChild("HitRemote"),
                                tool:FindFirstChild("Remote"),
                                tool:FindFirstChild("SwordRemote"),
                                tool:FindFirstChild("SlashRemote"),
                                tool:FindFirstChild("DamageRemote"),
                            }
                            for _, remote in pairs(remotes) do
                                if remote then
                                    pcall(function()
                                        remote:FireServer(vector.create(direction.X, direction.Y, direction.Z), 1)
                                    end)
                                end
                            end
                            RemoveAttackAnim()
                        end
                    end
                    local combatRemotes = {
                        char:FindFirstChild("CombatRemote"),
                        char:FindFirstChild("PunchRemote"),
                        char:FindFirstChild("HitRemote"),
                        char:FindFirstChild("MeleeRemote"),
                    }
                    for _, remote in pairs(combatRemotes) do
                        if remote and remote:IsA("RemoteEvent") then
                            pcall(function()
                                remote:FireServer(vector.create(direction.X, direction.Y, direction.Z), 1)
                            end)
                        end
                    end
                    RemoveAttackAnim()
                end
            end
        end
    end)
end

local function StopFastAttack()
    if FastAttackConnection then
        task.cancel(FastAttackConnection)
        FastAttackConnection = nil
    end
end

local CombatTab = Window:CreateTab("⚔️ Combate", 4483362458)
CombatTab:CreateSection("Fast | Attacks")

CombatTab:CreateToggle({
    Name = "💢👑 Tommy Jyss🌩️ | Pain💢",
    CurrentValue = false,
    Callback = function(v)
        FruitAttack = v
        if v then
            if FruitAttackConnection1 then task.cancel(FruitAttackConnection1) end
            FruitAttackConnection1 = task.spawn(function()
                while FruitAttack do
                    task.wait(0.05)
                    local char = LocalPlayer.Character
                    if not char then continue end
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    local tool = char:FindFirstChild("Pain-Pain")
                    local target = GetNearestPlayer()
                    if target and target.Character and hrp and tool then
                        local otherHRP = target.Character:FindFirstChild("HumanoidRootPart")
                        if otherHRP then
                            local dir = (otherHRP.Position - hrp.Position).Unit
                            pcall(function()
                                tool:WaitForChild("LeftClickRemote"):FireServer(vector.create(dir.X, 0, dir.Z), 1, true)
                            end)
                            RemoveAttackAnim()
                        end
                    end
                end
            end)
        else
            if FruitAttackConnection1 then task.cancel(FruitAttackConnection1); FruitAttackConnection1 = nil end
        end
    end,
})

CombatTab:CreateToggle({
    Name = "🐉👑 Tommy Jyss🌩️ | Dragon🐉",
    CurrentValue = false,
    Callback = function(v)
        FruitAttack = v
        if v then
            if FruitAttackConnection12 then task.cancel(FruitAttackConnection12) end
            FruitAttackConnection12 = task.spawn(function()
                while FruitAttack do
                    task.wait(0.05)
                    local char = LocalPlayer.Character
                    if not char then continue end
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    local tool = char:FindFirstChild("Dragon-Dragon")
                    local target = GetNearestPlayer()
                    if target and target.Character and hrp and tool then
                        local otherHRP = target.Character:FindFirstChild("HumanoidRootPart")
                        if otherHRP then
                            local dir = (otherHRP.Position - hrp.Position).Unit
                            pcall(function()
                                tool:WaitForChild("LeftClickRemote"):FireServer(vector.create(dir.X, dir.Y, dir.Z), 1)
                            end)
                            RemoveAttackAnim()
                        end
                    end
                end
            end)
        else
            if FruitAttackConnection12 then task.cancel(FruitAttackConnection12); FruitAttackConnection12 = nil end
        end
    end,
})

CombatTab:CreateToggle({
    Name = "🐅👑 Tommy Jyss🌩️ | Tiger🐅",
    CurrentValue = false,
    Callback = function(v)
        FruitAttack = v
        if v then
            if FruitAttackConnection13 then task.cancel(FruitAttackConnection13) end
            FruitAttackConnection13 = task.spawn(function()
                while FruitAttack do
                    task.wait(0.05)
                    local char = LocalPlayer.Character
                    if not char then continue end
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    local tool = char:FindFirstChild("Tiger-Tiger")
                    local target = GetNearestPlayer()
                    if target and target.Character and hrp and tool then
                        local otherHRP = target.Character:FindFirstChild("HumanoidRootPart")
                        if otherHRP then
                            local dir = (otherHRP.Position - hrp.Position).Unit
                            pcall(function()
                                tool:WaitForChild("LeftClickRemote"):FireServer(vector.create(dir.X, dir.Y, dir.Z), 3)
                            end)
                            RemoveAttackAnim()
                        end
                    end
                end
            end)
        else
            if FruitAttackConnection13 then task.cancel(FruitAttackConnection13); FruitAttackConnection13 = nil end
        end
    end,
})

CombatTab:CreateToggle({
    Name = "🦖👑 Tommy Jyss🌩️ | T-Rex🦖",
    CurrentValue = false,
    Callback = function(v)
        FruitAttack = v
        if v then
            if FruitAttackConnection16662 then task.cancel(FruitAttackConnection16662) end
            FruitAttackConnection16662 = task.spawn(function()
                while FruitAttack do
                    task.wait(0.05)
                    local char = LocalPlayer.Character
                    if not char then continue end
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    local tool = char:FindFirstChild("T-Rex-T-Rex")
                    local target = GetNearestPlayer()
                    if target and target.Character and hrp and tool then
                        local otherHRP = target.Character:FindFirstChild("HumanoidRootPart")
                        if otherHRP then
                            local dir = (otherHRP.Position - hrp.Position).Unit
                            pcall(function()
                                tool:WaitForChild("LeftClickRemote"):FireServer(vector.create(dir.X, dir.Y, dir.Z), 1)
                            end)
                            RemoveAttackAnim()
                        end
                    end
                end
            end)
        else
            if FruitAttackConnection16662 then task.cancel(FruitAttackConnection16662); FruitAttackConnection16662 = nil end
        end
    end,
})

CombatTab:CreateToggle({
    Name = "🦊👑 Tommy Jyss🌩️ | Kitsune🦊",
    CurrentValue = false,
    Callback = function(v)
        FruitAttack = v
        if v then
            if FruitAttackConnection then task.cancel(FruitAttackConnection) end
            FruitAttackConnection = task.spawn(function()
                while FruitAttack do
                    task.wait(0.05)
                    local char = LocalPlayer.Character
                    if not char then continue end
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    local tool = char:FindFirstChild("Kitsune-Kitsune")
                    local target = GetNearestPlayer()
                    if target and target.Character and hrp and tool then
                        local otherHRP = target.Character:FindFirstChild("HumanoidRootPart")
                        if otherHRP then
                            local dir = (otherHRP.Position - hrp.Position).Unit
                            pcall(function()
                                tool:WaitForChild("LeftClickRemote"):FireServer(dir, 1, true)
                            end)
                            RemoveAttackAnim()
                        end
                    end
                end
            end)
        else
            if FruitAttackConnection then task.cancel(FruitAttackConnection); FruitAttackConnection = nil end
        end
    end,
})

CombatTab:CreateToggle({
    Name = "🔥👑 Tommy Jyss🌩️ | Fast Attack ⚔️🥊",
    CurrentValue = false,
    Callback = function(v)
        FastAttackEnabled = v
        if v then StartFastAttack() else StopFastAttack() end
    end
})

CombatTab:CreateSlider({
   Name = "📏👑 Tommy Jyss🌩️ | Rango de Hitbox",
   Range = {100, 5000},
   Increment = 100,
   Suffix = " studs",
   CurrentValue = 2048,
   Flag = "HitboxRange",
   Callback = function(Value) end,
})

CombatTab:CreateToggle({
   Name = "👁️👑 Tommy Jyss🌩️ | ESP",
   CurrentValue = false,
   Callback = function(Value)
      ESPEnabled = Value
      if not Value then
          for _, obj in pairs(workspace:GetDescendants()) do
              if obj.Name == "TommyJyssESP" then obj:Destroy() end
          end
      end
   end,
})

local MovementTab = Window:CreateTab("🏃 Movimiento", 4483362458)

MovementTab:CreateSlider({
   Name = "🚀👑 Tommy Jyss🌩️ | Velocidad",
   Range = {16, 500},
   Increment = 10,
   Suffix = " studs/s",
   CurrentValue = 16,
   Callback = function(Value)
      SpeedValue = Value
      local char = LocalPlayer.Character
      if char and char:FindFirstChild("Humanoid") then
         char.Humanoid.WalkSpeed = Value
      end
   end,
})

MovementTab:CreateToggle({
   Name = "⬆️👑 Tommy Jyss🌩️ | Salto Infinito",
   CurrentValue = false,
   Callback = function(Value)
      InfiniteJumpEnabled = Value
   end,
})

MovementTab:CreateToggle({
   Name = "🔥👑 Tommy Jyss🌩️ | No Clip",
   CurrentValue = false,
   Callback = function(Value)
      NoClipEnabled = Value
   end,
})

MovementTab:CreateToggle({
   Name = "💧👑 Tommy Jyss🌩️ | Caminar en Agua",
   CurrentValue = false,
   Callback = function(Value)
      WalkOnWaterEnabled = Value
      if not Value then
         if workspace:FindFirstChild("TommyJyssWaterSolid") then
            workspace.TommyJyssWaterSolid:Destroy()
         end
      end
   end,
})

MovementTab:CreateButton({
   Name = "✈️👑 Tommy Jyss🌩️ | Fly Gui",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"))()
   end,
})

local Sea2Tab = Window:CreateTab("🌊 Sea 2", 4483362458)

Sea2Tab:CreateButton({
   Name = "🗺️👑 Tommy Jyss🌩️ | Barco Maldito",
   Callback = function()
      if LocalPlayer.Character then
         LocalPlayer.Character:PivotTo(CFrame.new(923, 126, 32852))
      end
   end,
})

local Sea3Tab = Window:CreateTab("🏰 Sea 3", 4483362458)

Sea3Tab:CreateButton({
   Name = "🏰👑 Tommy Jyss🌩️ | Castillo",
   Callback = function()
      if LocalPlayer.Character then
         LocalPlayer.Character:PivotTo(CFrame.new(-5085, 316, -3156))
      end
   end,
})

Sea3Tab:CreateButton({
   Name = "🏛️👑 Tommy Jyss🌩️ | Mansión",
   Callback = function()
      if LocalPlayer.Character then
         LocalPlayer.Character:PivotTo(CFrame.new(-12463, 375, -7523))
      end
   end,
})

local ESPObjects = {}

local function CreateESP(target)
    if not target:FindFirstChild("Head") then return end
    if target:FindFirstChild("Head"):FindFirstChild("TommyJyssESP") then return end
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "TommyJyssESP"
    billboard.Adornee = target:FindFirstChild("Head")
    billboard.Size = UDim2.new(0, 100, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 2, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = target:FindFirstChild("Head")
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, 0, 1, 0)
    label.Text = target.Name
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextColor3 = Color3.new(0, 1, 1)
    label.TextStrokeTransparency = 0
    label.Parent = billboard
    table.insert(ESPObjects, billboard)
end

local function ClearESP()
    for _, obj in pairs(ESPObjects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    ESPObjects = {}
end

local function UpdateESP()
    ClearESP()
    if not ESPEnabled then return end
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            CreateESP(p.Character)
        end
    end
end

task.spawn(function()
    while true do
        task.wait(3)
        UpdateESP()
    end
end)

Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(function()
        task.wait(1)
        if ESPEnabled then UpdateESP() end
    end)
end)

Players.PlayerRemoving:Connect(function()
    task.wait(0.5)
    UpdateESP()
end)

UserInputService.JumpRequest:Connect(function()
    if InfiniteJumpEnabled then
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

RunService.Stepped:Connect(function()
    if NoClipEnabled then
        local char = LocalPlayer.Character
        if char then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.CanCollide = false
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        if SpeedValue ~= char.Humanoid.WalkSpeed then
            char.Humanoid.WalkSpeed = SpeedValue
        end
    end
end)

RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if WalkOnWaterEnabled and hrp then
        if hrp.Position.Y >= 9.5 and hrp.AssemblyLinearVelocity.Y <= 0 then
            local waterPart = workspace:FindFirstChild("TommyJyssWaterSolid")
            if not waterPart then
                waterPart = Instance.new("Part", workspace)
                waterPart.Name = "TommyJyssWaterSolid"
                waterPart.Size = Vector3.new(20, 1, 20)
                waterPart.Transparency = 1
                waterPart.Anchored = true
                waterPart.CanCollide = true
                waterPart.CanQuery = false
            end
            waterPart.CFrame = CFrame.new(hrp.Position.X, 9.2, hrp.Position.Z)
        else
            if workspace:FindFirstChild("TommyJyssWaterSolid") then
                workspace.TommyJyssWaterSolid:Destroy()
            end
        end
    else
        if workspace:FindFirstChild("TommyJyssWaterSolid") then
            workspace.TommyJyssWaterSolid:Destroy()
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if FruitAttack or FastAttackEnabled then
        RemoveAttackAnim()
    end
end)

Rayfield:LoadConfiguration() 
