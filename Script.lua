local player = game.Players.LocalPlayer
local flying = false
local speed = 70

local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

local button = Instance.new("TextButton")
button.Size = UDim2.new(0,150,0,50)
button.Position = UDim2.new(0,20,0.8,0)
button.Text = "ATIVAR FLY"
button.BackgroundColor3 = Color3.fromRGB(40,40,40)
button.TextColor3 = Color3.new(1,1,1)
button.TextScaled = true
button.Parent = gui

local bv
local bg
local connection

local function startFly(char)
    local root = char:WaitForChild("HumanoidRootPart")

    bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
    bv.Velocity = Vector3.zero
    bv.Parent = root

    bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(math.huge,math.huge,math.huge)
    bg.CFrame = root.CFrame
    bg.Parent = root

    connection = game:GetService("RunService").RenderStepped:Connect(function()
        if flying then
            local cam = workspace.CurrentCamera
            bv.Velocity = cam.CFrame.LookVector * speed
            bg.CFrame = cam.CFrame
        end
    end)
end

local function stopFly()
    if connection then connection:Disconnect() end
    if bv then bv:Destroy() end
    if bg then bg:Destroy() end
end

button.MouseButton1Click:Connect(function()
    flying = not flying
    
    if flying then
        button.Text = "DESATIVAR FLY"
        local char = player.Character or player.CharacterAdded:Wait()
        startFly(char)
    else
        button.Text = "ATIVAR FLY"
        stopFly()
    end
end)
