local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/React")

local ScrollablePartialPageModalView = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/ScrollablePartialPageModal/ScrollablePartialPageModalView")
local useScrollablePartialPageModalViewModel = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/ScrollablePartialPageModal/useScrollablePartialPageModalViewModel")

local function ScrollablePartialPageModalContainer(p2)
	local v5 = useScrollablePartialPageModalViewModel(p2)
	return React.createElement(ScrollablePartialPageModalView, v5)
end

return ScrollablePartialPageModalContainer
