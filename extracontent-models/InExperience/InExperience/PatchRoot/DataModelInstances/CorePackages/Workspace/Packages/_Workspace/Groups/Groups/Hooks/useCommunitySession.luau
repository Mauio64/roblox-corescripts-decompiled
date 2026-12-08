local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent
local React = require(parent.React)
require(parent.Signals)

local createCommunitySessionTracker = require(Groups.Analytics.createCommunitySessionTracker)
local createInputActivityTracker = require(Groups.Analytics.createInputActivityTracker)
local getAppAttentionStore = require(Groups.Analytics.getAppAttentionStore)
local getCommunityEnterFrom = require(Groups.Analytics.getCommunityEnterFrom)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local isValidGroupId = getGroupSduiPageConfig.isValidGroupId
local GroupsRoutes = require(Groups.Navigation.GroupsRoutes)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useGroupsAnalytics = require(script.Parent.useGroupsAnalytics)

local function createGetIsActive(getIsAway, getIsFocused) -- 1 equivalent call inferred from this helper
	return function(p)
		local v = getIsAway(p)
		local v2 = not getIsFocused or getIsFocused(p)
		return not v and v2
	end
end

local function useCommunitySession(p)
	local fireAnalyticsEvent = useGroupsAnalytics().fireAnalyticsEvent
	local getIsFocused = useGroupsWrapperContext().getIsFocused
	local groupId = p.groupId
	local source = p.source

	React.useEffect(function()
		if not isValidGroupId(groupId) then
			return nil
		end

		local inputActivityTracker = createInputActivityTracker({
			clock = function()
				return DateTime.now().UnixTimestampMillis
			end
		})

		local v = createCommunitySessionTracker({
			fireEvent = fireAnalyticsEvent,
			getIsActive = createGetIsActive(getAppAttentionStore().getIsAway, getIsFocused), -- inferred equivalent call
			inputActivity = inputActivityTracker
		}).start({
			groupId = tonumber(groupId),
			pageRoute = GroupsRoutes.GroupOverviewPane,
			locationTab = GroupsRoutes.GroupOverviewPane,
			enterFrom = getCommunityEnterFrom(source)
		})

		return function()
			v()
			inputActivityTracker.dispose()
		end
	end, { fireAnalyticsEvent, getIsFocused, groupId, source })
end

return useCommunitySession
