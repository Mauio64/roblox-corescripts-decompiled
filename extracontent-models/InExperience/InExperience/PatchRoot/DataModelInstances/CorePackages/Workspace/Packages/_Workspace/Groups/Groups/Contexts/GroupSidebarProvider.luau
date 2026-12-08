local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent
local React = require(parent.React)
local GroupSidebarContext = require(script.Parent.GroupSidebarContext)
local createGroupSidebarState = require(Groups.Stores.createGroupSidebarState)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui

local function GroupSidebarProvider(props)
	local v

	if FFlagEnableGroupSidebarSdui then
		v = props.resetKey
	end

	local v2 = React.useMemo(function()
		return createGroupSidebarState(
			props.initialGroupId,
			props.initialExpanded,
			props.revealGroupId,
			props.enterFrom
		)
	end, { v, props.initialGroupId, props.initialExpanded, props.revealGroupId, props.enterFrom })
	React.useEffect(function()
		return v2.dispose
	end, { v2 })
	return React.createElement(GroupSidebarContext.Provider, { value = v2 }, props.children)
end

return GroupSidebarProvider
