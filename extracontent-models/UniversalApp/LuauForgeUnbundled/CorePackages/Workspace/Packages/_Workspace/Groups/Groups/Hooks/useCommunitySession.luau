local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")

local createCommunitySessionTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/createCommunitySessionTracker")
local createInputActivityTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/createInputActivityTracker")
local getAppAttentionStore = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/getAppAttentionStore")
local getCommunityEnterFrom = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/getCommunityEnterFrom")
local isValidGroupId = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig").isValidGroupId
local GroupsRoutes = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/GroupsRoutes")
local useGroupsWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/useGroupsWrapperContext")
local useGroupsAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useGroupsAnalytics")

local function createGetIsActive(callback, callback2)
	return function(p2)
		local v5 = callback(p2)
		local v6 = not callback2 or callback2(p2)
		return not v5 and v6
	end
end

local function useCommunitySession(p2)
	local fireAnalyticsEvent = useGroupsAnalytics().fireAnalyticsEvent
	local getIsFocused = useGroupsWrapperContext().getIsFocused
	local groupId = p2.groupId
	local source = p2.source

	React.useEffect(function()
		if not isValidGroupId(groupId) then
			return nil
		end

		local v5 = createInputActivityTracker({
			clock = function()
				return DateTime.now().UnixTimestampMillis
			end
		})

		local v7 = {
			fireEvent = fireAnalyticsEvent,
			getIsActive = 0,
			inputActivity = 0
		}

		local getIsAway = getAppAttentionStore().getIsAway
		local v8 = getIsFocused

		function v7.getIsActive(p3)
			local isAway = getIsAway(p3)
			local v9 = not v8 or v8(p3)
			return not isAway and v9
		end
		v7.inputActivity = v5
		local v9 = createCommunitySessionTracker(v7).start({
			groupId = tonumber(groupId),
			pageRoute = GroupsRoutes.GroupOverviewPane,
			locationTab = GroupsRoutes.GroupOverviewPane,
			enterFrom = getCommunityEnterFrom(source)
		})

		return function()
			v9()
			v5.dispose()
		end
	end, { fireAnalyticsEvent, getIsFocused, groupId, source })
end

return useCommunitySession
