local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)

require(script.Parent.RecycledFeedTypes)
local RecycledFeedView = require(script.Parent.RecycledFeedView)
local useRecycledFeedViewModel = require(script.Parent.useRecycledFeedViewModel)

local function RecycledFeed(p)
	local v = useRecycledFeedViewModel(p)
	return React.createElement(RecycledFeedView, v)
end

return RecycledFeed
