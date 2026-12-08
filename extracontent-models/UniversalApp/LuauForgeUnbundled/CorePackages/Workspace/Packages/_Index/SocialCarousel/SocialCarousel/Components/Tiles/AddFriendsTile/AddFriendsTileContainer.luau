local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Cryo")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RobloxAppEnums")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Navigation")
local SocialStopwatch = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SocialStopwatch")

local appPage = RobloxAppEnums.AppPage
local useNavigation = Navigation.useNavigation
local AddFriendsTile = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Components/Tiles/AddFriendsTile/AddFriendsTile")
local useSocialCarouselAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Analytics/useSocialCarouselAnalytics")
local useSocialCarouselContext = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Contexts/useSocialCarouselContext")
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Common/Constants")
local useNewFriendRequestsCount = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Hooks/useNewFriendRequestsCount")

local function AddFriendsTileContainer(p2)
	local v5 = useNavigation()
	local v6 = useSocialCarouselAnalytics()
	local v7 = useSocialCarouselContext()
	local v8 = useNewFriendRequestsCount()
	local v9 = React.useCallback(function()
		v6.addFriendsPressed(p2.index)
		SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.AFPUserTileLoadFromHomeCarousel)
		v5.navigate(appPage.CoHubAddConnections)
	end, { v5 })

	React.useEffect(function()
		v7.onSuccessfulRender(Constants.ANALYTICS.UI_LOADING_EVENTS.ADD_FRIENDS)
	end, {})

	return React.createElement(AddFriendsTile, Cryo.Dictionary.join(p2, {
		onActivated = v9,
		badge = v8
	}))
end

return AddFriendsTileContainer
