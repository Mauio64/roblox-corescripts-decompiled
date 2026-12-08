local HttpRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/PioneerInviteFilter/HttpRequest")
local fFlagPioneerHideOtherGameInvites = require("@game/CorePackages/Workspace/Packages/_Workspace/PioneerInviteFilter/SharedFlags").FFlagPioneerHideOtherGameInvites
local v5 = if fFlagPioneerHideOtherGameInvites then require("@game/CorePackages/Workspace/Packages/_Workspace/PioneerInviteFilter/PioneerUtils") else nil
local PostResolveShareLink = require("@game/CorePackages/Workspace/Packages/_Index/PioneerInviteFilter/PioneerInviteFilter/Requests/PostResolveShareLink")

local v6 = if fFlagPioneerHideOtherGameInvites then v5.isPioneerLaunch() else false

local function isForCurrentGame(experienceInviteData, p2): boolean
	local v7 = if p2 then p2.universeId else game.GameId
	local placeId = if p2 then p2.placeId else game.PlaceId

	local universeId = tonumber(experienceInviteData.universeId)

	if universeId ~= nil and universeId > 0 and v7 > 0 then
		return universeId == v7
	end

	local placeId2 = tonumber(experienceInviteData.placeId)

	if placeId2 == nil or placeId2 <= 0 then
		return false
	end

	return placeId2 == placeId or placeId2 == v5.PioneerInfo.getPioneerRootPlaceId()
end

return {
	isActive = function()
		return v6
	end,
	isForCurrentGame = isForCurrentGame,
	isShareLinkForCurrentGame = function(value, p2)
		local v7 = string.match(value, "[?&]code=([^&#]+)")
		local v8 = string.match(value, "[?&]type=([^&#]+)")

		if not (v7 and v8) then
			return false
		end

		local success, result, v9 = pcall(function()
			return PostResolveShareLink(
				p2 or HttpRequest.config({
					requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
					maxRetryCount = 0
				}),
				v7,
				v8
			):await()
		end)

		if not (success and result and v9 and v9.responseBody) then
			return false
		end

		local experienceInviteData = v9.responseBody.experienceInviteData
			or v9.responseBody.notificationExperienceInviteData
		return experienceInviteData ~= nil and isForCurrentGame(experienceInviteData)
	end
}
