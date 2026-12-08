local parent = script.Parent
local parent2 = parent:FindFirstAncestor("SocialCards").Parent

local Analytics = require(parent2.Analytics)
local AnalyticsReporters = Analytics.AnalyticsReporters
local ExperienceService = require(parent2.ExperienceService)
local RobloxAppSessionization = require(parent2.RobloxAppSessionization)
local DiscoveryAnalytics = require(parent2.DiscoveryAnalytics)

local SharedFlags = require(parent2.SharedFlags)
local FFlagEnableExperienceInviteCardJoinAnalytics = SharedFlags.FFlagEnableExperienceInviteCardJoinAnalytics

require(parent.InviteTypes)
local leaveCurrentExperience = require(parent.leaveCurrentExperience)
local logJoinClick = require(parent.logJoinClick)
local logJoinClick2 = logJoinClick.logJoinClick

local experienceService = ExperienceService.ExperienceService
local GameParams = ExperienceService.GameParams
local EventIngest = AnalyticsReporters.EventIngest
local SessionType = RobloxAppSessionization.SessionType
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent

local ChatInviteCard = DiscoveryAnalytics.Constants.Context.ChatInviteCard

local function joinInvite(data, data2)
	local placeId = data.placeId
	local fn

	if FFlagEnableExperienceInviteCardJoinAnalytics then
		pcall(function()
			local SessionService = game:GetService("SessionService")
			SetGamePlaySession(SessionService, SessionType.StructuralIdentifier.GamePlayFromChat, true)

			logJoinClick2({ conversationId = data2.conversationId, placeId = placeId })
		end)
		fn = function(joinAttemptId: string?)
			pcall(gamePlayIntent, EventIngest.new(game:GetService("EventIngestService")), ChatInviteCard, {
				placeId = placeId,
				rootPlaceId = tonumber(data2.rootPlaceId),
				universeId = data2.universeId,
				conversationId = data2.conversationId,
				joinAttemptId = joinAttemptId
			})
		end
	end

	local v = GameParams.fromParams({
		placeId = tonumber(placeId),
		gameInstanceId = data.gameInstanceId,
		launchData = data.launchData,
		referralPage = ChatInviteCard
	})

	leaveCurrentExperience()
	experienceService:LaunchExperience(v, ChatInviteCard, fn)
end

return joinInvite
