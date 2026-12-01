local parent = script:FindFirstAncestor("DataHydration").Parent

local HttpRequest = require(parent.HttpRequest)
local Promise = require(parent.Promise)
local HttpService = game:GetService("HttpService")

local GamePassUrlBuilder = require(script.Parent.GamePassUrlBuilder)

local config = HttpRequest.config({
	requestFunction = function(p: string, p2: string, p3)
		return HttpRequest.requestFunctions.RequestInternal(p, p2, p3)
	end
})

local function isUnreadableSuccess(p): boolean -- 1 equivalent call inferred from this helper
	return type(p) == "table" and p.HttpError == Enum.HttpError.OK and p.StatusCode == nil
end

local function requestRevokeGamePassOwnership(p: string)
	return config(GamePassUrlBuilder.buildRevokeOwnershipUrl(p), "POST", {
		postBody = HttpService:JSONEncode({})
	}):catch(function(p2)
		if isUnreadableSuccess(p2) then -- inferred equivalent call
			return nil
		end

		return Promise.reject(p2)
	end)
end

return requestRevokeGamePassOwnership
