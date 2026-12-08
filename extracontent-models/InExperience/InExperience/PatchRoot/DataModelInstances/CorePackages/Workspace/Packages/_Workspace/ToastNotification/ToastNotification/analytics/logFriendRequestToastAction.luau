local TelemetryService = game:GetService("TelemetryService")

local v = {
	eventName = "FriendRequestToastActionCounter",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 11, 30 },
	description = [[
		Counts in-experience friend request toast Accept and Decline taps for senders outside the server.
		Custom field "action" is "accept" or "decline"; "result" is "success" or "failure".
	]]
}

return function(action: string, p: string)
	TelemetryService:LogCounter(v, {
		customFields = { action = action, result = p }
	}, 1)
end
