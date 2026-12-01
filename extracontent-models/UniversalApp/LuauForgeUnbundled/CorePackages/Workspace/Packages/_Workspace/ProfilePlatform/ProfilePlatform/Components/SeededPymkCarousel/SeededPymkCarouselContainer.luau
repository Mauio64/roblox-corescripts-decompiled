local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppEnums").AppPage
local contexts = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SocialLuaAnalytics").Analytics.Enums.Contexts

local useProfileAnalyticsContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileAnalyticsContext")
local useProfileScrollContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/ProfileScrollContext/useProfileScrollContext")
local useProfileWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileWrapperContext")
local SeededPymkCarousel = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/SeededPymkCarousel/SeededPymkCarousel")

local v5 = { context = contexts.PlayerProfile, source = "ProfilePYMKCarousel" }

local function SeededPymkCarouselContainer(p2)
	local v6 = useProfileWrapperContext()
	local v7 = useProfileAnalyticsContext()
	local v8 = useProfileScrollContext()
	local profileSessionId = v6.profileSessionId

	if profileSessionId == nil then
		return nil
	end

	return React.createElement(SeededPymkCarousel, {
		profileSessionId = profileSessionId,
		seedUserId = v6.profileId,
		appPage = appPage.ProfilePlatform,
		analyticsSurface = v5,
		onRecommendationsShown = v8.requestFullView,
		scrollViewPositionChangedSignal = v7.scrollViewPositionChangedSignal,
		layoutOrder = p2.layoutOrder
	})
end

return React.memo(SeededPymkCarouselContainer)
