local HttpService = game:GetService("HttpService")

local parent = script:FindFirstAncestor("SocialCards").Parent

local UrlBuilder = require(parent.UrlBuilder)
local FFlagFriendsCallingDebugTraceLua = require(parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local logFriendsCallingTelemetry = require(parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(parent.FriendsCalling.FriendsCallingTelemetrySurface)

require(script.Parent.parseCallCard)

local urlBuilder = UrlBuilder.UrlBuilder
local UrlBase = UrlBuilder.UrlBase

local function getCallCard(callId: string, callback)
	HttpService:RequestInternal({
		Headers = { Accept = "application/json" },
		Method = "GET",
		Url = urlBuilder.new({
			base = UrlBase.APIS,
			path = "call/v2/get-call-card",
			query = { callId = callId }
		})()
	}):Start(function(_, data)
		if data.StatusCode == 200 then
			if not FFlagFriendsCallingDebugTraceLua then
				callback(HttpService:JSONDecode(data.Body))
				return
			end

			local success, result = pcall(function()
				return HttpService:JSONDecode(data.Body)
			end)
			local v

			if success then
				if typeof(result) == "table" and typeof(result.callCard) == "table" then
					v = typeof(result.callCard.status) == "string"
				else
					v = false
				end
			else
				v = success
			end

			if v then
				callback(result)
			else
				logFriendsCallingTelemetry(
					FriendsCallingTelemetrySurface.CallCard,
					FriendsCallingTelemetryEvent.CallCardRefreshDecodeFailed,
					FriendsCallingTelemetryEventType.Error,
					callId,
					{
						error = success and "invalid callCard" or tostring(result)
					}
				)
			end
		elseif FFlagFriendsCallingDebugTraceLua then
			local callCard = FriendsCallingTelemetrySurface.CallCard
			local callCardRefreshFailed = FriendsCallingTelemetryEvent.CallCardRefreshFailed
			local err = FriendsCallingTelemetryEventType.Error

			local v = { httpStatus = data.StatusCode, httpError = 0, error = 0 }
			local httpError

			if data.HttpError ~= nil then
				httpError = tostring(data.HttpError)
			end

			v.httpError = httpError
			v.error = data.ErrorMessage
			logFriendsCallingTelemetry(callCard, callCardRefreshFailed, err, callId, v)
		end
	end)
end

return getCallCard
