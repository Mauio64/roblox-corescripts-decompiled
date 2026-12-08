local parent = script.Parent
local parent2 = parent:FindFirstAncestor("SocialCards").Parent

local HttpClient = require(parent2.HttpClient)
local UrlBuilder = require(parent2.UrlBuilder)
local UrlBase = UrlBuilder.UrlBase

require(parent.InviteTypes)
local toId = require(parent.toId)
local toNonEmptyString = require(parent.toNonEmptyString)

local function decode(p, p2)
	local notificationExperienceInviteData = (typeof(p) ~= "table" and {} or p).notificationExperienceInviteData

	if typeof(notificationExperienceInviteData) ~= "table" then
		error("Malformed resolve-link response")
	end

	if toId(notificationExperienceInviteData.universeId) ~= p2.universeId then
		return nil
	end

	local launchData = toNonEmptyString(notificationExperienceInviteData.launchData)
	local placeId = toId(notificationExperienceInviteData.placeId)

	if notificationExperienceInviteData.status == "Valid" and placeId ~= nil then
		return {
			placeId = placeId,
			gameInstanceId = toNonEmptyString(notificationExperienceInviteData.instanceId),
			launchData = launchData
		}
	end

	return { placeId = p2.rootPlaceId, launchData = launchData }
end

local function resolveInviteLink(linkId: string, p, network)
	local fetched = HttpClient.fetch({
		method = "POST",
		url = UrlBase.APIS .. "/sharelinks/v1/resolve-link",
		body = { linkId = linkId, linkType = "NotificationExperienceInvite" },
		headers = { Accept = "application/json" },
		analyticsKey = "social-cards.resolve-invite-link",
		decode = function(p2)
			return decode(p2, p)
		end,
		retry = false,
		network = network
	})

	return HttpClient.asPromise(fetched):timeout(5):catch(function(): nil
		return nil
	end)
end

return resolveInviteLink
