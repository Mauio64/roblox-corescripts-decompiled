local NotificationService = game:GetService("NotificationService")

local RealtimeDelivery = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RealtimeDelivery")
local signal, v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals").createSignal(false)

local v6 = nil
local v7 = { onActivityPing = 0, onReconnected = 0 }
function v7.onActivityPing() end
function v7.onReconnected() end

local v8 = nil

local function onActivityEvent(p2)
	if type(p2) ~= "table" or (p2.type ~= "ActivityPending" or p2.surface ~= "moments") then
		return
	end

	v5(true)
	v7.onActivityPing()
end

local function onConnectionChanged(p2)
	local v9 = v8
	v8 = p2

	if p2 == Enum.ConnectionState.Connected and v9 ~= nil and v9 ~= Enum.ConnectionState.Connected then
		v7.onReconnected()
	end
end

return {
	subscribe = function(p2, p3)
		if v6 ~= nil then
			return
		end

		v7 = p2 or {
			onActivityPing = function() end,
			onReconnected = function() end
		}

		v8 = nil

		local v9 = p3 or RealtimeDelivery.RobloxEventReceiver.new(NotificationService)
		v6 = {
			v9:observeEvent("EngagementActivityV1", onActivityEvent),
			v9:observeEvent("signalR", onConnectionChanged)
		}
	end,
	unsubscribe = function()
		if v6 ~= nil then
			for k, v9 in v6 do
				v9:disconnect()
			end

			v6 = nil
		end
	end,
	getIsActivityPending = signal,
	clearPendingActivity = function()
		v5(false)
	end
}
