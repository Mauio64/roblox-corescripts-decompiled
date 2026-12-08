local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local MomentSearchProvider = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchProvider")

local function useMomentsSearchSession()
	local v5 = React.useContext(MomentSearchProvider)
	local state, setState = React.useState(false)
	local v6 = React.useCallback(function()
		setState(true)
	end, {})
	local v7 = React.useCallback(function()
		setState(false)
	end, {})

	if v5 == nil then
		v6 = nil
	end

	return { isOpen = state, onSearch = v6, onClose = v7, provider = v5 }
end

return useMomentsSearchSession
