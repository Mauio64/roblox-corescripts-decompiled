local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/React")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/Responsive")
local AppBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/AppBlox")
local Display = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/Display")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SignalsReact")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/ReactFocusNavigation")
local ReactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/ReactUtils")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/Localization").Hooks.useLocalization
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/RoactUtils").Hooks.RoactRodux.useSelector
local HttpService = game:GetService("HttpService")
local fFlagEnableAEGIS2CommsFAEUpsell = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SharedFlags").FFlagEnableAEGIS2CommsFAEUpsell
local fFlagAgeVerificationFocusNav = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SharedFlags").FFlagAgeVerificationFocusNav

local v5 = if fFlagAgeVerificationFocusNav then require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/FocusNavigationUtils") else nil

local v6 = if fFlagAgeVerificationFocusNav then require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/InputHandlers") else nil

local SocialUpsellAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SocialUpsell/Analytics/SocialUpsellAnalytics")
require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SocialUpsell/Analytics/Enum/UpsellEntrySurfaceType")
local UpsellComponent = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SocialUpsell/Analytics/Enum/UpsellComponent")
require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SocialUpsell/Enum/SocialUpsellType")
local Constants = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SocialUpsell/Constants")
local SocialLuaAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SocialLuaAnalytics")
local bannerBadge = AppBlox.BannerBadge
local eventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local FIntMaxDaysToShowCountDownLabel = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SocialUpsell/Flag/FIntMaxDaysToShowCountDownLabel")
local FIntMinDaysToShowCountdownLabel = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SocialUpsell/Flag/FIntMinDaysToShowCountdownLabel")
local useSocialUpsellOverlayController = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialUpsell/SocialUpsell/Hooks/useSocialUpsellOverlayController")

local focusNavigationEventNameEnum = if fFlagAgeVerificationFocusNav then v5.FocusNavigationEventNameEnum else nil
local navigateBacks

