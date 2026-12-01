local Http = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Http")
local HttpRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpRequest")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Promise")
local HttpService = game:GetService("HttpService")
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/UrlBuilder").UrlBuilder

local url = Http.Url

local v5 = urlBuilder.new({
	base = url.APIS_URL,
	path = "voting-api/vote/game-pass/{gamePassId}"
})

local config = HttpRequest.config({
	requestFunction = function(p2, p3, p4)
		return HttpRequest.requestFunctions.RequestInternal(p2, p3, p4)
	end,
	maxRetryCount = 0
})

local function requestGamePassVote(p2, p3)
	local v6 = v5({ gamePassId = p2 })

	if p3 ~= nil then
		v6 = `{v6}?vote={tostring(p3)}`
	end

	return config(v6, "POST", { postBody = HttpService:JSONEncode({}) }):andThen(function(p4)
		local responseBody = p4 and p4.responseBody

		if type(responseBody) == "table" and responseBody.success == false then
			return Promise.reject({
				refused = true,
				reasonForNotVoteable = responseBody.modalType
			})
		end

		local model

		if type(responseBody) == "table" and responseBody.success == true then
			model = responseBody.model
		end

		local upVotes = if type(model) == "table" then tonumber(model.upVotes) else nil
		local downVotes = if type(model) == "table" then tonumber(model.downVotes) else nil

		if upVotes == nil or downVotes == nil then
			return Promise.reject({})
		end

		return { upVotes = upVotes, downVotes = downVotes }
	end)
end

return requestGamePassVote
