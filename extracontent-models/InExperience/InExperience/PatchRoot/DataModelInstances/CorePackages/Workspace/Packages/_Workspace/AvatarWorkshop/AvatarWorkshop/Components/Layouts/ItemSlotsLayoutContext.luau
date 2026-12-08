local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

return React.createContext({
	contentInsetTop = 0,
	isRowHidden = false,
	onContentScrolled = function() end,
	showRow = function() end
})
