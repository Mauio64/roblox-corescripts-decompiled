local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local GroupSidebarPageView = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/GroupSidebarPageView")
local useGroupSidebarPageViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/useGroupSidebarPageViewModel")

local function GroupSidebarPage()
	local v5 = useGroupSidebarPageViewModel()
	return React.createElement(GroupSidebarPageView, v5)
end

return GroupSidebarPage
