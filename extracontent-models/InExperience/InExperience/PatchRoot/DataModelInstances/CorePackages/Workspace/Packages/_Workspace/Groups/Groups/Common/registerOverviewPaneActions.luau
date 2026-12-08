local parent = script:FindFirstAncestor("Groups").Parent

local function registerOverviewPaneActions()
	local GroupPeekSdui = require(parent.GroupPeekSdui)
	GroupPeekSdui.registerGroupAnnouncementActions()
end

return registerOverviewPaneActions
