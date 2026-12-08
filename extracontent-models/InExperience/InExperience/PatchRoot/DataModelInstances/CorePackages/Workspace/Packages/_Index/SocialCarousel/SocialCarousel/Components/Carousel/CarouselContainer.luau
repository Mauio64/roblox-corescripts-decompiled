local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local parent = SocialCarousel.Parent
local React = require(parent.React)
local RobloxAppEnums = require(parent.RobloxAppEnums)

local Carousel = require(script.Parent.Carousel)
local Navigation = require(parent.Navigation)

local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local useTilesSeenCollection = require(SocialCarousel.Analytics.useTilesSeenCollection)
local AppPage = RobloxAppEnums.AppPage
local useNavigation = Navigation.useNavigation
local SharedFlags = require(parent.SharedFlags)
local FFlagShowRequestsInCarouselForAllUsers = SharedFlags.FFlagShowRequestsInCarouselForAllUsers

local function CarouselContainer(p)
	local v = useSocialCarouselAnalytics()
	local v2 = useTilesSeenCollection()
	local v3 = useNavigation()
	local ref = React.useRef({ startIndex = 1, endIndex = 1 })

	local onActivateHeader = React.useCallback(function()
		v.friendsHeaderPressed()
		v3.navigate(AppPage.CoHubMyConnections)
	end, { v3 })

	local onTileContentChanged = React.useCallback(function(p2: string, p3: number, p4)
		local current = ref.current

		if current.startIndex <= p3 and p3 <= current.endIndex then
			v2.addTileToCollection(p2, p3, p4)
		end
	end, { v2 })

	local createElement = React.createElement

	if FFlagShowRequestsInCarouselForAllUsers then
		onTileContentChanged = nil
	end

	local v4 = {
		onActivateHeader = onActivateHeader,
		onTileContentChanged = onTileContentChanged,
		appCompositionEnabled = p.appCompositionEnabled,
		carouselFrameRef = 0
	}
	local carouselFrameRef

	if FFlagShowRequestsInCarouselForAllUsers then
		carouselFrameRef = p.carouselFrameRef
	end

	v4.carouselFrameRef = carouselFrameRef
	return createElement(Carousel, v4)
end

return CarouselContainer
