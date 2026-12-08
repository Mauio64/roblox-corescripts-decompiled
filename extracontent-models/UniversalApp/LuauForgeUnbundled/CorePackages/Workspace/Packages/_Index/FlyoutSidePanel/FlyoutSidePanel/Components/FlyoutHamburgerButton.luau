local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/React")
local BuilderIcons = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/BuilderIcons")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/Foundation")
local icon = Foundation.Icon
local iconSize = Foundation.Enums.IconSize
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/Localization").Hooks.useLocalization
local useSetDrawerVisible = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/Drawer").Hooks.useSetDrawerVisible
local FlyoutAlternateEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Components/FlyoutAlternateEntryPoint")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/UIBlox")
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local tooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local FlyoutTooltipManager = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/FlyoutTooltipManager")
local FlyoutAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Analytics/FlyoutAnalytics")
local useOpenFlyoutSidePanel = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Hooks/useOpenFlyoutSidePanel")
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RobloxAppHooks").useRoactService
local appEventIngestService = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RoactServiceTags").AppEventIngestService
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RoactUtils")
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local getTestId = RoactUtils.getTestId
local statusIndicator = Foundation.StatusIndicator
local statusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local useTokens = Foundation.Hooks.useTokens

local fFlagLuaAppFixNotificationBadgeCountsSync = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedFlags").FFlagLuaAppFixNotificationBadgeCountsSync
local fFlagFlyoutUseOpenHook = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedFlags").FFlagFlyoutUseOpenHook
local fFlagLuaAppAddTestIdsForArrow = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedFlags").FFlagLuaAppAddTestIdsForArrow

local fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedFlags").FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore

local v5 = if fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Hooks/useFriendRequestsBadgeCount") else nil

local function getTotalNotificationCount(data, p2, p3, p4)
	local total = 0

	if data.MorePageSettings and data.MorePageSettings > 0 then
		total += data.MorePageSettings
	end

	if fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore and p4 and p4 > 0 then
		total += p4
	end

	if fFlagLuaAppFixNotificationBadgeCountsSync then
		if not fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore and p2 > 0 then
			total += p2
		end

		if p3 > 0 then
			return total + p3
		end
	else
		if
			not fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore
			and data.MorePageFriends
			and data.MorePageFriends > 0
		then
			total += data.MorePageFriends
		end

		if data.MorePageMessages and data.MorePageMessages > 0 then
			total += data.MorePageMessages
		end
	end

	return total
end

local function FlyoutHamburgerButton(props)
	local v6 = useSelector(function(p2)
		return p2.NotificationBadgeCounts or {}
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
	end

	local totalNotificationCount = getTotalNotificationCount(v6, v7, v8, v9)

	local v10 = useTokens()
	local v11

	if fFlagFlyoutUseOpenHook then
		v11 = useOpenFlyoutSidePanel(props.titleText)
	else
		local v12 = useSetDrawerVisible()
		local v13 = useRoactService(appEventIngestService)
		v11 = React.useCallback(function()
			FlyoutAnalytics.sendPageLoadEvent(v13, props.titleText)
			v12(true)
			FlyoutTooltipManager:flyoutSidePanelOpened()
		end, {})
	end

	local state, setState = React.useState(FlyoutTooltipManager:isTooltipActive())
	local v13 = useLocalization({
		title = {
			"Feature.FlyoutSidePanel.Label.TooltipTitle",
			itemName = useLocalization({ itemName = "CommonUI.Features.Label.More" }).itemName
		},
		body = "Feature.FlyoutSidePanel.Label.TooltipBody"
	})
	local v14, v15

	if state then
		v14 = {
			active = true,
			guiTarget = CoreGui,
			DisplayOrder = 10,
			preferredOrientation = tooltipOrientation.Top
		}

		v15 = {
			headerText = v13.title,
			bodyText = v13.body,
			textAlignment = Enum.TextXAlignment.Left,
			useLargeDropShadow = false,
			headerRichText = true
		}
	end

	local v16 = React.useCallback(function(p2)
		if state then
			setState(false)
			FlyoutAnalytics.onFlyoutTooltipDismissed({ source = "click" })
		end
	end, { state })

	React.useEffect(function()
		local inputBeganConnection

		if state then
			local tooltipCount = FlyoutTooltipManager:getTooltipCount()
			FlyoutAnalytics.onFlyoutTooltipShown({ count = tooltipCount })
			inputBeganConnection = UserInputService.InputBegan:Connect(v16)
		else
			inputBeganConnection = nil
		end

		return function()
			if inputBeganConnection then
				inputBeganConnection:Disconnect()
				inputBeganConnection = nil
			end
		end
	end, { state, v16 })
	local udim

	if props.isAlternateEntryPointEnabled then
		udim = UDim2.new(1, 0, 0, v10.Size.Size_100)
	elseif props.isIconCentered then
		udim = UDim2.new(1, -v10.Size.Size_100, 0, v10.Size.Size_150)
	else
		udim = UDim2.new(1, -v10.Size.Size_200, 0, v10.Size.Size_150)
	end

	local udim2 = if props.isIconCentered then UDim2.new(0.5, 0, 0.5, 0) else UDim2.new(0, 0, 0.5, 0)
	local vector2 = if props.isIconCentered then Vector2.new(0.5, 0.5) else Vector2.new(0, 0.5)

	local createElement = React.createElement
	local v18 = {
		["AutoButtonColor"] = nil,
		["AutoButtonColor"] = nil,
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		Size = UDim2.fromOffset(v10.Size.Size_900, v10.Size.Size_1000),
		Selectable = props.selectable,
		[React.Event.Activated] = v11
	}
	local tag = React.Tag
	local v19 = if fFlagLuaAppAddTestIdsForArrow then getTestId("core-ui-flyout-hamburger") else nil
	v18[tag] = v19
	v18.ref = props.buttonRef

	local v21 = if totalNotificationCount > 0 then React.createElement(
		Foundation.View,
		{
			Position = udim,
			AnchorPoint = Vector2.new(1, 0),
			tag = "auto-xy padding-xxsmall radius-circle bg-surface-0",
			ZIndex = 2
		},
		{
			StatusIndicator = React.createElement(statusIndicator, {
				variant = statusIndicatorVariant.Emphasis
			})
		}
	) else nil

	local createElement2 = React.createElement
	local view = Foundation.View

	local v24 = if props.isAlternateEntryPointEnabled then React.createElement(FlyoutAlternateEntryPoint) else React.createElement(icon, {
		name = BuilderIcons.Icon.ThreeBarsHorizontal,
		size = iconSize.Large
	})
	local v25

	if state then
		v25 = withTooltip(v15, v14, function(p2)
			return React.createElement("Frame", {
				Visible = false,
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				[React.Change.AbsolutePosition] = p2,
				[React.Change.AbsoluteSize] = p2
			})
		end)
	end

	return createElement("TextButton", v18, {
		StatusIndicatorContainer = v21,
		HamburgerButton = createElement2(
			view,
			{ Position = udim2, AnchorPoint = vector2, tag = "auto-xy" },
			{ Hamburger = v24, Tooltip = v25 }
		)
	})
end

return FlyoutHamburgerButton
