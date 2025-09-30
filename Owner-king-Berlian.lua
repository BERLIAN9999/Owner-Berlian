-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Folder global
local Folder = Instance.new("Folder", Workspace)
Folder.Name = "GlobalEffectTitles"

-- Text title
local titleText = "KING 👑"

-- Fungsi membuat title di atas kepala
local function createTitle(player, titleText)
    local character = player.Character or player.CharacterAdded:Wait()
    local head = character:WaitForChild("Head")

    if head:FindFirstChild("OwnerTitle") then
        head.OwnerTitle:Destroy()
    end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "OwnerTitle"
    billboard.Size = UDim2.new(0, 200, 0, 50) -- ukuran tetap, tidak ikut zoom
    billboard.Adornee = head
    billboard.AlwaysOnTop = true
    billboard.ExtentsOffset = Vector3.new(0, 2, 0) -- posisi di atas kepala
    billboard.Parent = Folder
    billboard.MaxDistance = 1000 -- jarak maksimum agar tetap terlihat

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,0,1,0)
    label.BackgroundTransparency = 1
    label.Text = titleText
    label.TextColor3 = Color3.fromRGB(255, 215, 0)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard

    return billboard
end

-- Buat efek untuk LocalPlayer
createTitle(LocalPlayer, titleText)

-- Update setiap frame agar selalu mengikuti kepala
RunService.Heartbeat:Connect(function()
    local character = LocalPlayer.Character
    if character and character:FindFirstChild("Head") then
        local head = character.Head
        local title = Folder:FindFirstChild("OwnerTitle")
        if title then
            title.Adornee = head
        end
    end
end)

-- Recreate jika respawn
LocalPlayer.CharacterAdded:Connect(function(char)
    wait(1)
    createTitle(LocalPlayer, titleText)
end)
