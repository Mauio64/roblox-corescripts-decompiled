local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")

local GroupPageFrameContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/GroupPageFrameContext")
local GroupPageFrameView = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupPageFrame/GroupPageFrameView")
local useGroupPageFrameViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupPageFrame/useGroupPageFrameViewModel")

local function GroupPageFrame(p2)
	local v5 = useGroupPageFrameViewModel(p2)
	return React.createElement(GroupPageFrameContext.Provider, { value = v5.frameContext }, {
		Frame = React.createElement(GroupPageFrameView, v5.view)
	})
end

return React.memo(GroupPageFrame)
