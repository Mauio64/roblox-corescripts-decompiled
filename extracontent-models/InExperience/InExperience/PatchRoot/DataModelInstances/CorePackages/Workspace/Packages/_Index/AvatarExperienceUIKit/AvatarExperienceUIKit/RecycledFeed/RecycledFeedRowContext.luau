local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)

require(script.Parent.RecycledFeedTypes)

return React.createContext({
	rowViews = {},
	itemsByKey = {},
	clearRemovedRows = false,
	onRowCommitted = function() end
})
