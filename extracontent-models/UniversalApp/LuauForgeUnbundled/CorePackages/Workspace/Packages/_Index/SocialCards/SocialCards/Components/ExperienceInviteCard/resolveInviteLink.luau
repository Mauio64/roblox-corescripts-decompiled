local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/HttpClient")
local urlBase = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/UrlBuilder").UrlBase

require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/InviteTypes")
local toId = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/toId")
local toNonEmptyString = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/toNonEmptyString")

local function decode(p2, p3)
	local notificationExperienceInviteData = (typeof(p2) ~= "table" and {} or p2).notificationExperienceInviteData

	if typeof(notificationExperienceInviteData) ~= "table" then
		error("Malformed resolve-link response")
	end

	if toId(notificationExperienceInviteData.universeId) ~= p3.universeId then
		return nil
	end

	local v5 = toNonEmptyString(notificationExperienceInviteData.launchData)
	local v6 = toId(notificationExperienceInviteData.placeId)

	if notificationExperienceInviteData.status == "Valid" and v6 ~= nil then
		return {
			placeId = v6,
			gameInstanceId = toNonEmptyString(notificationExperienceInviteData.instanceId),
			launchData = v5
		}
	end

	return { placeId = p3.rootPlaceId, launchData = v5 }
end

local function resolveInviteLink(p2, p3, p4)
	local fetched = HttpClient.fetch({
		method = "POST",
		url = urlBase.APIS .. "/sharelinks/v1/resolve-link",
		body = { linkId = p2, linkType = "NotificationExperienceInvite" },
		headers = { Accept = "application/json" },
		analyticsKey = "social-cards.resolve-invite-link",
		decode = function(p5)
			return decode(p5, p3)
		end,
		retry = false,
		network = p4
	})

	return HttpClient.asPromise(fetched):timeout(5):catch(function(): nil
		return nil
	end)
end

return resolveInviteLink
