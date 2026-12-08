local module = require("@luauforge/deferred/eAM")
local module2 = require("@luauforge/deferred/eAN")
local useNavigation = require("@luauforge/deferred/eAO").useNavigation
local appPage = require("@luauforge/deferred/eAP").AppPage
local useDesignTokens = require("@luauforge/deferred/eAQ").useDesignTokens
local fullscreenPageWithSafeArea = require("@luauforge/deferred/eAR").FullscreenPageWithSafeArea

local module3 = require("@luauforge/deferred/eAS")
local module4 = require("@luauforge/deferred/eFv")

function LUAUWEAVE_MODULE_GLOBALS_eAL_AddFriendsScreen(p2)
	local navigateToLuaAppPages = p2.navigateToLuaAppPages
	local v5 = useNavigation()

	local v6 = useDesignTokens()

	local v7 = v5.state.routeName == appPage.CoHubAddConnections

	return module.createElement(module4, {
		renderChild = function(options)
			if v7 then
				return module.createElement(
					module3,
					module2.join(options or {}, {
						navigateToLuaAppPages = navigateToLuaAppPages
					})
				)
			end

			return module.createElement(
				fullscreenPageWithSafeArea,
				{
					includeStatusBar = true,
					BackgroundColor3 = v6.LuaApps.App.Page.BackgroundColor,
					BackgroundTransparency = v6.LuaApps.App.Page.BackgroundTransparency
				},
				{
					AddFriendsScreen = module.createElement(
						module3,
						module2.join(options or {}, {
							navigateToLuaAppPages = navigateToLuaAppPages
						})
					)
				}
			)
		end
	})
end

return LUAUWEAVE_MODULE_GLOBALS_eAL_AddFriendsScreen
