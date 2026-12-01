local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/React")
local useToggleState = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/ReactUtils").useToggleState

require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/Foundation")

local function useDropdownMenuControls(p2)
	local v5 = useToggleState(false)
	local enabled = v5.enabled
	local enable = v5.enable
	local disable = v5.disable

	local v6 = React.useCallback(function()
		if enabled then
			disable()
		else
			enable()
		end
	end, { enabled, enable, disable })
	local toggle = v5.toggle or v6

	local ref = React.useRef(nil)

	local v7 = React.useMemo(function()
		local menuItems = {}

		for k, menuItem in p2.menuItems do
			if menuItem then
				table.insert(menuItems, menuItem)
			end
		end

		return menuItems
	end, p2.menuItems)

	return {
		isOpen = enabled,
		open = enable,
		close = disable,
		toggle = toggle,
		anchorRef = ref,
		items = v7,
		iconVisible = #v7 > 0
	}
end

return useDropdownMenuControls
