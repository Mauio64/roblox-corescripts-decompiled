local pioneerInviteFilter = script:FindFirstAncestor("PioneerInviteFilter")
local parent = pioneerInviteFilter.Parent

local HttpRequest = require(parent.HttpRequest)
local SharedFlags = require(parent.SharedFlags)
local FFlagPioneerHideOtherGameInvites = SharedFlags.FFlagPioneerHideOtherGameInvites
local PioneerUtils

if FFlagPioneerHideOtherGameInvites then
	PioneerUtils = require(parent.PioneerUtils)
else
	PioneerUtils = nil
end

local PostResolveShareLink = require(pioneerInviteFilter.Requests.PostResolveShareLink)
local v

if FFlagPioneerHideOtherGameInvites then
	v = PioneerUtils.isPioneerLaunch()
else
	v = false
end

local function isForCurrentGame(experienceInviteData, p): boolean
	local v2 = if p then p.universeId else game.GameId
	local placeId = if p then p.placeId else game.PlaceId

	local universeId = tonumber(experienceInviteData.universeId)

	if universeId ~= nil and universeId > 0 and v2 > 0 then
		return universeId == v2
	end

	local placeId2 = tonumber(experienceInviteData.placeId)

	if placeId2 == nil or placeId2 <= 0 then
		return false
	end

	return placeId2 == placeId or placeId2 == PioneerUtils.PioneerInfo.getPioneerRootPlaceId()
end

local PioneerInviteFilter = {}

function PioneerInviteFilter.isActive()
	return v
end

PioneerInviteFilter.isForCurrentGame = isForCurrentGame

function PioneerInviteFilter.isShareLinkForCurrentGame(value: string, callback)
	local v2 = string.match(value, "[?&]code=([^&#]+)")
	local v3 = string.match(value, "[?&]type=([^&#]+)")

	if not (v2 and v3) then
		return false
	end

	local success, result, v4 = pcall(function()
		return PostResolveShareLink(
			callback or HttpRequest.config({
				requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
				maxRetryCount = 0
			}),
			v2,
			v3
		):await()
	end)

	if not (success and result and v4 and v4.responseBody) then
		return false
	end

	local experienceInviteData = v4.responseBody.experienceInviteData
		or v4.responseBody.notificationExperienceInviteData
	return experienceInviteData ~= nil and isForCurrentGame(experienceInviteData)
end

return PioneerInviteFilter
