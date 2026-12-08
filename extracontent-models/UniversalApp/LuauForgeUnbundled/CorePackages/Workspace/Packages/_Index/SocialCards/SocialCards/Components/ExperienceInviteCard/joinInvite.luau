local analyticsReporters = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Analytics").AnalyticsReporters
local ExperienceService = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/ExperienceService")
local RobloxAppSessionization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/RobloxAppSessionization")
local DiscoveryAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/DiscoveryAnalytics")

local fFlagEnableExperienceInviteCardJoinAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/SharedFlags").FFlagEnableExperienceInviteCardJoinAnalytics

require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/InviteTypes")
local leaveCurrentExperience = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/leaveCurrentExperience")
local logJoinClick = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/logJoinClick").logJoinClick

local experienceService = ExperienceService.ExperienceService
local gameParams = ExperienceService.GameParams
local eventIngest = analyticsReporters.EventIngest
local sessionType = RobloxAppSessionization.SessionType
local setGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent

local chatInviteCard = DiscoveryAnalytics.Constants.Context.ChatInviteCard

local function joinInvite(data, data2)
	local placeId = data.placeId
	local fn

	if fFlagEnableExperienceInviteCardJoinAnalytics then
		pcall(function()
			local SessionService = game:GetService("SessionService")
			setGamePlaySession(SessionService, sessionType.StructuralIdentifier.GamePlayFromChat, true)

			logJoinClick({ conversationId = data2.conversationId, placeId = placeId })
		end)
		fn = function(p2)
			pcall(gamePlayIntent, eventIngest.new(game:GetService("EventIngestService")), chatInviteCard, {
				placeId = placeId,
				rootPlaceId = tonumber(data2.rootPlaceId),
				universeId = data2.universeId,
				conversationId = data2.conversationId,
				joinAttemptId = p2
			})
		end
	end

	local v5 = gameParams.fromParams({
		placeId = tonumber(placeId),
		gameInstanceId = data.gameInstanceId,
		launchData = data.launchData,
		referralPage = chatInviteCard
	})

	leaveCurrentExperience()
	experienceService:LaunchExperience(v5, chatInviteCard, fn)
end

return joinInvite
