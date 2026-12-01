local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local SwipeableToastView = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/SwipeableToast/SwipeableToastView")
local useSwipeableToastViewModel = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/SwipeableToast/useSwipeableToastViewModel")

local function SwipeableToastContainer(p2)
	local v5 = useSwipeableToastViewModel(p2)
	return React.createElement(SwipeableToastView, v5)
end

return SwipeableToastContainer
