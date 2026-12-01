local module = require("@luauforge/deferred/hju")
local module2 = require("@luauforge/deferred/hjv")
local module3 = require("@luauforge/deferred/hjN")

require("@luauforge/deferred/hjs")
local module4 = require("@luauforge/deferred/hjP")

local avatarRouteContext = module2.AvatarRoute.Context.AvatarRouteContext
local useLocalization = module3.Hooks.useLocalization

local function usePersonalizedRecommendationsSettingsRowViewModel(p2)
	local v5 = useLocalization({
		text = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
	})

	local v6 = module.useContext(avatarRouteContext)

	local v7 = module.useCallback(function()
		module4(p2, "FiltersRow", v6)
	end, { p2, v6 })

	return { text = v5.text, onActivated = v7 }
end

return usePersonalizedRecommendationsSettingsRowViewModel
