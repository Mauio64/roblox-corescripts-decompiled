local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")

local function GroupPageContentLoading()
	return React.createElement(
		Foundation.View,
		{
			Size = UDim2.new(1, 0, 0, 240),
			tag = "col align-x-center align-y-center",
			testId = "GroupPageFrame.ContentLoading"
		},
		{
			Spinner = React.createElement(Foundation.Loading)
		}
	)
end

return React.memo(GroupPageContentLoading)
