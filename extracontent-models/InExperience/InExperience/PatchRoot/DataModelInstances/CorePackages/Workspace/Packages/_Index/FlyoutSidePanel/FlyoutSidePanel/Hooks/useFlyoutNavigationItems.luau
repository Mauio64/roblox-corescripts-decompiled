local parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local Constants = require(script.Parent.Parent.Constants)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local useHomeSortDropDownOptions = require(parent.Home.useHomeSortDropDownOptions)
local SharedFlags = require(parent.SharedFlags)
local GetFFlagPlatformEventEnabled = SharedFlags.GetFFlagPlatformEventEnabled
local GetFStringPlatformEventUrl = SharedFlags.GetFStringPlatformEventUrl
local FFlagEnableBlackbird = SharedFlags.FFlagEnableBlackbird
local FFlagEnableBlackbirdOnFlyoutMenu = SharedFlags.FFlagEnableBlackbirdOnFlyoutMenu
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagEnableRMOnMorePageGUAC = SharedFlags.FFlagEnableRMOnMorePageGUAC
local FFlagEnableRMOnMorePageForAll = SharedFlags.FFlagEnableRMOnMorePageForAll
local FFlagLuaAppFixNotificationBadgeCountsSync = SharedFlags.FFlagLuaAppFixNotificationBadgeCountsSync

local FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = SharedFlags.FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore
local useFriendRequestsBadgeCount

if FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
	useFriendRequestsBadgeCount = require(script.Parent.useFriendRequestsBadgeCount)
else
	useFriendRequestsBadgeCount = nil
end

local FFlagFlyoutRemoveMomentsForArgoEnabled = SharedFlags.FFlagFlyoutRemoveMomentsForArgoEnabled
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagArgoEnableMoments = SharedFlags.FFlagArgoEnableMoments
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local FFlagFlyoutFilterWebViewsAndBrowserLinks = SharedFlags.FFlagFlyoutFilterWebViewsAndBrowserLinks
local FFlagFlyoutAddAdjustScreen = require(script.Parent.Parent.Flags.FFlagFlyoutAddAdjustScreen)
local FFlagFlyoutSidePanelTradesEntry = require(script.Parent.Parent.Flags.FFlagFlyoutSidePanelTradesEntry)
local FFlagFlyoutHideSortDeeplinkItems = require(script.Parent.Parent.Flags.FFlagFlyoutHideSortDeeplinkItems)
local FFlagFlyoutGateLearnPlace = SharedFlags.FFlagFlyoutGateLearnPlace
local FFlagEnableTradesEntryForNonPremium = SharedFlags.FFlagEnableTradesEntryForNonPremium
local MomentsCommon = require(parent.MomentsCommon)
local useMomentsGating = MomentsCommon.Hooks.useMomentsGating
local canRenderNativeMoments = MomentsCommon.canRenderNativeMoments

local FlyoutContentSettings = require(script.Parent.Parent.Config.FlyoutContentSettings)

local function updateNotifications(clone, data, p, p2, value: number?)
	local notificationCount = 0

	if clone.itemType == FlyoutContentSettings.ItemType.Settings then
		notificationCount = data.MorePageSettings
	elseif clone.itemType == FlyoutContentSettings.ItemType.Connections then
		if FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
			notificationCount = value or 0
		elseif FFlagLuaAppFixNotificationBadgeCountsSync then
			notificationCount = p
		else
			notificationCount = data.MorePageFriends
		end
	elseif clone.itemType == FlyoutContentSettings.ItemType.Messages then
		if FFlagLuaAppFixNotificationBadgeCountsSync then
			notificationCount = p2
		else
			notificationCount = data.MorePageMessages
		end
	end

	if notificationCount > 0 and (not clone.notificationCount or clone.notificationCount ~= notificationCount) then
		clone.notificationCount = notificationCount
	end
end

local function shouldSkipLibraryItem(p: string, p2, data): boolean
	if
		p2 == nil
		or FFlagFlyoutAddAdjustScreen and p == FlyoutContentSettings.ItemType.AdjustScreen and not data.supportsOverscan
		or FFlagFlyoutHideSortDeeplinkItems and FlyoutContentSettings.itemIsGameSortDeeplink(p2)
	then
		return true
	end

	if
		FFlagFlyoutFilterWebViewsAndBrowserLinks
		and not data.webViewSupported
		and FlyoutContentSettings.itemRequiresWebView(p2, data.externalBrowserAllowed)
		or p == FlyoutContentSettings.ItemType.Favorites and not data.hasFavoritesData
		or p == FlyoutContentSettings.ItemType.ContinuePlaying and not data.hasContinueData
	then
		return true
	end

	if
		p == FlyoutContentSettings.ItemType.Premium and data.disablePremiumEntrypoint
		or p == FlyoutContentSettings.ItemType.GiftCards and data.hideGiftCards
		or p == FlyoutContentSettings.ItemType.Redeem and not data.redeemTileEnabled
	then
		return true
	end

	if
		p == FlyoutContentSettings.ItemType.Trades
		and not (data.hasPaidTradingAccess or FFlagEnableTradesEntryForNonPremium)
	then
		return true
	end

	if FFlagEnableBlackbird and FFlagEnableBlackbirdOnFlyoutMenu then
		if
			p == FlyoutContentSettings.ItemType.Premium
			or p == FlyoutContentSettings.ItemType.Blackbird and data.disableBlackbirdEntrypoints
		then
			return true
		end
	end

	return false
