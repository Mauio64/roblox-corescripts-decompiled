local parent = script:FindFirstAncestor("PYMKCarousel").Parent

local v = game:DefineFastFlag("PYMKCarouselSettingsMenuEnabled", false)

if v then
	local SharedFlags = require(parent.SharedFlags)
	return SharedFlags.FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint
end

return v
