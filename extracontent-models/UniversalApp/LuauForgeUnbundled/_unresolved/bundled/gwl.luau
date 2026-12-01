local module = require("@luauforge/bundled/gwm")
local module2 = require("@luauforge/bundled/gwn")
local module3 = require("@luauforge/bundled/gwo")
local useNavigation = require("@luauforge/bundled/gwp").useNavigation
local darkTheme = module3.App.Style.Themes.DarkTheme
local useStyle = module3.Core.Style.useStyle
local memoize = require("@luauforge/bundled/gwq").memoize

local useIOSStatusBarStyler = require("@luauforge/bundled/gwr").Hooks.useIOSStatusBarStyler

require("@luauforge/bundled/gws")

local module4 = require("@luauforge/bundled/gwA")
local module5 = require("@luauforge/bundled/gxi")

local v5 = memoize(function(p2)
	return module2.createAppContainer(p2)
end)

return function(p2)
	local v6 = useNavigation()
	local v7 = useStyle()
	local v8 = v5(module5)

	local ref = module.useRef(nil)

	local v9 = module.useCallback(function(current)
		ref.current = current
		return function()
			ref.current = nil
		end
	end, {})

	local v10 = module.useCallback(function()
		local current = ref.current

		if current then
			current(module2.StackActions.popToTop())
		end
	end, {})

	useIOSStatusBarStyler(v7.Theme == darkTheme)

	return module.createElement(
		module4,
		{
			parentNavigation = v6,
			monoDeps = p2.monoDeps,
			resetChildNavigationToFirstScreen = v10
		},
		{
			NavigationAppContainer = module.createElement(v8, {
				externalDispatchConnector = v9
			})
		}
	)
end
