local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

local React = require(parent.React)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SocialLuaAnalytics = require(parent.SocialLuaAnalytics)
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts

local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileScrollContext = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local SeededPymkCarousel = require(script.Parent.SeededPymkCarousel)

local analyticsSurface = { context = Contexts.PlayerProfile, source = "ProfilePYMKCarousel" }

local function SeededPymkCarouselContainer(p)
	local v = useProfileWrapperContext()
	local v2 = useProfileAnalyticsContext()
	local v3 = useProfileScrollContext()
	local profileSessionId = v.profileSessionId

	if profileSessionId == nil then
		return nil
	end

	return React.createElement(SeededPymkCarousel, {
		profileSessionId = profileSessionId,
		seedUserId = v.profileId,
		appPage = AppPage.ProfilePlatform,
		analyticsSurface = analyticsSurface,
		onRecommendationsShown = v3.requestFullView,
		scrollViewPositionChangedSignal = v2.scrollViewPositionChangedSignal,
		layoutOrder = p.layoutOrder
	})
end

return React.memo(SeededPymkCarouselContainer)
