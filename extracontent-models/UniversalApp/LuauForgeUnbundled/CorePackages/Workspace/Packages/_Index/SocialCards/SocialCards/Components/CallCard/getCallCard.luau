local HttpService = game:GetService("HttpService")

local UrlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/UrlBuilder")
local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FFlagFriendsCallingDebugTraceLua")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FriendsCallingTelemetrySurface")

require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/parseCallCard")

local urlBuilder = UrlBuilder.UrlBuilder
local urlBase = UrlBuilder.UrlBase

local function getCallCard(p2, callback)
	HttpService:RequestInternal({
		Headers = { Accept = "application/json" },
		Method = "GET",
		Url = urlBuilder.new({
			base = urlBase.APIS,
			path = "call/v2/get-call-card",
			query = { callId = p2 }
		})()
	}):Start(function(p3, data)
		if data.StatusCode == 200 then
			if not FFlagFriendsCallingDebugTraceLua then
				callback(HttpService:JSONDecode(data.Body))
				return
			end

			local success, result = pcall(function()
				return HttpService:JSONDecode(data.Body)
			end)
			local v6

			if success then
				if typeof(result) == "table" and typeof(result.callCard) == "table" then
					v6 = typeof(result.callCard.status) == "string"
				else
					v6 = false
				end
			else
				v6 = success
			end

			if v6 then
				callback(result)
			else
				logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.CallCardRefreshDecodeFailed, FriendsCallingTelemetryEventType.Error, p2, {
					error = success and "invalid callCard" or tostring(result)
				})
			end
		elseif FFlagFriendsCallingDebugTraceLua then
			local callCard = FriendsCallingTelemetrySurface.CallCard
			local callCardRefreshFailed = FriendsCallingTelemetryEvent.CallCardRefreshFailed
			local err = FriendsCallingTelemetryEventType.Error

			local v8 = { httpStatus = data.StatusCode, httpError = 0, error = 0 }
			local v9 = if data.HttpError ~= nil then tostring(data.HttpError) else nil
			v8.httpError = v9
			v8.error = data.ErrorMessage
			logFriendsCallingTelemetry(callCard, callCardRefreshFailed, err, p2, v8)
		end
	end)
end

return getCallCard
