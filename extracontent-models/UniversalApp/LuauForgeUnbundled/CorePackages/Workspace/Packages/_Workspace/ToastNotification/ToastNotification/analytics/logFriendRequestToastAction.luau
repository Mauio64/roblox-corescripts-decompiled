local TelemetryService = game:GetService("TelemetryService")

local v5 = {
	eventName = "FriendRequestToastActionCounter",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 11, 30 },
	description = [[
Counts in-experience friend request toast Accept and Decline taps for senders outside the server.
Custom field "action" is "accept" or "decline"; "result" is "success" or "failure".
		]]
}

return function(p2, p3)
	TelemetryService:LogCounter(v5, {
		customFields = { action = p2, result = p3 }
	}, 1)
end
