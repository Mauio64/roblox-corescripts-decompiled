local parent = script:FindFirstAncestor("DataHydration").Parent

local Http = require(parent.Http)
local HttpRequest = require(parent.HttpRequest)
local Promise = require(parent.Promise)
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder

local Url = Http.Url

local v = urlBuilder.new({ base = Url.APIS_URL, path = "voting-api/vote/game-pass/{gamePassId}" })

local config = HttpRequest.config({
	requestFunction = function(p: string, p2: string, p3)
		return HttpRequest.requestFunctions.RequestInternal(p, p2, p3)
	end,
	maxRetryCount = 0
})

local function requestGamePassVote(gamePassId: string, flag: boolean?)
	local v2 = v({ gamePassId = gamePassId })

	if flag ~= nil then
		v2 = `{v2}?vote={tostring(flag)}`
	end

	return config(v2, "POST", { postBody = HttpService:JSONEncode({}) }):andThen(function(p)
		local responseBody = p and p.responseBody

		if type(responseBody) == "table" and responseBody.success == false then
			return Promise.reject({ refused = true, reasonForNotVoteable = responseBody.modalType })
		end

		local model

		if type(responseBody) == "table" and responseBody.success == true then
			model = responseBody.model
		end

		local upVotes

		if type(model) == "table" then
			upVotes = tonumber(model.upVotes)
		end

		local downVotes

		if type(model) == "table" then
			downVotes = tonumber(model.downVotes)
		end

		if upVotes == nil or downVotes == nil then
			return Promise.reject({})
		end

		return { upVotes = upVotes, downVotes = downVotes }
	end)
end

return requestGamePassVote
