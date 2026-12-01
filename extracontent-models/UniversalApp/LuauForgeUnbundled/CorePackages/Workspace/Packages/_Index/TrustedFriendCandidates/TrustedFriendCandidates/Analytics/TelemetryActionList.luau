local SocialLuaAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/SocialLuaAnalytics")
local supportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local eventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local sources = SocialLuaAnalytics.Analytics.Enums.Sources

local ButtonNames = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/ButtonNames")
local EventNames = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/EventNames")

local function identity(p2)
	return p2
end

local friendsLandingTrustedCandidates = sources.FriendsLandingTrustedCandidates

local v5 = {
	targetUserId = identity,
	absolutePosition = identity,
	contextType = identity,
	friendRequestOriginSource = identity,
	candidateState = identity
}

local function rowEvent(p2, p3, p4)
	return {
		description = p2,
		lastUpdated = { 26, 11, 11 },
		backendsList = {
			{
				type = supportedTelemetryBackends.EventIngest,
				overrideName = function()
					return p3
				end,
				staticCustomFields = p4,
				dynamicCustomFields = v5
			},
			{ type = supportedTelemetryBackends.RobloxTelemetryCounter }
		}
	}
end

return {
	defaults = {
		throttlingThousandths = game:DefineFastInt(
			"TrustedFriendCandidatesAnalyticsThrottlingThousandths",
			10000
		),
		links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/trusted_connections.proto"
	},
	[EventNames.SectionSeen] = {
		description = "Trusted friend candidates section shown",
		lastUpdated = { 26, 11, 11 },
		backendsList = {
			{
				type = supportedTelemetryBackends.EventIngest,
				overrideName = function()
					return eventTypes.UserSeen
				end,
				staticCustomFields = {
					eventContext = contexts.FriendsLanding,
					namespace = "TrustedFriendCandidates",
					source = friendsLandingTrustedCandidates
				}
			},
			{ type = supportedTelemetryBackends.RobloxTelemetryCounter }
		}
	},
	[EventNames.RowSeen] = rowEvent("Trusted friend candidate rows shown", eventTypes.UserSeen, {
		eventContext = contexts.FriendsLanding,
		namespace = "TrustedFriendCandidates",
		source = friendsLandingTrustedCandidates
	}),
	[EventNames.AddClicked] = rowEvent("Trusted friend candidate Add button clicked", eventTypes.ButtonClick, {
		eventContext = contexts.FriendsLanding,
		namespace = "TrustedFriendCandidates",
		source = friendsLandingTrustedCandidates,
		btn = ButtonNames.AddTrustedConnection
	}),
	[EventNames.AcceptClicked] = rowEvent(
		"Trusted friend candidate Accept button clicked",
		eventTypes.ButtonClick,
		{
			eventContext = contexts.FriendsLanding,
			namespace = "TrustedFriendCandidates",
			source = friendsLandingTrustedCandidates,
			btn = ButtonNames.AcceptTrustedConnection
		}
	)
}
