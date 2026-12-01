local parent = script:FindFirstAncestor("Moments").Parent

local NotificationService = game:GetService("NotificationService")

local RealtimeDelivery = require(parent.RealtimeDelivery)
local Signals = require(parent.Signals)

local signal, v = Signals.createSignal(false)

local v2 = nil
local v3 = { onActivityPing = 0, onReconnected = 0 }
function v3.onActivityPing() end
function v3.onReconnected() end

local v4 = nil

local function onActivityEvent(p)
	if type(p) ~= "table" or (p.type ~= "ActivityPending" or p.surface ~= "moments") then
		return
	end

	v(true)
	v3.onActivityPing()
end

local function onConnectionChanged(p)
	local v5 = v4
	v4 = p

	if p == Enum.ConnectionState.Connected and v5 ~= nil and v5 ~= Enum.ConnectionState.Connected then
		v3.onReconnected()
	end
end

local ActivitySubscription = {}

function ActivitySubscription.subscribe(p, p2)
	if v2 ~= nil then
		return
	end

	v3 = p or {
		onActivityPing = function() end,
		onReconnected = function() end
	}

	v4 = nil

	local v5 = p2 or RealtimeDelivery.RobloxEventReceiver.new(NotificationService)
	v2 = { v5:observeEvent("EngagementActivityV1", onActivityEvent), v5:observeEvent("signalR", onConnectionChanged) }
end

function ActivitySubscription.unsubscribe()
	if v2 ~= nil then
		for _, v5 in v2 do
			v5:disconnect()
		end

		v2 = nil
	end
end

ActivitySubscription.getIsActivityPending = signal

function ActivitySubscription.clearPendingActivity()
	v(false)
end

return ActivitySubscription
