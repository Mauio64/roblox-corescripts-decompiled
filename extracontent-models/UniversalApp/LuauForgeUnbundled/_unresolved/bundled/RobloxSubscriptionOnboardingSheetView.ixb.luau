local module = require("@luauforge/bundled/iwP")
local module2 = require("@luauforge/bundled/iwR")

local button = module2.Button
local icon = module2.Icon
local image = module2.Image
local sheet = module2.Sheet
local text = module2.Text
local view = module2.View
local buttonVariant = module2.Enums.ButtonVariant
local dialogSize = module2.Enums.DialogSize
local fillBehavior = module2.Enums.FillBehavior
local iconName = module2.Enums.IconName
local iconSize = module2.Enums.IconSize
local stateLayerAffordance = module2.Enums.StateLayerAffordance
local useScaledValue = module2.Hooks.useScaledValue
local useTokens = module2.Hooks.useTokens

local fFlagOnboardingSheetLayout = require("@luauforge/bundled/ixc").FFlagOnboardingSheetLayout
local fFlagOnboardingSheetCompactHero = require("@luauforge/bundled/ixc").FFlagOnboardingSheetCompactHero
local module3 = require("@luauforge/bundled/ixd")
local useIsBottomSheet = require("@game/CoreGui/RobloxGui/Modules/Common/Hooks/useScreenSize").useIsBottomSheet

local function noop() end

local function renderTileContent(props, p2)
	if props.swatchColor then
		return module.createElement(view, {
			tag = "size-700-700 stroke-standard stroke-emphasis radius-circle",
			backgroundStyle = { Color3 = props.swatchColor, Transparency = 0 },
			testId = `{p2}--swatch`
		})
	end

	local leading = props.leading

	if leading == nil then
		return nil
	end

	if string.find(leading, "://", 1, true) then
		return module.createElement(image, {
			tag = "size-full",
			Image = leading,
			ScaleType = Enum.ScaleType.Fit,
			testId = `{p2}--image`
		})
	end

	return module.createElement(icon, {
		name = leading,
		size = iconSize.Medium,
		testId = `{p2}--icon`
	})
end

local function renderRow(props, p2, p3)
	local createElement = module.createElement
	local v6 = {
		tag = {
			["row align-y-center gap-medium size-full-0 auto-y padding-x-small padding-y-xsmall radius-medium"] = fFlagOnboardingSheetLayout,
			["row align-y-center gap-medium size-full-0 auto-y padding-x-small padding-y-small radius-medium"] = not fFlagOnboardingSheetLayout
		},
		onActivated = props.onActivated,
		LayoutOrder = p2,
		testId = p3
	}

	local children = {
		Tile = module.createElement(
			view,
			{
				tag = "row align-x-center align-y-center size-1200-1200 padding-xsmall radius-medium bg-shift-200",
				LayoutOrder = 1,
				testId = `{p3}--tile`
			},
			renderTileContent(props, p3)
		),
		Text = 0,
		Chevron = 0
	}
	local createElement2 = module.createElement

	local v9 = {
		Title = module.createElement(text, {
			tag = "auto-xy text-title-medium text-wrap text-align-x-left content-emphasis",
			Text = props.title,
			LayoutOrder = 1
		}),
		Metadata = 0
	}

	local v10 = if props.metadata then module.createElement(text, {
		tag = "auto-xy text-body-medium text-align-x-left text-truncate-split",
		Text = props.metadata,
		LayoutOrder = 2
	}) else nil
	v9.Metadata = v10
	children.Text = createElement2(view, {
		tag = "col fill auto-y padding-y-xsmall",
		LayoutOrder = 2
	}, v9)

	children.Chevron = module.createElement(icon, {
		name = iconName.ChevronLargeRight,
		size = iconSize.Medium,
		LayoutOrder = 3
	})
	return createElement(view, v6, children)
end

local function renderMeasuredAction(p2, p3, p4, onActivated, p5, p6, onAbsoluteSizeChanged, p7)
	local createElement = module.createElement

	if p5 ~= 1 then
		onAbsoluteSizeChanged = nil
	end

	return createElement(view, {
		tag = "fill auto-y",
		padding = p7,
		LayoutOrder = p5,
		onAbsoluteSizeChanged = onAbsoluteSizeChanged,
		testId = `{p6}--slot`
	}, {
		Button = module.createElement(button, {
			text = p2,
			variant = p3,
			isDisabled = p4,
			onActivated = onActivated,
			width = UDim.new(1, 0),
			testId = p6
		})
	})
end

