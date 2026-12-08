local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local parent = SocialCarousel.Parent
local Cryo = require(parent.Cryo)
local React = require(parent.React)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local Navigation = require(parent.Navigation)
local SocialStopwatch = require(parent.SocialStopwatch)

local AppPage = RobloxAppEnums.AppPage
local useNavigation = Navigation.useNavigation
local AddFriendsTile = require(script.Parent.AddFriendsTile)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local Constants = require(SocialCarousel.Common.Constants)
local useNewFriendRequestsCount = require(SocialCarousel.Hooks.useNewFriendRequestsCount)

local function AddFriendsTileContainer(p)
	local v = useNavigation()
	local v2 = useSocialCarouselAnalytics()
	local v3 = useSocialCarouselContext()
	local badge = useNewFriendRequestsCount()
	local onActivated = React.useCallback(function()
		v2.addFriendsPressed(p.index)
		SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.AFPUserTileLoadFromHomeCarousel)
		v.navigate(AppPage.CoHubAddConnections)
	end, { v })

	React.useEffect(function()
		v3.onSuccessfulRender(Constants.ANALYTICS.UI_LOADING_EVENTS.ADD_FRIENDS)
	end, {})

	return React.createElement(AddFriendsTile, Cryo.Dictionary.join(p, {
		onActivated = onActivated,
		badge = badge
	}))
end

return AddFriendsTileContainer
