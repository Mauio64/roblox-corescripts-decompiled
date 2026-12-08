local HttpService = game:GetService("HttpService")
local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent
local React = require(parent.React)
local GroupSidebarContext = require(Groups.Contexts.GroupSidebarContext)
local EventNames = require(Groups.Analytics.EventNames)
local useGroupsAnalytics = require(Groups.Hooks.useGroupsAnalytics)
require(Groups.Stores.createGroupSidebarState)

local function createSidebarAnalytics(data, fireAnalyticsEvent)
	local function entrypoint(p: string, entrypointImpressionId: string) -- 2 equivalent calls inferred from this helper
		return {
			groupId = tonumber(p),
			entrypointImpressionId = entrypointImpressionId,
			sessionId = data.sessionId()
		}
	end

	local function click(p, p2: string, clickTargetId: string) -- 2 equivalent calls inferred from this helper
		fireAnalyticsEvent(p, {
			groupId = tonumber(p2),
			clickTargetId = clickTargetId,
			sessionId = data.sessionId()
		})
	end
	return {
		pageShown = function()
			if data.exposePage() then
				fireAnalyticsEvent(EventNames.CommunitySidebarPageExposure, {
					sessionId = data.sessionId()
				})
			end
		end,
		sessionStarted = function()
			local v = data.startSession()

			if v then
				fireAnalyticsEvent(EventNames.CommunitySidebarSessionStart, v)
			end
		end,
		sessionEnded = function()
			local v = data.endSession()

			if v then
				fireAnalyticsEvent(EventNames.CommunitySidebarSessionEnd, v)
			end
		end,
		exploreClicked = function()
			fireAnalyticsEvent(EventNames.CommunitySidebarExploreClicked, {
				sessionId = data.sessionId()
			})
		end,
		searchClicked = function()
			fireAnalyticsEvent(EventNames.CommunitySidebarSearchClicked, {
				sessionId = data.sessionId()
			})
		end,
		createClicked = function()
			fireAnalyticsEvent(EventNames.CommunitySidebarCreateClicked, {
				sessionId = data.sessionId()
			})
		end,
		communityShown = function(p: string, entrypointImpressionId: string)
			fireAnalyticsEvent(EventNames.CommunitySidebarEntrypointExposure, entrypoint(p, entrypointImpressionId)) -- inferred equivalent call
		end,
		communityClicked = function(p: string)
			local entrypointImpressionId = data.rowImpressionId(p) or HttpService:GenerateGUID(false)
			fireAnalyticsEvent(EventNames.CommunitySidebarEntrypointClick, entrypoint(p, entrypointImpressionId)) -- inferred equivalent call
		end,
		sectionClicked = function(p: string, clickTargetId: string)
			click(EventNames.CommunitySidebarSectionClicked, p, clickTargetId) -- inferred equivalent call
		end,
		categoryClicked = function(p: string, clickTargetId: string)
			click(EventNames.CommunitySidebarCategoryClicked, p, clickTargetId) -- inferred equivalent call
		end,
		sectionToggled = function(p: string, section: string, flag: boolean)
			fireAnalyticsEvent(EventNames.CommunitySidebarSectionToggled, {
				groupId = tonumber(p),
				section = section,
				expanded = flag and 1 or 0,
				sessionId = data.sessionId()
			})
		end
	}
end

local function useGroupSidebarAnalytics()
	local v = React.useContext(GroupSidebarContext)
	assert(v, "Community sidebar analytics requires its page provider")
	local fireAnalyticsEvent = useGroupsAnalytics().fireAnalyticsEvent

	return React.useMemo(function()
		return createSidebarAnalytics(v, fireAnalyticsEvent)
	end, { v, fireAnalyticsEvent })
end

return useGroupSidebarAnalytics