local function useMeasuredHeight()
	local state, setState = module.useState(0)
	return state, (module.useCallback(function(p2)
		setState(p2.AbsoluteSize.Y)
	end, {}))
end

local function RobloxSubscriptionOnboardingSheetView(props)
	local v5 = useScaledValue(181)
	local v6 = useTokens()
	local v7 = v5 + 2 * v6.Padding.Large
	local v8, v9, v10, v11, v12

	if fFlagOnboardingSheetLayout then
		v7, v8 = useMeasuredHeight()
		v9, v10 = useMeasuredHeight()
		v11, v12 = useMeasuredHeight()
	else
		v9 = 0
		v11 = 0
	end

	local v13 = not (fFlagOnboardingSheetLayout and v7 > 0 and v9 > 0 and v11 > 0) and 1
		or v7 + v6.Gap.Medium + v9 + v6.Padding.Small + v11 + v6.Margin.Small * 2
	local v14, v15

	if fFlagOnboardingSheetLayout then
		local v16

		if fFlagOnboardingSheetCompactHero then
			v16 = v6.Gap.Medium - v6.Padding.XSmall
		else
			v16 = v6.Padding.Medium
		end

		local v17 = if fFlagOnboardingSheetCompactHero then v6.Padding.XLarge else v6.Padding.Medium
		local udim = UDim.new(0, v16 - v6.Padding.Small - v6.Margin.Small)
		local udim2 = UDim.new(0, v17 - v6.Margin.Small)
		v14 = { top = udim, bottom = udim2, left = udim2 }
		v15 = { top = udim, bottom = udim2, right = udim2 }
	end

	local v16 = if module3 then useIsBottomSheet() else false

	local createElement = module.createElement
	local root = sheet.Root
	local v17 = {
		ref = props.focusRootRef,
		sheetRef = props.sheetRef,
		preferCenterSheet = true,
		size = dialogSize.Medium,
		centerSheetHeight = v13,
		onClose = props.onClose,
		testId = "RobloxSubscriptionOnboardingSheetView"
	}

	local createElement2 = module.createElement
	local fullBleed = sheet.FullBleed
	local udim

	if fFlagOnboardingSheetLayout then
		if fFlagOnboardingSheetCompactHero then
			udim = UDim.new(0, 160 * v6.Config.UI.Scale + 2 * v6.Padding.XLarge)
		end
	else
		udim = UDim.new(0, v7)
	end

	local v19 = if fFlagOnboardingSheetLayout then not fFlagOnboardingSheetCompactHero and 16 / 9 or nil else nil
	local createElement3 = module.createElement
	local v22 = {
		tag = {
			["row align-x-center align-y-center size-full padding-xlarge radius-top-large bg-shift-100"] = fFlagOnboardingSheetLayout,
			["row align-x-center align-y-center size-full radius-top-large bg-shift-100"] = not fFlagOnboardingSheetLayout
		},
		onAbsoluteSizeChanged = 0,
		onActivated = 0,
		stateLayer = 0,
		selection = 0,
		testId = "roblox-subscription-onboarding-sheet-hero-band"
	}

	if not fFlagOnboardingSheetLayout then
		v8 = nil
	end

	v22.onAbsoluteSizeChanged = v8

	v22.onActivated = if v16 then noop else nil
	v22.stateLayer = v16 and { affordance = stateLayerAffordance.None } or nil

	v22.selection = v16 and { Selectable = false } or nil

	local createElement4 = module.createElement
	local v26 = {
		tag = fFlagOnboardingSheetLayout and "size-full" or nil,
		aspectRatio = fFlagOnboardingSheetLayout and 1 or nil,
		Size = 0,
		testId = "roblox-subscription-onboarding-sheet-hero"
	}

	local v27 = if not fFlagOnboardingSheetLayout then UDim2.fromOffset(v5, v5) else nil
	v26.Size = v27

	local v28 = {
		Headshot = module.createElement(image, {
			tag = "size-full radius-circle bg-shift-200",
			Image = props.headshotImage,
			testId = "roblox-subscription-onboarding-sheet-headshot"
		}),
		Frame = 0
	}

	local v29 = if props.frameImage then module.createElement(image, {
		tag = "size-full",
		Image = props.frameImage,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = 2,
		testId = "roblox-subscription-onboarding-sheet-frame"
	}) else nil
	v28.Frame = v29
	local children = {
		FullBleed = createElement2(fullBleed, {
			media = "",
			height = udim,
			aspectRatio = v19
		}, {
			Hero = createElement3(view, v22, { Avatar = createElement4(view, v26, v28) })
		}),
		Content = 0,
		Actions = 0
	}

	local createElement5 = module.createElement
	local content = sheet.Content

	local createElement6 = module.createElement
	local v33 = {
		tag = {
			["col gap-small size-full-0 auto-y"] = fFlagOnboardingSheetLayout and fFlagOnboardingSheetCompactHero,
			["col gap-large size-full-0 auto-y"] = fFlagOnboardingSheetLayout and not fFlagOnboardingSheetCompactHero,
			["col gap-large size-full-0 auto-y padding-bottom-small padding-top-large"] = not fFlagOnboardingSheetLayout
		},
		onAbsoluteSizeChanged = 0
	}

	if not fFlagOnboardingSheetLayout then
		v10 = nil
	end

	v33.onAbsoluteSizeChanged = v10
	local v34 = {
		Details = module.createElement(view, {
			tag = {
				["col gap-large size-full-0 auto-y padding-x-medium padding-top-xsmall"] = fFlagOnboardingSheetLayout and not fFlagOnboardingSheetCompactHero,
				["col gap-large size-full-0 auto-y padding-x-xlarge"] = not fFlagOnboardingSheetLayout or fFlagOnboardingSheetCompactHero
			},
			LayoutOrder = 1
		}, {
			Copy = module.createElement(
				view,
				{ tag = "col gap-small size-full-0 auto-y", LayoutOrder = 1 },
				{
					Title = module.createElement(text, {
						tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
						Text = props.titleText,
						LayoutOrder = 1,
						testId = "roblox-subscription-onboarding-sheet-title"
					}),
					Body = module.createElement(text, {
						tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
						Text = props.bodyText,
						LayoutOrder = 2,
						testId = "roblox-subscription-onboarding-sheet-body"
					})
				}
			)
		}),
		Rows = 0
	}

	local createElement7 = module.createElement

	local v38 = if props.themeRow then renderRow(
		props.themeRow,
		1,
		"roblox-subscription-onboarding-sheet-app-themes"
	) else nil

	local v39 = if props.frameRow then renderRow(
		props.frameRow,
		2,
		"roblox-subscription-onboarding-sheet-profile-frames"
	) else nil
	v34.Rows = createElement7(view, {
		tag = {
			["col gap-xsmall size-full-0 auto-y padding-x-medium"] = fFlagOnboardingSheetLayout and fFlagOnboardingSheetCompactHero,
			["col gap-small size-full-0 auto-y padding-x-xsmall"] = fFlagOnboardingSheetLayout and not fFlagOnboardingSheetCompactHero,
			["col size-full-0 auto-y padding-x-large"] = not fFlagOnboardingSheetLayout
		},
		LayoutOrder = 2,
		testId = "roblox-subscription-onboarding-sheet-rows"
	}, { AppThemes = v38, ProfileFrames = v39 })
	children.Content = createElement5(content, { isContentFullBleed = true }, {
		Body = createElement6(view, v33, v34)
	})

	local createElement8 = module.createElement
	local actions = sheet.Actions
	local v41

	if fFlagOnboardingSheetLayout then
		v41 = {
			Shuffle = renderMeasuredAction(
				props.shuffleText,
				buttonVariant.Emphasis,
				props.isShuffleDisabled,
				props.onShuffle,
				1,
				"roblox-subscription-onboarding-sheet-shuffle",
				v12,
				v14
			),
			Reset = renderMeasuredAction(
				props.resetText,
				buttonVariant.Standard,
				props.isResetDisabled,
				props.onReset,
				2,
				"roblox-subscription-onboarding-sheet-reset",
				v12,
				v15
			)
		}
	else
		v41 = {
			Buttons = module.createElement(
				view,
				{ tag = "row align-y-center gap-small size-full-0 auto-y" },
				{
					Shuffle = module.createElement(button, {
						text = props.shuffleText,
						variant = buttonVariant.Emphasis,
						fillBehavior = fillBehavior.Fill,
						isDisabled = props.isShuffleDisabled,
						onActivated = props.onShuffle,
						LayoutOrder = 1,
						testId = "roblox-subscription-onboarding-sheet-shuffle"
					}),
					Reset = module.createElement(button, {
						text = props.resetText,
						variant = buttonVariant.Standard,
						fillBehavior = fillBehavior.Fill,
						isDisabled = props.isResetDisabled,
						onActivated = props.onReset,
						LayoutOrder = 2,
						testId = "roblox-subscription-onboarding-sheet-reset"
					})
				}
			)
		}
	end

	children.Actions = createElement8(actions, {}, v41)
	return createElement(root, v17, children)
end

return RobloxSubscriptionOnboardingSheetView
