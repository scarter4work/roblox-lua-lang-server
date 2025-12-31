-- Test Roblox Luau script
local Players = game:GetService("Players")

local function onPlayerAdded(player: Player)
    print("Player joined:", player.Name)

    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local coins = Instance.new("IntValue")
    coins.Name = "Coins"
    coins.Value = 0
    coins.Parent = leaderstats
end

Players.PlayerAdded:Connect(onPlayerAdded)

-- Test with an intentional type error
local badValue: string = 123
