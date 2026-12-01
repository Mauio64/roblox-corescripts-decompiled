local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

require(Foundation.Components.Types)

return React.createContext({
	backgroundStyle = nil,
	collapseProgress = nil,
	heldWidth = nil,
	isResizing = nil,
	isTargetCollapsed = nil,
	railWidth = nil
})
