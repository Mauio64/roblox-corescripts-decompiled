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
	local autoOpenRowId = data.autoOpenRowId
	local loadingRowId = data.loadingRowId
	local onNewestSummary = data.onNewestSummary
	React.useLayoutEffect(function(): nil
		if onRowCount ~= nil then
			onRowCount(key, count)
		end

		return nil
	end, { onRowCount, key, count })
	local key2 = nil

	for i = count, 1, -1 do
		if v[i].body ~= nil then
			key2 = v[i].key
			break
		end
	end

	React.useLayoutEffect(function(): nil
		if onNewestSummary ~= nil then
			onNewestSummary(key, key2)
		end

		return nil
	end, { onNewestSummary, key, key2 })

	local startIndex = data.startIndex or 0
	local rows = {}

	for k, v2 in v do
		local formatted = `{key}:{v2.key}`
		local isRunning = v2.isRunning == true or formatted == loadingRowId
		local isExpanded

		if openRows == nil then
			isExpanded = nil
		else
			isExpanded = openRows[formatted]
		end

		if isExpanded == nil then
			isExpanded = formatted == autoOpenRowId
		end

		table.insert(rows, {
			key = v2.key,
			index = startIndex + k,
			title = v2.title,
			body = v2.body,
			markdown = v2.markdown,
			answers = v2.answers,
			isRunning = isRunning,
			isFailed = v2.isFailed == true,
			isLast = data.isLastList and k == count,
			isExpanded = isExpanded,
			onToggle = function()
				if onToggleRow ~= nil then
					onToggleRow(formatted, not isExpanded)
				end
			end
		})
	end

	return { rows = rows }
end

return useTurnStepListViewModel
