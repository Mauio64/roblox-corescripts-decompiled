local HttpRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpRequest")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Promise")
local HttpService = game:GetService("HttpService")

local GamePassUrlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePass/GamePassUrlBuilder")

local config = HttpRequest.config({
	requestFunction = function(p2, p3, p4)
		return HttpRequest.requestFunctions.RequestInternal(p2, p3, p4)
	end
})

local function isUnreadableSuccess(p2): boolean
	if type(p2) ~= "table" then
		return false
	end

	return p2.HttpError == Enum.HttpError.OK and p2.StatusCode == nil
end

local function requestRevokeGamePassOwnership(p2)
	return config(GamePassUrlBuilder.buildRevokeOwnershipUrl(p2), "POST", {
		postBody = HttpService:JSONEncode({})
	}):catch(function(p3)
		local v5 = type(p3) == "table" and p3.HttpError == Enum.HttpError.OK and p3.StatusCode == nil

		if v5 then
			return nil
		end

		return Promise.reject(p3)
	end)
end

return requestRevokeGamePassOwnership
