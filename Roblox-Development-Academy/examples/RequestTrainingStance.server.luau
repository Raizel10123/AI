-- Educational server-authoritative RemoteEvent example.
-- Place this Script in ServerScriptService, not a LocalScript.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = ReplicatedStorage:FindFirstChild("RequestTrainingStance")
if remote == nil then
    remote = Instance.new("RemoteEvent")
    remote.Name = "RequestTrainingStance"
    remote.Parent = ReplicatedStorage
end

local allowedStances = {
    Guard = true,
    Focus = true,
}
local lastRequest: {[Player]: number} = {}
local MIN_INTERVAL = 0.25

remote.OnServerEvent:Connect(function(player: Player, stance: any)
    if typeof(stance) ~= "string" or not allowedStances[stance] then
        return
    end

    local now = os.clock()
    local previous = lastRequest[player]
    if previous ~= nil and now - previous < MIN_INTERVAL then
        return
    end

    lastRequest[player] = now

    -- The client requests a stance, but the server chooses whether it is valid.
    -- Real games must also check game state, cooldowns, and permissions.
    player:SetAttribute("TrainingStance", stance)
end)

Players.PlayerRemoving:Connect(function(player: Player)
    lastRequest[player] = nil
end)