end

local function useFlyoutNavigationItems()
	local FLYOUT_DEFAULT_POLICY = Constants.FLYOUT_DEFAULT_POLICY

	local v = useSelector(function(p)
		return p.NotificationBadgeCounts
	end)

	local v2 = useSelector(function(p)
		if not FFlagLuaAppFixNotificationBadgeCountsSync then
			return 0
		end

		local friendsCarousel = p.FriendsCarousel
		local requests = friendsCarousel and friendsCarousel.Friends and friendsCarousel.Friends.requests
		return requests and requests.receivedCount or 0
	end)

	local v3 = useSelector(function(p)
		if FFlagLuaAppFixNotificationBadgeCountsSync then
			return p.SocialTab and p.SocialTab.UnreadConversationCount or 0
		end

		return 0
	end)
	local v4

	if FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
		v4 = useFriendRequestsBadgeCount(not FFlagLuaAppFixNotificationBadgeCountsSync and (v.MorePageFriends or 0) or v2)
	else
		v4 = nil
	end

	local hasContinueData, hasFavoritesData

	if FFlagLuaAppEnableSduiHomePage then
		local v5 = useHomeSortDropDownOptions()
		hasContinueData, hasFavoritesData = React.useMemo(function()
			local v6 = nil
			local v7 = nil

			for _, v8 in v5 do
				if v8.topicId == Constants.SORT_ID_CONTINUE_PLAYING then
					v6 = true
				elseif v8.topicId == Constants.SORT_ID_FAVORITES then
					v7 = true
				end
			end

			return v6, v7
		end, { v5 })
	else
		local v5 = useSelector(function(p)
			return p.OmniRecommendations and p.OmniRecommendations.Home
		end)

		local sorts = v5 and v5.sorts or {}
		hasContinueData, hasFavoritesData = React.useMemo(function()
			local v6 = nil
			local v7 = nil

			for _, sort in pairs(sorts) do
				if sort.topicId == Constants.SORT_ID_CONTINUE_PLAYING then
					v6 = true
				elseif sort.topicId == Constants.SORT_ID_FAVORITES then
					v7 = true
				end
			end

			return v6, v7
		end, { sorts })
	end

	local disablePremiumEntrypoint = useAppPolicy(function(p)
		return p.getDisablePremiumEntrypoint() or false
	end)

	local disableBlackbirdEntrypoints = useAppPolicy(function(p)
		return p.getDisableBlackbirdEntrypoints() or false
	end)

	local v5 = useAppPolicy(function(p)
		return p.getGiftCardSourceRefOverride()
	end)

	local redeemTileEnabled = useAppPolicy(function(p)
		return p.getRedeemTileEnabled()
	end)

	local v6 = not FFlagFlyoutGateLearnPlace or useAppPolicy(function(p)
		return p.getLearnPlaceEnabled()
	end)
	local supportsOverscan

	if FFlagFlyoutAddAdjustScreen then
		supportsOverscan = useAppPolicy(function(p)
			return p.getSupportsOverscan()
		end)
	else
		supportsOverscan = false
	end

	local webViewSupported = not FFlagFlyoutFilterWebViewsAndBrowserLinks or useAppPolicy(function(p)
		return p.getWebViewSupport()
	end)
	local externalBrowserAllowed

	if FFlagFlyoutFilterWebViewsAndBrowserLinks then
		externalBrowserAllowed = useAppPolicy(function(p)
			return p.shouldUseExternalBrowserForMorePageItem()
		end)
	else
		externalBrowserAllowed = false
	end

	local hasPaidTradingAccess

	if FFlagFlyoutSidePanelTradesEntry then
		hasPaidTradingAccess = useSelector(function(p)
			local user = p.Users[p.LocalUserId]

			if not user then
				return false
			end

			local v7 = user.membership == Enum.MembershipType.Premium
			local v8 = FFlagEnableBlackbirdCheck and user.hasRobloxSubscription == true
			return v7 or v8
		end)
	else
		hasPaidTradingAccess = false
	end

	local v7 = useMomentsGating()
	local isAmpPolicyEnabled = v7.isAmpPolicyEnabled
	local v8 = not FFlagEnableRMOnMorePageGUAC or isAmpPolicyEnabled
	local hideGiftCards = not v5 or v5 == ""
	local useMemo = React.useMemo
	local function fn()
		local v9 = {
			hasFavoritesData = hasFavoritesData,
			hasContinueData = hasContinueData,
			disablePremiumEntrypoint = disablePremiumEntrypoint,
			hideGiftCards = hideGiftCards,
			redeemTileEnabled = redeemTileEnabled,
			hasPaidTradingAccess = hasPaidTradingAccess,
			disableBlackbirdEntrypoints = disableBlackbirdEntrypoints,
			webViewSupported = webViewSupported,
			externalBrowserAllowed = externalBrowserAllowed,
			supportsOverscan = supportsOverscan
		}
		local clones = {}
		local clones2 = {}

		for _, v10 in FLYOUT_DEFAULT_POLICY.MyLibrary do
			local v11 = FlyoutContentSettings.ItemInfo[v10]

			if shouldSkipLibraryItem(v10, v11, v9) then
				continue
			end

			local clone = table.clone(v11)
			updateNotifications(clone, v, v2, v3, v4)

			table.insert(clones, clone)
		end

		for _, v10 in FLYOUT_DEFAULT_POLICY.AdditionalNavigation do
			local v11 = FlyoutContentSettings.ItemInfo[v10]

			if v11 == nil then
				continue
			end

			if v10 == FlyoutContentSettings.ItemType.Events then
				if not GetFFlagPlatformEventEnabled() or GetFStringPlatformEventUrl() == "" then
					continue
				end
			elseif v10 == FlyoutContentSettings.ItemType.Learn and FFlagFlyoutGateLearnPlace then
				if not v6 then
					continue
				end
			elseif
				v10 == FlyoutContentSettings.ItemType.Moments
				and (FFlagFlyoutRemoveMomentsForArgoEnabled and FFlagEnableArgus and FFlagArgoEnableMoments or FFlagFlyoutRemoveMomentsForArgoEnabled and v7 ~= nil and not v7.isSupportedOnPlatform or (v7 == nil or not v7.isFlyoutEntryEnabled) and not (FFlagEnableRMOnMorePageForAll or v8))
			then
				continue
			end

			if not (not FFlagFlyoutFilterWebViewsAndBrowserLinks or webViewSupported or not FlyoutContentSettings.itemRequiresWebView(
				v11,
				externalBrowserAllowed
			)) then
				continue
			end

			local clone = table.clone(v11)

			if v10 == FlyoutContentSettings.ItemType.Moments and v7 ~= nil then
				local context

				if canRenderNativeMoments(v7) then
					context = {
						appPage = AppPage.Moments,
						destinationType = FlyoutContentSettings.DestinationType.AppPage
					}
				else
					context = {
						appUri = FlyoutContentSettings.MomentsExperienceUri,
						destinationType = FlyoutContentSettings.DestinationType.PlaceLaunch
					}
				end

				clone.context = context
			end

			table.insert(clones2, clone)
		end

		return { myLibraryItems = clones, additionalNavigationItems = clones2 }
	end

	local v9

	if FFlagFlyoutFilterWebViewsAndBrowserLinks then
		v9 = webViewSupported
	end

	local v10

	if FFlagFlyoutFilterWebViewsAndBrowserLinks then
		v10 = externalBrowserAllowed
	end

	local v11

	if FFlagFlyoutSidePanelTradesEntry then
		v11 = hasPaidTradingAccess
	end

	local v12

	if FFlagFlyoutGateLearnPlace then
		v12 = v6
	end

	local v13

	if FFlagFlyoutAddAdjustScreen then
		v13 = supportsOverscan
	end

	local v14

	if FFlagLuaAppFixNotificationBadgeCountsSync then
		v14 = v2
	end

	local v15

	if FFlagLuaAppFixNotificationBadgeCountsSync then
		v15 = v3
	end

	local v16 = {
		hasFavoritesData,
		hasContinueData,
		FLYOUT_DEFAULT_POLICY,
		v,
		disablePremiumEntrypoint,
		disableBlackbirdEntrypoints,
		hideGiftCards,
		v9,
		v10,
		v11,
		v8,
		v12,
		v13,
		v7,
		v14,
		v15,
		nil
	}
	local v17

	if FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
		v17 = v4
	end

	v16[17] = v17
	return useMemo(fn, v16)
end

return useFlyoutNavigationItems
