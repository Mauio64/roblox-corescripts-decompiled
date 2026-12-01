local parent = script:FindFirstAncestor("UserAgreements").Parent

local Http = require(parent.Http)
local Url = Http.Url
local Loggers = require(parent.Loggers)
local Logger = Loggers.Logger
local v = Logger.new(Logger, "UserAgreements")

local UserAgreementsCounterNames = require(script.Parent.UserAgreementsCounterNames)

game:DefineFastInt("LuaFetchUpdatedUserAgreementsErrorsThrottling", 10000)

return function(callback, p)
	local url = Url.APIS_URL .. "user-agreements/v1/agreements-resolution-signup/Web"
	return callback(url, "GET"):andThen(function(p2)
		if p2.responseCode == 200 then
			return p2.responseBody
		end
	end, function(data)
		v:warning(string.format(
			"Url: %s, Status: %s, isJSONValid: %s",
			url,
			tostring(data.HttpError),
			(tostring(data.isJSONValid))
		))

		if p then
			p.Diag:reportCounter(UserAgreementsCounterNames.FetchAgreementsHttpRequestFailure, 1)
			p.InfluxDb:reportSeries(
				script.Name,
				{ url = url, statusCode = data.StatusCode, errorMessage = data.Body },
				game:GetFastInt("LuaFetchUpdatedUserAgreementsErrorsThrottling")
			)
		end
	end)
end
