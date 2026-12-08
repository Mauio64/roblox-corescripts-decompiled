local FriendsCalling = script:FindFirstAncestor("FriendsCalling")

local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local AppStorageService = game:GetService("AppStorageService")

local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)

local v = {
	eventName = "FriendsCallingDebugTrace",
	backends = { "Points" },
	throttlingPercentage = game:DefineFastInt("FriendsCallingDebugTraceLuaThrottleHundredthsPercent", 0),
	lastUpdated = { 2026, 12, 1 },
	description = "Per-callId debug trace of LuaApp friends-calling actions, state, and failures."
}

local function encodeDetail(items) -- 1 equivalent call inferred from this helper
	if items == nil or next(items) == nil then
		return "{}"
	end

	local success, result = pcall(HttpService.JSONEncode, HttpService, items)
	return if success then result else "{\"encodeError\":true}"
end

local function getUserId() -- 1 equivalent call inferred from this helper
	local success, result = pcall(getLocalUserId)

	if success and result ~= nil then
		return (tostring(result))
	end

	return nil
end

local function getDeviceId()
	local success, result = pcall(function()
		return AppStorageService:GetItem("BrowserTrackerId")
	end)

	if success and typeof(result) == "string" and result ~= "" and result ~= "-1" then
		return result
	end

	return nil
end

local function sendDebugTrace(surface, event, event_type, value: string?, items) -- 1 equivalent call inferred from this helper
	pcall(function()
		local customFields = {
			source = "LuaApp",
			surface = surface,
			callId = value or "",
			event = event,
			event_type = event_type,
			detail = encodeDetail(items) -- inferred equivalent call
		}
		local userId = getUserId() -- inferred equivalent call

		if userId ~= nil then
			customFields.userId = userId
		end

		local success, result = pcall(function()
			return AppStorageService:GetItem("BrowserTrackerId")
		end)

		if not success or typeof(result) ~= "string" or result == "" or result == "-1" then
			result = nil
		end

		if result ~= nil then
			customFields.deviceId = result
		end

		TelemetryService:LogEvent(v, {
			customFields = customFields,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddOsInfo,
				Enum.TelemetryStandardizedField.AddSessionInfo
			}
		})
	end)
end

local function logFriendsCallingTelemetry(surface, event, event_type, value: string?, p)
	if FFlagFriendsCallingDebugTraceLua then
		sendDebugTrace(surface, event, event_type, value, p) -- inferred equivalent call
	end
end

return logFriendsCallingTelemetry
