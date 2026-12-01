local parent = script:FindFirstAncestor("Groups").Parent
local React = require(parent.React)
local GroupSidebarPageView = require(script.Parent.GroupSidebarPageView)
local useGroupSidebarPageViewModel = require(script.Parent.useGroupSidebarPageViewModel)

local function GroupSidebarPage()
	local v = useGroupSidebarPageViewModel()
	return React.createElement(GroupSidebarPageView, v)
end

return GroupSidebarPage
