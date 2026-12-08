local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")

local t = require(CorePackages.Packages.t)
local MessageBus = require(CorePackages.Workspace.Packages.MessageBus)
local messageBus = MessageBus.MessageBus

local messageDescriptor = {
	mid = messageBus.getMessageId("CoplaySession", "statusChanged"),
	validateParams = t.strictInterface({ universeId = t.string, isCoplaySession = t.boolean })
}

local function createCoplaySessionReporter(data)
	local connections = {}
	local v = false
	local v2 = false

	local function stop() -- 1 equivalent call inferred from this helper
		v = false

		for _, connection in connections do
			connection:Disconnect()
		end

		table.clear(connections)
	end

	local function publish(isCoplaySession: boolean) -- 2 equivalent calls inferred from this helper
		data.publish({ universeId = data.getUniverseId(), isCoplaySession = isCoplaySession })
	end

	local function reportFriendStatus(p, friendStatus) -- 1 equivalent call inferred from this helper
		local localPlayer = data.players.LocalPlayer

		if
			v
			and localPlayer
			and localPlayer.Parent == data.players
			and p ~= localPlayer
			and p.Parent == data.players
			and friendStatus == Enum.FriendStatus.Friend
		then
			v2 = true
			stop() -- inferred equivalent call
			publish(true) -- inferred equivalent call
		end
	end

	local function lookUpFriendStatus(p, p2)
		local success, friendStatus = pcall(p.GetFriendStatus, p, p2)

		if success then
			reportFriendStatus(p2, friendStatus) -- inferred equivalent call
		end
	end

	local function checkPlayer(p) -- 1 equivalent call inferred from this helper
		local localPlayer = data.players.LocalPlayer

		if
			v
			and localPlayer
			and localPlayer.Parent == data.players
			and p ~= localPlayer
			and p.Parent == data.players
		then
			task.spawn(lookUpFriendStatus, localPlayer, p)
		end
	end

	return {
		start = function()
			local localPlayer = data.players.LocalPlayer

			if v or v2 or not localPlayer then
				return
			end

			v = true
			publish(false) -- inferred equivalent call
			table.insert(connections, localPlayer.FriendStatusChanged:Connect(reportFriendStatus))
			table.insert(connections, data.players.PlayerAdded:Connect(checkPlayer))

			for _, v3 in data.players:GetPlayers() do
				checkPlayer(v3) -- inferred equivalent call
			end
		end,
		stop = stop
	}
end

local default = nil

local function getDefault()
	if default == nil then
		default = createCoplaySessionReporter({
			players = Players,
			getUniverseId = function()
				return (tostring(game.GameId))
			end,
			publish = function(p)
				messageBus.publish(messageDescriptor, p)
			end
		})
	end

	return default
end

return {
	new = createCoplaySessionReporter,
	getDefault = getDefault,
	MessageDescriptor = messageDescriptor
}
