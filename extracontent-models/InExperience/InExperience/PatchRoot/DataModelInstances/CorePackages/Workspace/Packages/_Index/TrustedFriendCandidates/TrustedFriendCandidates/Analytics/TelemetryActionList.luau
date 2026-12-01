local parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local SocialLuaAnalytics = require(parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local Sources = SocialLuaAnalytics.Analytics.Enums.Sources

local ButtonNames = require(script.Parent.ButtonNames)
local EventNames = require(script.Parent.EventNames)

local function identity(p)
	return p
end

local FriendsLandingTrustedCandidates = Sources.FriendsLandingTrustedCandidates

local dynamicCustomFields = {
	targetUserId = identity,
	absolutePosition = identity,
	contextType = identity,
	friendRequestOriginSource = identity,
	candidateState = identity
}

local function rowEvent(description: string, p: string, staticCustomFields)
	return {
		description = description,
		lastUpdated = { 26, 11, 11 },
		backendsList = {
			{
				type = SupportedTelemetryBackends.EventIngest,
				overrideName = function()
					return p
				end,
				staticCustomFields = staticCustomFields,
				dynamicCustomFields = dynamicCustomFields
			},
			{ type = SupportedTelemetryBackends.RobloxTelemetryCounter }
		}
	}
end

return {
	defaults = {
		throttlingThousandths = game:DefineFastInt("TrustedFriendCandidatesAnalyticsThrottlingThousandths", 10000),
		links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/trusted_connections.proto"
	},
	[EventNames.SectionSeen] = {
		description = "Trusted friend candidates section shown",
		lastUpdated = { 26, 11, 11 },
		backendsList = {
			{
				type = SupportedTelemetryBackends.EventIngest,
				overrideName = function()
					return EventTypes.UserSeen
				end,
				staticCustomFields = {
					eventContext = Contexts.FriendsLanding,
					namespace = "TrustedFriendCandidates",
					source = FriendsLandingTrustedCandidates
				}
			},
			{ type = SupportedTelemetryBackends.RobloxTelemetryCounter }
		}
	},
	[EventNames.RowSeen] = rowEvent("Trusted friend candidate rows shown", EventTypes.UserSeen, {
		eventContext = Contexts.FriendsLanding,
		namespace = "TrustedFriendCandidates",
		source = FriendsLandingTrustedCandidates
	}),
	[EventNames.AddClicked] = rowEvent("Trusted friend candidate Add button clicked", EventTypes.ButtonClick, {
		eventContext = Contexts.FriendsLanding,
		namespace = "TrustedFriendCandidates",
		source = FriendsLandingTrustedCandidates,
		btn = ButtonNames.AddTrustedConnection
	}),
	[EventNames.AcceptClicked] = rowEvent("Trusted friend candidate Accept button clicked", EventTypes.ButtonClick, {
		eventContext = Contexts.FriendsLanding,
		namespace = "TrustedFriendCandidates",
		source = FriendsLandingTrustedCandidates,
		btn = ButtonNames.AcceptTrustedConnection
	})
}
