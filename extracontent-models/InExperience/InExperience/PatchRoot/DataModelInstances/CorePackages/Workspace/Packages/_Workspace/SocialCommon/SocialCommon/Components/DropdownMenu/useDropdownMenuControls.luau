local parent = script:FindFirstAncestor("SocialCommon").Parent

local React = require(parent.React)
local ReactUtils = require(parent.ReactUtils)
local useToggleState = ReactUtils.useToggleState

require(parent.Foundation)

local function useDropdownMenuControls(p)
	local v = useToggleState(false)
	local enabled = v.enabled
	local enable = v.enable
	local disable = v.disable

	local v2 = React.useCallback(function()
		if enabled then
			disable()
		else
			enable()
		end
	end, { enabled, enable, disable })
	local toggle = v.toggle or v2

	local ref = React.useRef(nil)

	local items = React.useMemo(function()
		local menuItems = {}

		for _, menuItem in p.menuItems do
			if menuItem then
				table.insert(menuItems, menuItem)
			end
		end

		return menuItems
	end, p.menuItems)

	return {
		isOpen = enabled,
		open = enable,
		close = disable,
		toggle = toggle,
		anchorRef = ref,
		items = items,
		iconVisible = #items > 0
	}
end

return useDropdownMenuControls
