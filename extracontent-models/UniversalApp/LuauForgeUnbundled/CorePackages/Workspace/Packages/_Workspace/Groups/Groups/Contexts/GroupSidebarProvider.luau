local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local GroupSidebarContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/GroupSidebarContext")
local createGroupSidebarState = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Stores/createGroupSidebarState")
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupSidebarSdui

local function GroupSidebarProvider(props)
	local v5 = if fFlagEnableGroupSidebarSdui then props.resetKey else nil
	local v6 = React.useMemo(function()
		return createGroupSidebarState(props.initialGroupId, props.initialExpanded, props.revealGroupId, props.enterFrom)
	end, {
		v5,
		props.initialGroupId,
		props.initialExpanded,
		props.revealGroupId,
		props.enterFrom
	})
	React.useEffect(function()
		return v6.dispose
	end, { v6 })
	return React.createElement(GroupSidebarContext.Provider, { value = v6 }, props.children)
end

return GroupSidebarProvider
