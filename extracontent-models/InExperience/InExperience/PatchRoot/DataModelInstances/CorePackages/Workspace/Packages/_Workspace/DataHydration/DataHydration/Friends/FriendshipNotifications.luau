local parent = script:FindFirstAncestor("DataHydration").Parent

local RealtimeDelivery = require(parent.RealtimeDelivery)
local RobloxEventReceiver = RealtimeDelivery.RobloxEventReceiver

local eventType = {
	Requested = "FriendshipRequested",
	Created = "FriendshipCreated",
	Destroyed = "FriendshipDestroyed",
	Declined = "FriendshipDeclined"
}

local robloxEventReceiver = nil

local function getRobloxEventReceiver() -- 1 equivalent call inferred from this helper
	if robloxEventReceiver == nil then
		robloxEventReceiver = RobloxEventReceiver.new(game:GetService("NotificationService"))
	end

	return robloxEventReceiver
end

local function observe(callback, callback2)
	local v = getRobloxEventReceiver():observeEvent("FriendshipNotifications", function(p) -- inferred equivalent call
		if type(p) ~= "table" or p.Type == nil then
			return
		end

		local eventArgs = p.EventArgs

		if eventArgs == nil or eventArgs.UserId1 == nil or eventArgs.UserId2 == nil then
			return
		end

		local v = callback()
		local userId1 = tostring(eventArgs.UserId1)
		local otherUserId = tostring(eventArgs.UserId2)

		if v == "" or v ~= userId1 and v ~= otherUserId then
			return
		end

		local v2 = { eventType = p.Type, otherUserId = 0, isLocalUserSender = 0 }

		if v ~= userId1 then
			otherUserId = userId1
		end

		v2.otherUserId = otherUserId
		v2.isLocalUserSender = p.Type == eventType.Requested and v == userId1
		callback2(v2)
	end)

	return function()
		v:disconnect()
	end
end

return { EventType = eventType, observe = observe }
