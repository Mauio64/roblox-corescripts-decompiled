local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local TweenService = game:GetService("TweenService")

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)

local AdMenu = require(InterstitialAdPlayer.Components.AdMenu)
local OverMediaControls = require(InterstitialAdPlayer.Components.OverMediaControls)

local FFlagLuaAppInterstitialAdPlayerR1 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)

local Badge = Foundation.Badge
local Button = Foundation.Button
local Icon = Foundation.Icon
local Image = Foundation.Image
local Text = Foundation.Text
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeVariant = Foundation.Enums.BadgeVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconSize = Foundation.Enums.IconSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local InputSize = Foundation.Enums.InputSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization

local function fadeIn(time, reducedMotion: boolean, p: number)
	local mapped = time:map(function(p2: number)
		if reducedMotion then
			return 1
		end

		return TweenService:GetValue(math.clamp((p2 - p) / 0.4, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
	end)

	return {
		GroupTransparency = mapped:map(function(p2: number)
			return 1 - p2
		end),
		Visible = mapped:map(function(p2: number): boolean
			return p2 > 0
		end)
	}
end

local function EndCard(props)
	local v = useTokens()
	local v2 = useLocalization({
		Ad = "Feature.NativeAds.Label.Ad",
		Play = not FFlagLuaAppInterstitialAdPlayerR1 and "Feature.ExperienceDetails.PlayButtonText.Play" or nil,
		Cta = OverMediaControls.ctaLabelKey(props.ctaButtonType),
		SkipAd = FFlagLuaAppInterstitialAdPlayerR1 and "CoreScripts.Ads.Label.SkipAd" or nil,
		AutoJoin = not FFlagLuaAppInterstitialAdPlayerR1 and props.secondsLeft and {
			"CoreScripts.Ads.Label.InterstitialEndCardAutoJoin",
			RBX_NUMBER = props.secondsLeft
		} or nil
	})

	local v3 = {
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		isFocusable = 0
	}
	local isFocusable

	if FFlagLuaAppInterstitialAdPlayerR1 then
		isFocusable = props.isCovered ~= true
	end

	v3.isFocusable = isFocusable
	local ref = useFocusRoot(v3)

	local reducedMotion = usePreferences().reducedMotion
	local v4 = fadeIn(props.time, reducedMotion, 0)
	local v5

	if not FFlagLuaAppInterstitialAdPlayerR1 then
		v5 = fadeIn(props.time, reducedMotion, 0.4)
	end

	local state, setState = React.useState(false)
	local v6

	if props.advertiserLogo == nil or props.advertiserLogo == "" then
		v6 = false
	else
		v6 = not state
	end

	local autoJoin

	if not (FFlagLuaAppInterstitialAdPlayerR1 or not props.secondsLeft) then
		autoJoin = v2.AutoJoin
	end

	local createElement = React.createElement
	local v7 = {
		testId = "interstitial-ad-player--end-card",
		tag = "size-full",
		backgroundStyle = { Color3 = v.Color.Common.Backdrop.Color3, Transparency = 0.25 },
		ZIndex = 3,
		ref = ref
	}

	local v8 = {
		Back = React.createElement(
			View,
			{ tag = "position-top-left anchor-top-left auto-xy padding-xlarge", ZIndex = 2 },
			{
				Back = React.createElement(OverMediaControls.BackButton, {
					onActivated = props.onBack
				})
			}
		),
		Center = 0,
		Bottom = 0,
		MenuBackdrop = 0
	}

	local createElement2 = React.createElement
	local v9 = {
		tag = "position-center-center anchor-center-center auto-xy",
		GroupTransparency = v4.GroupTransparency,
		Visible = v4.Visible
	}

	local createElement3 = React.createElement
	local v10 = {
		testId = "interstitial-ad-player--end-card-ad",
		tag = "col align-x-center gap-xlarge auto-y",
		Size = UDim2.fromOffset(288, 0)
	}
	local logo

	if v6 then
		logo = React.createElement(Image, {
			LayoutOrder = 1,
			tag = "radius-medium",
			Size = UDim2.fromOffset(56, 56),
			Image = props.advertiserLogo,
			ScaleType = Enum.ScaleType.Fit,
			onLoaded = function(p)
				if p ~= Enum.AssetFetchStatus.Success then
					setState(true)
				end
			end
		})
	end

	local v11 = {
		Logo = logo,
		Name = React.createElement(Text, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y text-heading-small text-truncate-end text-align-x-center content-emphasis",
			Text = props.advertiserName
		}),
		Cta = 0
	}
	local cta

	if props.hasClickThrough then
		cta = React.createElement(Button, {
			LayoutOrder = 3,
			text = v2.Cta,
			variant = ButtonVariant.Standard,
			size = InputSize.Medium,
			onActivated = props.onBuy
		})
	end

	v11.Cta = cta
	v8.Center = createElement2(View, v9, { Column = createElement3(View, v10, v11) })
	local bottom

	if FFlagLuaAppInterstitialAdPlayerR1 then
		bottom = React.createElement(View, {
			testId = "interstitial-ad-player--end-card-bottom",
			tag = "position-bottom-left anchor-bottom-left row flex-x-between align-y-center size-full-0 auto-y",
			padding = {
				bottom = UDim.new(0, v.Padding.XLarge),
				left = UDim.new(0, v.Padding.XLarge),
				right = UDim.new(0, v.Padding.XLarge)
			}
		}, {
			Ad = React.createElement(AdMenu.Menu, {
				LayoutOrder = 1,
				isOpen = props.isMenuOpen == true,
				side = PopoverSide.Top,
				align = PopoverAlign.Start,
				onOpenOverlay = props.onOpenOverlay,
				onClose = props.onCloseOverlay
			}, {
				Badge = React.createElement(
					View,
					{
						testId = "interstitial-ad-player--end-card-ad-badge",
						tag = "row align-y-center gap-xsmall auto-xy padding-x-small padding-y-xxsmall radius-small bg-over-media-0",
						onActivated = props.onToggleMenu
					},
					{
						Label = React.createElement(Text, {
							LayoutOrder = 1,
							tag = "auto-xy text-label-small content-emphasis",
							Text = v2.Ad
						}),
						Info = React.createElement(Icon, {
							LayoutOrder = 2,
							name = "circle-i",
							size = IconSize.XSmall,
							style = v.Color.Content.Emphasis
						})
					}
				)
			}),
			Skip = React.createElement(Button, {
				LayoutOrder = 2,
				testId = "interstitial-ad-player--end-card-skip",
				text = v2.SkipAd,
				variant = ButtonVariant.Emphasis,
				size = InputSize.Medium,
				onActivated = props.onPlay
			})
		})
	else
		local createElement4 = React.createElement
		local v12 = {
			tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y",
			GroupTransparency = v5.GroupTransparency,
			Visible = v5.Visible
		}

		local createElement5 = React.createElement
		local v13 = {
			testId = "interstitial-ad-player--end-card-game",
			tag = "size-full-0 auto-y",
			backgroundStyle = v.Color.Surface.Surface_0,
			padding = {
				top = UDim.new(0, 48),
				bottom = UDim.new(0, v.Padding.XLarge),
				left = UDim.new(0, v.Padding.XLarge),
				right = UDim.new(0, v.Padding.XLarge)
			},
			layout = {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, v.Gap.XLarge)
			}
		}

		local v14 = {
			Scrim = React.createElement("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new(1, 0.2)
			}),
			Ad = React.createElement(View, { LayoutOrder = 1, tag = "row size-full-0 auto-y" }, {
				Badge = React.createElement(Badge, {
					text = v2.Ad,
					variant = BadgeVariant.Standard,
					shape = BadgeShape.Box
				})
			}),
			Game = 0
		}

		local createElement6 = React.createElement

		local children = {
			Icon = React.createElement(Image, {
				LayoutOrder = 1,
				tag = "radius-medium bg-surface-200",
				Size = UDim2.fromOffset(48, 48),
				Image = string.format("rbxthumb://type=GameIcon&id=%d&w=150&h=150", props.universeId)
			}),
			Info = 0,
			Play = 0
		}

		local createElement7 = React.createElement
		local name

		if props.gameName and props.gameName ~= "" then
			name = React.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-title-medium text-truncate-end text-align-x-left content-emphasis",
				Text = props.gameName
			})
		end

		local autoJoin2

		if autoJoin then
			autoJoin2 = React.createElement(Text, {
				LayoutOrder = 2,
				testId = "interstitial-ad-player--end-card-auto-join",
				tag = "size-full-0 auto-y text-body-medium text-truncate-end text-align-x-left content-default",
				Text = autoJoin
			})
		end

		children.Info = createElement7(View, {
			LayoutOrder = 2,
			tag = "col grow gap-xxsmall auto-y"
		}, {
			Name = name,
			AutoJoin = autoJoin2
		})

		children.Play = React.createElement(Button, {
			LayoutOrder = 3,
			text = v2.Play,
			variant = ButtonVariant.Emphasis,
			size = InputSize.Medium,
			onActivated = props.onPlay
		})
		v14.Game = createElement6(
			View,
			{ LayoutOrder = 2, tag = "row align-y-center gap-medium size-full-0 auto-y" },
			children
		)
		bottom = createElement4(View, v12, { Panel = createElement5(View, v13, v14) })
	end

	v8.Bottom = bottom
	local menuBackdrop

	if FFlagLuaAppInterstitialAdPlayerR1 and props.isMenuOpen then
		menuBackdrop = React.createElement(AdMenu.Backdrop, {
			testId = "interstitial-ad-player--end-card-menu-backdrop",
			onClose = props.onCloseOverlay
		})
	end

	v8.MenuBackdrop = menuBackdrop
	return createElement(View, v7, v8)
end

return EndCard
