local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent

local BlockingUtility = require(parent.BlockingUtility)
local Signals = require(parent.Signals)

local getLocalUserId = require(FriendsChat.Utils.getLocalUserId)
local createInServerPlayersStore = require(script.createInServerPlayersStore)

local Players = game:GetService("Players")

local function connectUserIds(object, callback) -- 2 equivalent calls inferred from this helper
	local connection = object:Connect(function(p)
		callback(p.UserId)
	end)
	return function()
		connection:Disconnect()
	end
end

return Signals.createComputed(function()
	return createInServerPlayersStore({
		getLocalUserId = getLocalUserId,
		getPlayerUserIds = function()
			local userIds = {}

			for _, v in Players:GetPlayers() do
				table.insert(userIds, v.UserId)
			end

			return userIds
		end,
		onPlayerAdded = function(callback)
			return connectUserIds(Players.PlayerAdded, callback) -- inferred equivalent call
		end,
		onPlayerRemoving = function(callback)
			return connectUserIds(Players.PlayerRemoving, callback) -- inferred equivalent call
		end,
		isBlocked = function(p: number)
			return BlockingUtility:IsPlayerBlockedByUserId(p)
		end,
		onBlockedStatusChanged = function(callback)
			local connection = BlockingUtility:GetBlockedStatusChangedEvent():Connect(callback)
			return function()
				connection:Disconnect()
			end
		end
	})
end)
