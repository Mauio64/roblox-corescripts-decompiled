local parent = script:FindFirstAncestor("AuthCommon").Parent

local React = require(parent.React)

local ScrollablePartialPageModalView = require(script.Parent.ScrollablePartialPageModalView)
local useScrollablePartialPageModalViewModel = require(script.Parent.useScrollablePartialPageModalViewModel)

local function ScrollablePartialPageModalContainer(p)
	local v = useScrollablePartialPageModalViewModel(p)
	return React.createElement(ScrollablePartialPageModalView, v)
end

return ScrollablePartialPageModalContainer
