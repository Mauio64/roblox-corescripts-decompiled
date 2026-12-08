local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SignalsReact")

local getGroupSduiPageConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")
local useGroupsWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/useGroupsWrapperContext")

local function useGroupOverviewRouteViewModel(p2)
	local v5 = useGroupsWrapperContext()
	local v6 = React.useMemo(function()
		return getGroupSduiPageConfig.getGroupSduiPageConfig("overview", v5.userId, p2)
	end, { v5.userId, p2 })
	local v7 = React.useMemo(function()
		return Signals.createComputed(function(p3)
			if v6 then
				return (SduiSharedUtilities.getSduiApiStore().getTitle(v6.configKey, p3))
			end

			return nil
		end)
	end, { v6 })
	local v8 = SignalsReact.useSignalState(v7)

	local v10 = if v6 then v6.groupId else nil
	return { groupId = v10, title = v8 }
end

return useGroupOverviewRouteViewModel
