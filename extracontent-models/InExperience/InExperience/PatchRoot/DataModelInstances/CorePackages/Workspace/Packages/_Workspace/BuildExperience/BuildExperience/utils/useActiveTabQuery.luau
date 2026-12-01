local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

local function useActiveTabQuery(p, flag: boolean)
	local current = p.useDebouncedQuery()
	local ref = React.useRef("")

	if flag then
		ref.current = current
	end

	return ref.current
end

return useActiveTabQuery
