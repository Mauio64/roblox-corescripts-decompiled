local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local AppStorageService = game:GetService("AppStorageService")

local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingDebugTraceLua")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEvent")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEventType")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetrySurface")
local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/getLocalUserId")

local v5 = {
	eventName = "FriendsCallingDebugTrace",
	backends = { "Points" },
	throttlingPercentage = game:DefineFastInt("FriendsCallingDebugTraceLuaThrottleHundredthsPercent", 0),
	lastUpdated = { 2026, 12, 1 },
	description = "Per-callId debug trace of LuaApp friends-calling actions, state, and failures."
}

local function encodeDetail(items)
	if items == nil or next(items) == nil then
		return "{}"
	end

	local success, result = pcall(HttpService.JSONEncode, HttpService, items)

	if success then
		return result
	end

	return "{\"encodeError\":true}"
end

local function getUserId()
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

local function sendDebugTrace(p2, p3, p4, value, p5)
	pcall(function()
		local v6 = {
			source = "LuaApp",
			surface = p2,
			callId = value or "",
			event = p3,
			event_type = p4,
			detail = 0
		}

		local v7 = p5
		local v8

		if v7 == nil or next(v7) == nil then
			v8 = "{}"
		else
			local success, result = pcall(HttpService.JSONEncode, HttpService, v7)
			v8 = not success and "{\"encodeError\":true}" or result
		end

		v6.detail = v8
		local success, result = pcall(getLocalUserId)
		local v9 = if success and result ~= nil then tostring(result) else nil

		if v9 ~= nil then
			v6.userId = v9
		end

		local success2, result2 = pcall(function()
			return AppStorageService:GetItem("BrowserTrackerId")
		end)

		if not success2 or typeof(result2) ~= "string" or result2 == "" or result2 == "-1" then
			result2 = nil
		end

		if result2 ~= nil then
			v6.deviceId = result2
		end

		TelemetryService:LogEvent(v5, {
			customFields = v6,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddOsInfo,
				Enum.TelemetryStandardizedField.AddSessionInfo
			}
		})
	end)
end

local function logFriendsCallingTelemetry(p2, p3, p4, value, p5)
	if FFlagFriendsCallingDebugTraceLua then
		pcall(function()
			local v6 = {
				source = "LuaApp",
				surface = p2,
				callId = value or "",
				event = p3,
				event_type = p4,
				detail = 0
			}

			local v7 = p5
			local v8

			if v7 == nil or next(v7) == nil then
				v8 = "{}"
			else
				local success, result = pcall(HttpService.JSONEncode, HttpService, v7)
				v8 = not success and "{\"encodeError\":true}" or result
			end

			v6.detail = v8
			local success, result = pcall(getLocalUserId)
			local v9 = if success and result ~= nil then tostring(result) else nil

			if v9 ~= nil then
				v6.userId = v9
			end

			local success2, result2 = pcall(function()
				return AppStorageService:GetItem("BrowserTrackerId")
			end)

			if not success2 or typeof(result2) ~= "string" or result2 == "" or result2 == "-1" then
				result2 = nil
			end

			if result2 ~= nil then
				v6.deviceId = result2
			end

			TelemetryService:LogEvent(v5, {
				customFields = v6,
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddOsInfo,
					Enum.TelemetryStandardizedField.AddSessionInfo
				}
			})
		end)
	end
end

return logFriendsCallingTelemetry
