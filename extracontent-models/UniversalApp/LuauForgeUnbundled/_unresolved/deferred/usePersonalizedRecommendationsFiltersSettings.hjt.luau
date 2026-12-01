local module = require("@luauforge/deferred/hju")
local module2 = require("@luauforge/deferred/hjv")

require("@luauforge/deferred/hjs")
local module3 = require("@luauforge/deferred/hjw")
local module4 = require("@luauforge/deferred/hjx")

local useAvatarRoute = module2.AvatarRoute.Hooks.useAvatarRoute

local function usePersonalizedRecommendationsFiltersSettings()
	local v6 = module4(module3(useAvatarRoute().opaque.name))

	local v7, v8 = module.useBinding(0)

	return { surface = v6, heightBinding = v7, updateHeight = v8 }
end

return usePersonalizedRecommendationsFiltersSettings
