local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/React")
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RoactUtils").Hooks.RoactRodux.useSelector
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Constants")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RobloxAppEnums").AppPage
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/UniversalAppPolicy").useAppPolicy
local useHomeSortDropDownOptions = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/Home/useHomeSortDropDownOptions")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedFlags")
local getFFlagPlatformEventEnabled = SharedFlags.GetFFlagPlatformEventEnabled
local getFStringPlatformEventUrl = SharedFlags.GetFStringPlatformEventUrl
local fFlagEnableBlackbird = SharedFlags.FFlagEnableBlackbird
local fFlagEnableBlackbirdOnFlyoutMenu = SharedFlags.FFlagEnableBlackbirdOnFlyoutMenu
local fFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local fFlagEnableRMOnMorePageGUAC = SharedFlags.FFlagEnableRMOnMorePageGUAC
local fFlagEnableRMOnMorePageForAll = SharedFlags.FFlagEnableRMOnMorePageForAll
local fFlagLuaAppFixNotificationBadgeCountsSync = SharedFlags.FFlagLuaAppFixNotificationBadgeCountsSync

local fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = SharedFlags.FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore
local v5

if fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
	v5 = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Hooks/useFriendRequestsBadgeCount")
else
	v5 = nil
end

local fFlagFlyoutRemoveMomentsForArgoEnabled = SharedFlags.FFlagFlyoutRemoveMomentsForArgoEnabled
local fFlagEnableArgus = SharedFlags.FFlagEnableArgus
local fFlagArgoEnableMoments = SharedFlags.FFlagArgoEnableMoments
local fFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local fFlagFlyoutFilterWebViewsAndBrowserLinks = SharedFlags.FFlagFlyoutFilterWebViewsAndBrowserLinks
local FFlagFlyoutAddAdjustScreen = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Flags/FFlagFlyoutAddAdjustScreen")
local FFlagFlyoutSidePanelTradesEntry = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Flags/FFlagFlyoutSidePanelTradesEntry")
local FFlagFlyoutHideSortDeeplinkItems = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Flags/FFlagFlyoutHideSortDeeplinkItems")
local fFlagFlyoutGateLearnPlace = SharedFlags.FFlagFlyoutGateLearnPlace
local fFlagEnableTradesEntryForNonPremium = SharedFlags.FFlagEnableTradesEntryForNonPremium
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/MomentsCommon")
local useMomentsGating = MomentsCommon.Hooks.useMomentsGating
local canRenderNativeMoments = MomentsCommon.canRenderNativeMoments

local FlyoutContentSettings = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Config/FlyoutContentSettings")

local function updateNotifications(clone, data, p2, p3, value)
	local v6 = 0

	if clone.itemType == FlyoutContentSettings.ItemType.Settings then
		v6 = data.MorePageSettings
	elseif clone.itemType == FlyoutContentSettings.ItemType.Connections then
		if fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
			v6 = value or 0
		else
			v6 = if fFlagLuaAppFixNotificationBadgeCountsSync then p2 else data.MorePageFriends
		end
	elseif clone.itemType == FlyoutContentSettings.ItemType.Messages then
		v6 = if fFlagLuaAppFixNotificationBadgeCountsSync then p3 else data.MorePageMessages
	end

	if v6 > 0 and (not clone.notificationCount or clone.notificationCount ~= v6) then
		clone.notificationCount = v6
	end
end

local function shouldSkipLibraryItem(p2, p3, data): boolean
	if
		p3 == nil
		or FFlagFlyoutAddAdjustScreen and p2 == FlyoutContentSettings.ItemType.AdjustScreen and not data.supportsOverscan
		or FFlagFlyoutHideSortDeeplinkItems and FlyoutContentSettings.itemIsGameSortDeeplink(p3)
	then
		return true
	end

	if
		fFlagFlyoutFilterWebViewsAndBrowserLinks
		and not data.webViewSupported
		and FlyoutContentSettings.itemRequiresWebView(p3, data.externalBrowserAllowed)
		or p2 == FlyoutContentSettings.ItemType.Favorites and not data.hasFavoritesData
		or p2 == FlyoutContentSettings.ItemType.ContinuePlaying and not data.hasContinueData
	then
		return true
	end

	if
		p2 == FlyoutContentSettings.ItemType.Premium and data.disablePremiumEntrypoint
		or p2 == FlyoutContentSettings.ItemType.GiftCards and data.hideGiftCards
		or p2 == FlyoutContentSettings.ItemType.Redeem and not data.redeemTileEnabled
	then
		return true
	end

	if
		p2 == FlyoutContentSettings.ItemType.Trades
		and not (data.hasPaidTradingAccess or fFlagEnableTradesEntryForNonPremium)
	then
		return true
	end

	if fFlagEnableBlackbird and fFlagEnableBlackbirdOnFlyoutMenu then
		if
			p2 == FlyoutContentSettings.ItemType.Premium
			or p2 == FlyoutContentSettings.ItemType.Blackbird and data.disableBlackbirdEntrypoints
		then
			return true
		end
	end

	return false
