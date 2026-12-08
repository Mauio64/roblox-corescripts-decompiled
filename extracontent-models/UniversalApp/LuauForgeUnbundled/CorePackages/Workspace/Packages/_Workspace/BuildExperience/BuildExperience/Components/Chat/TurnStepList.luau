local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local StepActivityRow = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/StepActivityRow")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useTurnStepListViewModel")

local view = Foundation.View

local function TurnStepList(p2)
	if #p2.rows == 0 then
		return nil
	end

	local children = {}

	for k, row in p2.rows do
		children[row.key] = React.createElement(StepActivityRow, {
			LayoutOrder = k,
			index = row.index,
			title = row.title,
			body = row.body,
			markdown = row.markdown,
			answers = row.answers,
			isRunning = row.isRunning,
			isFailed = row.isFailed,
			isLast = row.isLast,
			isExpanded = row.isExpanded,
			onToggle = row.onToggle
		})
	end

	return React.createElement(
		view,
		{
			LayoutOrder = p2.LayoutOrder,
			tag = "col gap-xsmall size-full-0 auto-y padding-left-large",
			testId = "TurnStepList"
		},
		children
	)
end

return TurnStepList
