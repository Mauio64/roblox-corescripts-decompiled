local robloxEventReceiver = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/RealtimeDelivery").RobloxEventReceiver

local v5 = {
	Requested = "FriendshipRequested",
	Created = "FriendshipCreated",
	Destroyed = "FriendshipDestroyed",
	Declined = "FriendshipDeclined"
}

local robloxEventReceiver2 = nil

local function getRobloxEventReceiver()
	if robloxEventReceiver2 == nil then
		robloxEventReceiver2 = robloxEventReceiver.new(game:GetService("NotificationService"))
	end

	return robloxEventReceiver2
end

local function observe(callback, p2)
	if robloxEventReceiver2 == nil then
		robloxEventReceiver2 = robloxEventReceiver.new(game:GetService("NotificationService"))
	end

	local v6 = robloxEventReceiver2:observeEvent("FriendshipNotifications", function(p3)
		if type(p3) ~= "table" or p3.Type == nil then
			return
		end

		local eventArgs = p3.EventArgs

		if eventArgs == nil or eventArgs.UserId1 == nil or eventArgs.UserId2 == nil then
			return
		end

		local v7 = callback()
		local userId1 = tostring(eventArgs.UserId1)
		local v8 = tostring(eventArgs.UserId2)

		if v7 == "" or v7 ~= userId1 and v7 ~= v8 then
			return
		end

		local v10 = { eventType = p3.Type, otherUserId = 0, isLocalUserSender = 0 }

		if v7 ~= userId1 then
			v8 = userId1
		end

		v10.otherUserId = v8
		v10.isLocalUserSender = p3.Type == v5.Requested and v7 == userId1
		p2(v10)
	end)

	return function()
		v6:disconnect()
	end
end

return { EventType = v5, observe = observe }
