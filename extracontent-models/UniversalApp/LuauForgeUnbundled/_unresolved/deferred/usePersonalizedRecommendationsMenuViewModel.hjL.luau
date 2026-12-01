local HttpService = game:GetService("HttpService")

local module = require("@luauforge/deferred/hju")
local module2 = require("@luauforge/deferred/hjK")
local module3 = require("@luauforge/deferred/hjM")
local module4 = require("@luauforge/deferred/hjv")
local module5 = require("@luauforge/deferred/hjH")
local module6 = require("@luauforge/deferred/hjN")

require("@luauforge/deferred/hjs")
local module7 = require("@luauforge/deferred/hjO")
local module8 = require("@luauforge/deferred/hjP")
local module9 = require("@luauforge/deferred/hjR")

local avatarRouteContext = module4.AvatarRoute.Context.AvatarRouteContext
local PERSONALIZED_RECOMMENDATIONS = module3.Enums.UnifiedLoggingElementNameEnums.PERSONALIZED_RECOMMENDATIONS
local useLocalization = module6.Hooks.useLocalization

local function usePersonalizedRecommendationsMenuViewModel(p2)
	local v5 = module.useState(function()
		return `personalized-recommendations-menu-{HttpService:GenerateGUID(false)}`
	end)

	local v6 = useLocalization({
		settingsLabel = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
	})

	local v7 = module.useCallback(function()
		module2.getOverflowMenuSignalStore().closeMenu(v5)
	end, { v5 })

	local v8 = module.useContext(avatarRouteContext)
	local v9 = if v8 and v8.isVisible then v8.current.key else nil

	module.useEffect(function()
		return v7
	end, { v7, v9 })

	local v10 = module9(v7)

	local v11 = module.useMemo(function()
		return {
			{
				id = "personalizedRecommendationsSettings",
				icon = module5.Enums.IconName.Gear,
				text = v6.settingsLabel,
				onActivated = function()
					module8(p2, "Menu", v8)
				end
			}
		}
	end, { p2, v6.settingsLabel, v8 })

	local v12 = module.useCallback(function(p3)
		if not p3 then
			module7(v8, PERSONALIZED_RECOMMENDATIONS.MENU_BUTTON)
		end
	end, { v8 })

	return {
		menuKey = v5,
		menuItems = v11,
		setFocusRef = v10.setMenuRoot,
		anchorRef = v10.anchorRef,
		onMenuOpenChanged = v12
	}
end

return usePersonalizedRecommendationsMenuViewModel