if fFlagAgeVerificationFocusNav then
	navigateBacks = {}
	navigateBacks[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack
	navigateBacks[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
else
	navigateBacks = nil
end

local minHeightFor = Responsive.BreakpointConfig.getMinHeightFor(Responsive.Keys.Medium)

local badgeVariant = Foundation.Enums.BadgeVariant
local buttonVariant = Foundation.Enums.ButtonVariant
local dialog = Foundation.Dialog
local dialogSize = Foundation.Enums.DialogSize
local iconName = Foundation.Enums.IconName
local text = Foundation.Text
local view = Foundation.View
local image = Foundation.Image
local useScaledValue = Foundation.Hooks.useScaledValue

local v7 = { isInExperience = true }

local function fn(deadlineUtcTimestamp, p2)
	if not deadlineUtcTimestamp or deadlineUtcTimestamp == 0 then
		return nil
	end

	local v8 = math.floor((deadlineUtcTimestamp - os.time()) / 86400)

	if v8 < FIntMinDaysToShowCountdownLabel or FIntMaxDaysToShowCountDownLabel < v8 then
		return nil
	end

	if v8 < 1 then
		return p2.dayLeft
	end

	return p2.daysLeft:gsub("{(.-)}", { daysLeft = tostring(v8) })
end

local getViewportSize

if fFlagEnableAEGIS2CommsFAEUpsell then
	getViewportSize = Display.GetDisplayStore(false).getViewportSize
else
	getViewportSize = nil
end

return function(p2)
	local v8 = p2 or v7
	local v9 = useSocialUpsellOverlayController(v8.isInExperience)
	local ref = React.useRef(nil)
	local vector2 = Vector2.new(useScaledValue(320), useScaledValue(180))
	local v10, v11 = ReactFocusNavigation.useDefaultFocusBehavior()
	local ref2 = React.useRef(nil)
	local v12 = ReactUtils.useComposedRef(v11, ref2)

	React.useEffect(function()
		local scrollingFrame = ref2.current and ref2.current:FindFirstChildWhichIsA("ScrollingFrame", true)

		if scrollingFrame then
			scrollingFrame.Selectable = false
		end
	end, {})

	local v13 = React.useMemo(function()
		return v8.impressionId or HttpService:GenerateGUID(false)
	end, {
		v8.impressionId,
		v8.upsellEntrySurface,
		v8.upsellPurpose,
		v8.upsellEntryComponent
	})

	local v14 = React.useMemo(function()
		return SocialUpsellAnalytics.evaluateUpsellStage(v8.upsellEntrySurface, UpsellComponent.Modal, v8.upsellEntryComponent)
	end, { v8.upsellEntrySurface, v8.upsellEntryComponent })

	local v15 = useLocalization({
		daysLeft = "Feature.FAE.Label.DaysLeft",
		dayLeft = "Feature.FAE.Label.DayLeft"
	})

	local v16 = React.useMemo(function()
		if v8.countDownBadge then
			return fn(v8.countDownBadge.deadlineUtcTimestamp, v15)
		end

		return nil
	end, { v8.countDownBadge, v15 })

	local v17 = React.useMemo(function()
		if not v8.countDownBadge then
			return nil
		end

		if v8.countDownBadge.text then
			return v8.countDownBadge.text
		end

		return v16
	end, { v16, v8.countDownBadge })
	local v18

	if fFlagEnableAEGIS2CommsFAEUpsell then
		v18 = SignalsReact.useSignalState(getViewportSize)
	else
		v18 = useSelector(function(p3)
			return p3.ScreenSize
		end)
	end

	local v19 = minHeightFor <= v18.Y

	React.useEffect(function()
		if v13 and ref.current ~= v13 then
			SocialUpsellAnalytics.logUpsellEvent(eventTypes.SocialUpsellShown, {
				upsellPurpose = v8.upsellPurpose,
				upsellEntrySurface = v8.upsellEntrySurface,
				upsellStage = v14,
				upsellImpressionId = v13,
				upsellComponent = UpsellComponent.Modal,
				upsellEntryComponent = v8.upsellEntryComponent
			})

			ref.current = v13
		end
	end, { v8.upsellEntrySurface, v8.upsellPurpose, v13, v14, v8.upsellEntryComponent })

	local v20 = React.useCallback(function(p3)
		SocialUpsellAnalytics.logUpsellEvent(eventTypes.SocialUpsellButtonClick, {
			upsellPurpose = v8.upsellPurpose,
			upsellEntrySurface = v8.upsellEntrySurface,
			upsellStage = v14,
			upsellImpressionId = v13,
			upsellComponent = UpsellComponent.Modal,
			btn = p3,
			upsellEntryComponent = v8.upsellEntryComponent
		})
	end, { v8.upsellEntrySurface, v8.upsellPurpose, v13, v14, v8.upsellEntryComponent })

	local v21 = React.useCallback(function()
		v20(Constants.UPSELL_OVERLAY_BUTTON_ACTION.Primary)
		v8.primaryAction.onActivated()
	end, { v8.primaryAction, v20 })

	local v22 = React.useCallback(function()
		v20(Constants.UPSELL_OVERLAY_BUTTON_ACTION.Dismiss)
		v9.closeSocialOverlay()

		if v8.onClose then
			v8.onClose()
		end
	end, { v20, v8.onClose, v9.closeSocialOverlay })

	if fFlagAgeVerificationFocusNav then
		local v23 = React.useMemo(function()
			return v6.onRelease(function(object)
				v22()
				object:cancel()
			end)
		end, { v22 })
		local v24 = ReactFocusNavigation.useEventMap(navigateBacks)
		local v25 = ReactFocusNavigation.useEventHandler(focusNavigationEventNameEnum.NavigateBack, v23, nil, v24)

		v11 = ReactUtils.useComposedRef(v11, v25)
	end

	local v23 = React.useMemo(function()
		local v24 = {}
		table.insert(v24, {
			text = v8.primaryAction.text,
			variant = buttonVariant.Emphasis,
			onActivated = v21,
			ref = v10
		})

		return v24
	end, { v21, v8.primaryAction, v10 })

	local createElement = React.createElement
	local root = dialog.Root
	local v24 = {
		size = dialogSize.Medium,
		hasBackdrop = true,
		closeOnClickOutside = true,
		onClose = v22,
		ref = 0
	}

	if fFlagAgeVerificationFocusNav then
		v12 = ref2
	end

	v24.ref = v12

	local createElement2 = React.createElement
	local content = dialog.Content
	local createElement3 = React.createElement

	local v30 = if v8.imageId and v19 then React.createElement(image, {
		tag = "size-full-full self-center content-emphasis",
		Image = v8.imageId,
		aspectRatio = 16 / 9,
		sizeConstraint = { MaxSize = vector2 }
	}) else nil

	local v31 = if v17 then React.createElement(bannerBadge, {
		LayoutOrder = 1,
		icon = {
			variant = Foundation.Enums.IconVariant.Filled,
			position = Foundation.Enums.IconPosition.Left,
			name = iconName.Clock
		},
		text = v17,
		variant = badgeVariant.Neutral
	}) else nil

	local createElement4 = React.createElement

	local v35 = if v8.title then React.createElement(
		view,
		{ tag = "size-full-0 auto-y", LayoutOrder = 2 },
		{
			TitleText = React.createElement(text, {
				Text = v8.title,
				tag = "size-full-0 auto-y content-emphasis text-wrap text-align-x-left text-heading-medium"
			})
		}
	) else nil

	local v36 = if v8.bodyText then React.createElement(text, {
		tag = "size-full-0 auto-y text-wrap text-align-x-left text-body-medium",
		Text = v8.bodyText,
		LayoutOrder = 3
	}) else nil
	local element = createElement(root, v24, {
		DialogContent = createElement2(content, {}, {
			Content = createElement3(
				view,
				{
					tag = "col auto-y size-full-0 gap-medium padding-top-xlarge",
					LayoutOrder = 1
				},
				{
					Image = v30,
					Badge = v31,
					TextContainer = createElement4(
						view,
						{
							tag = "col gap-medium size-full-0 auto-y padding-right-xxlarge padding-bottom-xsmall",
							LayoutOrder = 2
						},
						{ Title = v35, BodyText = v36 }
					)
				}
			)
		}),
		DialogActions = React.createElement(dialog.Actions, {
			LayoutOrder = v17 and 3 or 4,
			actions = v23
		})
	})

	if fFlagAgeVerificationFocusNav then
		return React.createElement(
			"Frame",
			{ Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ref = v11 },
			{ Dialog = element }
		)
	end

	return element
end
