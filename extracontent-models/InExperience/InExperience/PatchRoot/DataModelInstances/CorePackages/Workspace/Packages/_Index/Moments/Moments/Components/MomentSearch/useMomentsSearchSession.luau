local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local MomentSearchProvider = require(Moments.Components.MomentSearch.MomentSearchProvider)

local function useMomentsSearchSession()
	local provider = React.useContext(MomentSearchProvider)
	local state, setState = React.useState(false)
	local onSearch = React.useCallback(function()
		setState(true)
	end, {})
	local onClose = React.useCallback(function()
		setState(false)
	end, {})

	if provider == nil then
		onSearch = nil
	end

	return { isOpen = state, onSearch = onSearch, onClose = onClose, provider = provider }
end

return useMomentsSearchSession
