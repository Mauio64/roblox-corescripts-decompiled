local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local StepActivityRow = require(script.Parent.StepActivityRow)
require(script.Parent.useTurnStepListViewModel)

local View = Foundation.View

local function TurnStepList(p)
	if #p.rows == 0 then
		return nil
	end

	local children = {}

	for k, row in p.rows do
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
		View,
		{
			LayoutOrder = p.LayoutOrder,
			tag = "col gap-xsmall size-full-0 auto-y padding-left-large",
			testId = "TurnStepList"
		},
		children
	)
end

return TurnStepList