end

local function useFlyoutNavigationItems()
	local FLYOUT_DEFAULT_POLICY = Constants.FLYOUT_DEFAULT_POLICY

	local v6 = useSelector(function(p2)
		return p2.NotificationBadgeCounts
	end)

	local v7 = useSelector(function(p2)
		if not fFlagLuaAppFixNotificationBadgeCountsSync then
			return 0
		end

		local friendsCarousel = p2.FriendsCarousel
		local requests = friendsCarousel and friendsCarousel.Friends and friendsCarousel.Friends.requests
		return requests and requests.receivedCount or 0
	end)

	local v8 = useSelector(function(p2)
		if fFlagLuaAppFixNotificationBadgeCountsSync then
			return p2.SocialTab and p2.SocialTab.UnreadConversationCount or 0
		end

		return 0
	end)
	local v9

	if fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
		v9 = v5(not fFlagLuaAppFixNotificationBadgeCountsSync and (v6.MorePageFriends or 0) or v7)
	else
		v9 = nil
	end

	local v10, v11

	if fFlagLuaAppEnableSduiHomePage then
		local v12 = useHomeSortDropDownOptions()
		v10, v11 = React.useMemo(function()
			local v13 = nil
			local v14 = nil

			for k, v15 in v12 do
				if v15.topicId == Constants.SORT_ID_CONTINUE_PLAYING then
					v13 = true
				elseif v15.topicId == Constants.SORT_ID_FAVORITES then
					v14 = true
				end
			end

			return v13, v14
		end, { v12 })
	else
		local v12 = useSelector(function(p2)
			return p2.OmniRecommendations and p2.OmniRecommendations.Home
		end)

		local sorts = v12 and v12.sorts or {}
		v10, v11 = React.useMemo(function()
			local v13 = nil
			local v14 = nil

			for k, sort in pairs(sorts) do
				if sort.topicId == Constants.SORT_ID_CONTINUE_PLAYING then
					v13 = true
				elseif sort.topicId == Constants.SORT_ID_FAVORITES then
					v14 = true
				end
			end

			return v13, v14
		end, { sorts })
	end

	local v12 = useAppPolicy(function(p2)
		return p2.getDisablePremiumEntrypoint() or false
	end)

	local v13 = useAppPolicy(function(p2)
		return p2.getDisableBlackbirdEntrypoints() or false
	end)

	local v14 = useAppPolicy(function(p2)
		return p2.getGiftCardSourceRefOverride()
	end)

	local v15 = useAppPolicy(function(p2)
		return p2.getRedeemTileEnabled()
	end)

	local v16 = not fFlagFlyoutGateLearnPlace or useAppPolicy(function(p2)
		return p2.getLearnPlaceEnabled()
	end)
	local v17

	if FFlagFlyoutAddAdjustScreen then
		v17 = useAppPolicy(function(p2)
			return p2.getSupportsOverscan()
		end)
	else
		v17 = false
	end

	local v18 = not fFlagFlyoutFilterWebViewsAndBrowserLinks or useAppPolicy(function(p2)
		return p2.getWebViewSupport()
	end)
	local v19

	if fFlagFlyoutFilterWebViewsAndBrowserLinks then
		v19 = useAppPolicy(function(p2)
			return p2.shouldUseExternalBrowserForMorePageItem()
		end)
	else
		v19 = false
	end

	local v20

	if FFlagFlyoutSidePanelTradesEntry then
		v20 = useSelector(function(p2)
			local user = p2.Users[p2.LocalUserId]

			if not user then
				return false
			end

			local v21 = user.membership == Enum.MembershipType.Premium
			local v22 = fFlagEnableBlackbirdCheck and user.hasRobloxSubscription == true
			return v21 or v22
		end)
	else
		v20 = false
	end

	local v21 = useMomentsGating()
	local isAmpPolicyEnabled = v21.isAmpPolicyEnabled
	local v22 = not fFlagEnableRMOnMorePageGUAC or isAmpPolicyEnabled
	local v23 = not v14 or v14 == ""
	local useMemo = React.useMemo
	local function fn()
		local v24 = {
			hasFavoritesData = v11,
			hasContinueData = v10,
			disablePremiumEntrypoint = v12,
			hideGiftCards = v23,
			redeemTileEnabled = v15,
			hasPaidTradingAccess = v20,
			disableBlackbirdEntrypoints = v13,
			webViewSupported = v18,
			externalBrowserAllowed = v19,
			supportsOverscan = v17
		}
		local clones = {}
		local clones2 = {}

		for k, v25 in FLYOUT_DEFAULT_POLICY.MyLibrary do
			local v26 = FlyoutContentSettings.ItemInfo[v25]

			if shouldSkipLibraryItem(v25, v26, v24) then
				continue
			end

			local clone = table.clone(v26)
			updateNotifications(clone, v6, v7, v8, v9)

			table.insert(clones, clone)
		end

		for k, v25 in FLYOUT_DEFAULT_POLICY.AdditionalNavigation do
			local v26 = FlyoutContentSettings.ItemInfo[v25]

			if v26 == nil then
				continue
			end

			if v25 == FlyoutContentSettings.ItemType.Events then
				if not getFFlagPlatformEventEnabled() or getFStringPlatformEventUrl() == "" then
					continue
				end
			elseif v25 == FlyoutContentSettings.ItemType.Learn and fFlagFlyoutGateLearnPlace then
				if not v16 then
					continue
				end
			elseif
				v25 == FlyoutContentSettings.ItemType.Moments
				and (fFlagFlyoutRemoveMomentsForArgoEnabled and fFlagEnableArgus and fFlagArgoEnableMoments or fFlagFlyoutRemoveMomentsForArgoEnabled and v21 ~= nil and not v21.isSupportedOnPlatform or (v21 == nil or not v21.isFlyoutEntryEnabled) and not (fFlagEnableRMOnMorePageForAll or v22))
			then
				continue
			end

			if not (not fFlagFlyoutFilterWebViewsAndBrowserLinks or v18 or not FlyoutContentSettings.itemRequiresWebView(v26, v19)) then
				continue
			end

			local clone = table.clone(v26)

			if v25 == FlyoutContentSettings.ItemType.Moments and v21 ~= nil then
				local v27 = if canRenderNativeMoments(v21) then {
					appPage = appPage.Moments,
					destinationType = FlyoutContentSettings.DestinationType.AppPage
				} else {
					appUri = FlyoutContentSettings.MomentsExperienceUri,
					destinationType = FlyoutContentSettings.DestinationType.PlaceLaunch
				}
				clone.context = v27
			end

			table.insert(clones2, clone)
		end

		return { myLibraryItems = clones, additionalNavigationItems = clones2 }
	end

	local v27 = if fFlagFlyoutFilterWebViewsAndBrowserLinks then v18 else nil
	local v28 = if fFlagFlyoutFilterWebViewsAndBrowserLinks then v19 else nil
	local v29 = if FFlagFlyoutSidePanelTradesEntry then v20 else nil
	local v30 = if fFlagFlyoutGateLearnPlace then v16 else nil
	local v31 = if FFlagFlyoutAddAdjustScreen then v17 else nil
	local v32 = if fFlagLuaAppFixNotificationBadgeCountsSync then v7 else nil
	return useMemo(fn, {
		v11,
		v10,
		FLYOUT_DEFAULT_POLICY,
		v6,
		v12,
		v13,
		v23,
		v27,
		v28,
		v29,
		v22,
		v30,
		v31,
		v21,
		v32,
		if fFlagLuaAppFixNotificationBadgeCountsSync then v8 else nil,
		if fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then v9 else nil
	})
end

return useFlyoutNavigationItems
