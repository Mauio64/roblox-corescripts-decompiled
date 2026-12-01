local parent = script:FindFirstAncestor("Groups").Parent

local React = require(parent.React)
require(parent.Foundation)
require(script.Parent.ChatOverflowMenuView)

local function useChatOverflowMenu(options)
	local state, setState = React.useState(false)

	local onCloseMenu = React.useCallback(function()
		setState(false)
	end, {})

	local onToggleMenu = React.useCallback(function()
		setState(function(p): boolean
			return not p
		end)
	end, {})

	local menuItems = React.useMemo(function()
		local result = {}

		for k, v in options or {} do
			table.insert(result, {
				id = tostring(k),
				text = v.title,
				onActivated = function()
					onCloseMenu()
					v.action()
				end
			})
		end

		return result
	end, { options, onCloseMenu })

	local v = #menuItems > 0

	React.useEffect(function()
		if not v then
			setState(false)
		end
	end, { v })

	return {
		menuItems = menuItems,
		isMenuOpen = state,
		onToggleMenu = onToggleMenu,
		onCloseMenu = onCloseMenu
	}
end

return useChatOverflowMenu
