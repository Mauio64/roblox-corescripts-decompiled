local HttpService = game:GetService("HttpService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local GroupSidebarContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/GroupSidebarContext")
local EventNames = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/EventNames")
local useGroupsAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useGroupsAnalytics")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Stores/createGroupSidebarState")

local function createSidebarAnalytics(data, fireAnalyticsEvent)
	local function entrypoint(p2, p3)
		return {
			groupId = tonumber(p2),
			entrypointImpressionId = p3,
			sessionId = data.sessionId()
		}
	end

	local function click(p2, p3, p4)
		fireAnalyticsEvent(p2, {
			groupId = tonumber(p3),
			clickTargetId = p4,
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
			local v5 = data.startSession()

			if v5 then
				fireAnalyticsEvent(EventNames.CommunitySidebarSessionStart, v5)
			end
		end,
		sessionEnded = function()
			local v5 = data.endSession()

			if v5 then
				fireAnalyticsEvent(EventNames.CommunitySidebarSessionEnd, v5)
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
		communityShown = function(p2, p3)
			fireAnalyticsEvent(EventNames.CommunitySidebarEntrypointExposure, {
				groupId = tonumber(p2),
				entrypointImpressionId = p3,
				sessionId = data.sessionId()
			})
		end,
		communityClicked = function(p2)
			local v5 = data.rowImpressionId(p2) or HttpService:GenerateGUID(false)
			fireAnalyticsEvent(EventNames.CommunitySidebarEntrypointClick, {
				groupId = tonumber(p2),
				entrypointImpressionId = v5,
				sessionId = data.sessionId()
			})
		end,
		sectionClicked = function(p2, p3)
			fireAnalyticsEvent(EventNames.CommunitySidebarSectionClicked, {
				groupId = tonumber(p2),
				clickTargetId = p3,
				sessionId = data.sessionId()
			})
		end,
		categoryClicked = function(p2, p3)
			fireAnalyticsEvent(EventNames.CommunitySidebarCategoryClicked, {
				groupId = tonumber(p2),
				clickTargetId = p3,
				sessionId = data.sessionId()
			})
		end,
		sectionToggled = function(p2, p3, p4)
			fireAnalyticsEvent(EventNames.CommunitySidebarSectionToggled, {
				groupId = tonumber(p2),
				section = p3,
				expanded = p4 and 1 or 0,
				sessionId = data.sessionId()
			})
		end
	}
end

local function useGroupSidebarAnalytics()
	local v5 = React.useContext(GroupSidebarContext)
	assert(v5, "Community sidebar analytics requires its page provider")
	local fireAnalyticsEvent = useGroupsAnalytics().fireAnalyticsEvent

	return React.useMemo(function()
		return createSidebarAnalytics(v5, fireAnalyticsEvent)
	end, { v5, fireAnalyticsEvent })
end

return useGroupSidebarAnalytics
