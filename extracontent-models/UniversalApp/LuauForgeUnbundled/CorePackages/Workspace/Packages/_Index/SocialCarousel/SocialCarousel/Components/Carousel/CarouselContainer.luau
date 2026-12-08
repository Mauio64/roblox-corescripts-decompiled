local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RobloxAppEnums")

local Carousel = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Components/Carousel/Carousel")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Navigation")

local useSocialCarouselAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Analytics/useSocialCarouselAnalytics")
local useTilesSeenCollection = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Analytics/useTilesSeenCollection")
local appPage = RobloxAppEnums.AppPage
local useNavigation = Navigation.useNavigation
local fFlagShowRequestsInCarouselForAllUsers = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagShowRequestsInCarouselForAllUsers

local function CarouselContainer(p2)
	local v5 = useSocialCarouselAnalytics()
	local v6 = useTilesSeenCollection()
	local v7 = useNavigation()
	local ref = React.useRef({ startIndex = 1, endIndex = 1 })

	local v8 = React.useCallback(function()
		v5.friendsHeaderPressed()
		v7.navigate(appPage.CoHubMyConnections)
	end, { v7 })

	local v9 = React.useCallback(function(p3, p4, p5)
		local current = ref.current

		if current.startIndex <= p4 and p4 <= current.endIndex then
			v6.addTileToCollection(p3, p4, p5)
		end
	end, { v6 })

	local createElement = React.createElement

	if fFlagShowRequestsInCarouselForAllUsers then
		v9 = nil
	end

	local v11 = {
		onActivateHeader = v8,
		onTileContentChanged = v9,
		appCompositionEnabled = p2.appCompositionEnabled,
		carouselFrameRef = 0
	}
	local v12 = if fFlagShowRequestsInCarouselForAllUsers then p2.carouselFrameRef else nil
	v11.carouselFrameRef = v12
	return createElement(Carousel, v11)
end

return CarouselContainer
