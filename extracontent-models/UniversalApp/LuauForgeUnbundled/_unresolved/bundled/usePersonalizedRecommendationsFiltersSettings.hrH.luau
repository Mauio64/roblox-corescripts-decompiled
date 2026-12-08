local module = require("@luauforge/bundled/hrI")
local module2 = require("@luauforge/bundled/hrJ")

require("@luauforge/bundled/hrG")
local module3 = require("@luauforge/bundled/hrK")
local module4 = require("@luauforge/bundled/hrL")

local useAvatarRoute = module2.AvatarRoute.Hooks.useAvatarRoute

local function usePersonalizedRecommendationsFiltersSettings()
	local v6 = module4(module3(useAvatarRoute().opaque.name))

	local v7, v8 = module.useBinding(0)

	return { surface = v6, heightBinding = v7, updateHeight = v8 }
end

return usePersonalizedRecommendationsFiltersSettings
