local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

require(BuildExperience.Chat.chatTypes)
local useStepRows = require(script.Parent.useStepRows)
local useStepRows2 = useStepRows.useStepRows

local function useTurnStepListViewModel(data)
	local v = useStepRows2(data.segment)
	local count = #v
	local onRowCount = data.onRowCount
	local key = data.segment.key
	local openRows = data.openRows
	local onToggleRow = data.onToggleRow
	React.useLayoutEffect(function(): nil
		if onRowCount ~= nil then
			onRowCount(key, count)
		end

		return nil
	end, { onRowCount, key, count })

	local startIndex = data.startIndex or 0
	local rows = {}

	for k, v2 in v do
		local isRunning = v2.isRunning == true
		local formatted = `{key}:{v2.key}`
		local v3 = {
			key = v2.key,
			index = startIndex + k,
			title = v2.title,
			body = 0,
			isRunning = 0,
			isLast = 0,
			isExpanded = 0,
			onToggle = 0
		}
		local body

		if not isRunning then
			body = v2.body
		end

		v3.body = body
		v3.isRunning = isRunning
		v3.isLast = data.isLastList and k == count
		v3.isExpanded = openRows ~= nil and openRows[formatted] == true
		function v3.onToggle()
			if onToggleRow ~= nil then
				onToggleRow(formatted)
			end
		end

		table.insert(rows, v3)
	end

	return { rows = rows }
end

return useTurnStepListViewModel
