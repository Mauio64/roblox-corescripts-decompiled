local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore/createSearchQueryStore")

local function useActiveTabQuery(p2, p3)
	local v5 = p2.useDebouncedQuery()
	local ref = React.useRef("")

	if p3 then
		ref.current = v5
	end

	return ref.current
end

return useActiveTabQuery
