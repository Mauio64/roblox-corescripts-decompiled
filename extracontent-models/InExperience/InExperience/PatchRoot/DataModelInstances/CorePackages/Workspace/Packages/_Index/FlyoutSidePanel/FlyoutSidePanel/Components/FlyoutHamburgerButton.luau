local parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(parent.React)
local BuilderIcons = require(parent.BuilderIcons)
local Foundation = require(parent.Foundation)
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local Drawer = require(parent.Drawer)
local useSetDrawerVisible = Drawer.Hooks.useSetDrawerVisible
local FlyoutAlternateEntryPoint = require(script.Parent.FlyoutAlternateEntryPoint)
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local UIBlox = require(parent.UIBlox)
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local FlyoutTooltipManager = require(script.Parent.Parent.FlyoutTooltipManager)
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local useOpenFlyoutSidePanel = require(script.Parent.Parent.Hooks.useOpenFlyoutSidePanel)
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RoactServiceTags = require(parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local RoactUtils = require(parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local getTestId = RoactUtils.getTestId
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local useTokens = Foundation.Hooks.useTokens

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppFixNotificationBadgeCountsSync = SharedFlags.FFlagLuaAppFixNotificationBadgeCountsSync
local SharedFlags2 = require(parent.SharedFlags)
local FFlagFlyoutUseOpenHook = SharedFlags2.FFlagFlyoutUseOpenHook
local SharedFlags3 = require(parent.SharedFlags)
local FFlagLuaAppAddTestIdsForArrow = SharedFlags3.FFlagLuaAppAddTestIdsForArrow

local SharedFlags4 = require(parent.SharedFlags)
local FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = SharedFlags4.FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore
local useFriendRequestsBadgeCount

if FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
	useFriendRequestsBadgeCount = require(script.Parent.Parent.Hooks.useFriendRequestsBadgeCount)
else
	useFriendRequestsBadgeCount = nil
end

local function getTotalNotificationCount(data, p: number, p2: number, p3: number?)
	local total = 0

	if data.MorePageSettings and data.MorePageSettings > 0 then
		total += data.MorePageSettings
	end

	if FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore and p3 and p3 > 0 then
		total += p3
	end

	if FFlagLuaAppFixNotificationBadgeCountsSync then
		if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore and p > 0 then
			total += p
		end

		if p2 > 0 then
			return total + p2
		end
	else
		if
			not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore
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
	local v = useSelector(function(p)
		return p.NotificationBadgeCounts or {}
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
	end

	local totalNotificationCount = getTotalNotificationCount(v, v2, v3, v4)

	local v5 = useTokens()
	local v6

	if FFlagFlyoutUseOpenHook then
		v6 = useOpenFlyoutSidePanel(props.titleText)
	else
		local v7 = useSetDrawerVisible()
		local v8 = useRoactService(AppEventIngestService)
		v6 = React.useCallback(function()
			FlyoutAnalytics.sendPageLoadEvent(v8, props.titleText)
			v7(true)
			FlyoutTooltipManager:flyoutSidePanelOpened()
		end, {})
	end

	local state, setState = React.useState(FlyoutTooltipManager:isTooltipActive())
	local v7 = useLocalization({
		title = {
			"Feature.FlyoutSidePanel.Label.TooltipTitle",
			itemName = useLocalization({ itemName = "CommonUI.Features.Label.More" }).itemName
		},
		body = "Feature.FlyoutSidePanel.Label.TooltipBody"
	})
	local v8, v9

	if state then
		v8 = {
			active = true,
			guiTarget = CoreGui,
			DisplayOrder = 10,
			preferredOrientation = TooltipOrientation.Top
		}

		v9 = {
			headerText = v7.title,
			bodyText = v7.body,
			textAlignment = Enum.TextXAlignment.Left,
			useLargeDropShadow = false,
			headerRichText = true
		}
	end

	local v10 = React.useCallback(function(_)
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
			inputBeganConnection = UserInputService.InputBegan:Connect(v10)
		else
			inputBeganConnection = nil
		end

		return function()
			if inputBeganConnection then
				inputBeganConnection:Disconnect()
				inputBeganConnection = nil
			end
		end
	end, { state, v10 })
	local udim

	if props.isAlternateEntryPointEnabled then
		udim = UDim2.new(1, 0, 0, v5.Size.Size_100)
	elseif props.isIconCentered then
		udim = UDim2.new(1, -v5.Size.Size_100, 0, v5.Size.Size_150)
	else
		udim = UDim2.new(1, -v5.Size.Size_200, 0, v5.Size.Size_150)
	end

	local udim2

	if props.isIconCentered then
		udim2 = UDim2.new(0.5, 0, 0.5, 0)
	else
		udim2 = UDim2.new(0, 0, 0.5, 0)
	end

	local vector2

	if props.isIconCentered then
		vector2 = Vector2.new(0.5, 0.5)
	else
		vector2 = Vector2.new(0, 0.5)
	end

	local createElement = React.createElement
	local v11 = {
		["AutoButtonColor"] = nil,
		["AutoButtonColor"] = nil,
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		Size = UDim2.fromOffset(v5.Size.Size_900, v5.Size.Size_1000),
		Selectable = props.selectable,
		[React.Event.Activated] = v6
	}
	local tag = React.Tag
	local v12

	if FFlagLuaAppAddTestIdsForArrow then
		v12 = getTestId("core-ui-flyout-hamburger")
	end

	v11[tag] = v12
	v11.ref = props.buttonRef
	local statusIndicatorContainer

	if totalNotificationCount > 0 then
		statusIndicatorContainer = React.createElement(
			Foundation.View,
			{
				Position = udim,
				AnchorPoint = Vector2.new(1, 0),
				tag = "auto-xy padding-xxsmall radius-circle bg-surface-0",
				ZIndex = 2
			},
			{
				StatusIndicator = React.createElement(StatusIndicator, {
					variant = StatusIndicatorVariant.Emphasis
				})
			}
		)
	end

	local createElement2 = React.createElement
	local view = Foundation.View
	local hamburger

	if props.isAlternateEntryPointEnabled then
		hamburger = React.createElement(FlyoutAlternateEntryPoint)
	else
		hamburger = React.createElement(Icon, {
			name = BuilderIcons.Icon.ThreeBarsHorizontal,
			size = IconSize.Large
		})
	end

	local tooltip

	if state then
		tooltip = withTooltip(v9, v8, function(p)
			return React.createElement("Frame", {
				Visible = false,
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				[React.Change.AbsolutePosition] = p,
				[React.Change.AbsoluteSize] = p
			})
		end)
	end

	return createElement("TextButton", v11, {
		StatusIndicatorContainer = statusIndicatorContainer,
		HamburgerButton = createElement2(view, {
			Position = udim2,
			AnchorPoint = vector2,
			tag = "auto-xy"
		}, {
			Hamburger = hamburger,
			Tooltip = tooltip
		})
	})
end

return FlyoutHamburgerButton
