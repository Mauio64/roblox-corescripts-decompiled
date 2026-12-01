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
	React.useLayoutEffect(function(): nil
		if onRowCount ~= nil then
			onRowCount(key, count)
		end

		return nil
	end, { onRowCount, key, count })

	local startIndex = data.startIndex or 0
	local v6 = {}

	for k, v7 in v5 do
		local isRunning = v7.isRunning == true
		local formatted = `{key}:{v7.key}`
		local v8 = {
			key = v7.key,
			index = startIndex + k,
			title = v7.title,
			body = 0,
			isRunning = 0,
			isLast = 0,
			isExpanded = 0,
			onToggle = 0
		}

		local v9 = if not isRunning then v7.body else nil
		v8.body = v9
		v8.isRunning = isRunning
		v8.isLast = data.isLastList and k == count
		v8.isExpanded = openRows ~= nil and openRows[formatted] == true
		function v8.onToggle()
			if onToggleRow ~= nil then
				onToggleRow(formatted)
			end
		end

		table.insert(v6, v8)
	end

	return { rows = v6 }
end

return useTurnStepListViewModel
