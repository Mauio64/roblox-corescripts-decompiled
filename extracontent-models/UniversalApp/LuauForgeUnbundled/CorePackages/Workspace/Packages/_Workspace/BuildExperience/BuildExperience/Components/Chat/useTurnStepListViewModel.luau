local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local useStepRows = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useStepRows").useStepRows

local function useTurnStepListViewModel(data)
	local v5 = useStepRows(data.segment)
	local count = #v5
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
		if v5[i].body ~= nil then
			key2 = v5[i].key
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
	local v6 = {}

	for k, v7 in v5 do
		local formatted = `{key}:{v7.key}`
		local v8 = v7.isRunning == true or formatted == loadingRowId
		local v9 = if openRows ~= nil then openRows[formatted] else nil

		if v9 == nil then
			v9 = formatted == autoOpenRowId
		end

		table.insert(v6, {
			key = v7.key,
			index = startIndex + k,
			title = v7.title,
			body = v7.body,
			markdown = v7.markdown,
			answers = v7.answers,
			isRunning = v8,
			isFailed = v7.isFailed == true,
			isLast = data.isLastList and k == count,
			isExpanded = v9,
			onToggle = function()
				if onToggleRow ~= nil then
					onToggleRow(formatted, not v9)
				end
			end
		})
	end

	return { rows = v6 }
end

return useTurnStepListViewModel
