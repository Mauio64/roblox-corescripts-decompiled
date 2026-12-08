local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)
require(parent.ViewRecycler)

local RecycledFeedRowView = require(script.Parent.RecycledFeedRowView)
require(script.Parent.RecycledFeedTypes)
local useRecycledFeedRowViewModel = require(script.Parent.useRecycledFeedRowViewModel)

local function RecycledFeedRow(p)
	local v = useRecycledFeedRowViewModel(p)
	return React.createElement(RecycledFeedRowView, v)
end

return RecycledFeedRow
