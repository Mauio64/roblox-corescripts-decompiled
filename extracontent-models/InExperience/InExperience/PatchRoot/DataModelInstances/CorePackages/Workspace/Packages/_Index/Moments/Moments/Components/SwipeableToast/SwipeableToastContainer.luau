local parent = script:FindFirstAncestor("Moments").Parent
local React = require(parent.React)

local SwipeableToastView = require(script.Parent.SwipeableToastView)
local useSwipeableToastViewModel = require(script.Parent.useSwipeableToastViewModel)

local function SwipeableToastContainer(p)
	local v = useSwipeableToastViewModel(p)
	return React.createElement(SwipeableToastView, v)
end

return SwipeableToastContainer
