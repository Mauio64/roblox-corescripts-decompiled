local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local VideoPlayer = require(parent.VideoPlayer)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local Responsive = require(parent.Responsive)

require(InterstitialAdPlayer.AdSession)
local EndCard = require(InterstitialAdPlayer.Components.EndCard)
local AdMenu = require(InterstitialAdPlayer.Components.AdMenu)
local OverMediaControls = require(InterstitialAdPlayer.Components.OverMediaControls)
local PlaybackToggleIndicator = require(InterstitialAdPlayer.Components.PlaybackToggleIndicator)
require(InterstitialAdPlayer.PlusUpsell)
local ReportAdDialog = require(InterstitialAdPlayer.Components.ReportAdDialog)
local ReportAdErrorBoundary = require(InterstitialAdPlayer.Components.ReportAdErrorBoundary)
local WhyThisAdDialog = require(InterstitialAdPlayer.Components.WhyThisAdDialog)

local FFlagLuaAppInterstitialAdPlusUpsell = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)

local Badge = Foundation.Badge
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local Progress = Foundation.Progress
local View = Foundation.View
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeVariant = Foundation.Enums.BadgeVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization
local useMostRecentOrDefaultFocusBehavior = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior

local FFlagLuaAppInterstitialAdBadgeAfterFonts = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdBadgeAfterFonts)
local FFlagLuaAppInterstitialAdEndCard = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdPlayerR1 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdVideoUsage = VideoPlayer.FFlagLuaAppInterstitialAdVideoUsage
local FFlagLuaAppStudioPrerollAdSimulation = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)

local vector2 = Vector2.new(320, 320)

local backgroundStyle = { Color3 = Color3.new(0, 0, 0), Transparency = 0 }
local internalVideoUsage

if FFlagLuaAppInterstitialAdVideoUsage then
	internalVideoUsage = Enum.InternalVideoUsage:FromName("InterstitialAd")
else
	internalVideoUsage = nil
end

local ease = { duration = 0.4, easingStyle = Enum.EasingStyle.Sine }
local ease2 = { duration = 0.18, easingStyle = Enum.EasingStyle.Sine }

local selectionGroup = {
	SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
	SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop
}

local function usePlusUpsellReachable(): boolean -- 2 equivalent calls inferred from this helper
	return Responsive.usePreferredInput() ~= Responsive.Input.Directional
end

local function InfoPanel(props)
	local v = useTokens()
	local view = props.view
	local v2 = useLocalization({
		Ad = "Feature.NativeAds.Label.Ad",
		WhyThisAd = not FFlagLuaAppInterstitialAdPlayerR1 and "CoreScripts.Ads.Label.WhyThisAd" or nil,
		ReportAd = not FFlagLuaAppInterstitialAdPlayerR1 and "CoreScripts.Ads.Label.ReportAd" or nil,
		GoAdFree = FFlagLuaAppInterstitialAdPlusUpsell and "CoreScripts.Ads.Action.GoAdFree" or nil,
		SkipAd = "CoreScripts.Ads.Label.SkipAd",
		SkipIn = {
			"CoreScripts.Ads.Label.SkipIn",
			RBX_NUMBER = view.secondsUntilSkip
		},
		SkipToGameIn = FFlagLuaAppInterstitialAdPlayerR1 and {
			"CoreScripts.Ads.Label.SkipToGameIn",
			RBX_NUMBER = view.secondsUntilSkip
		} or nil
	})
	local ref

	if not FFlagLuaAppInterstitialAdPlayerR1 then
		ref = useFocusRoot({
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
			isAutoFocusRoot = true,
			isFocusable = view.overlay == "Menu"
		})
	end

	local items = not FFlagLuaAppInterstitialAdPlayerR1 and {
		{ id = "WhyThisAd", icon = "circle-i", text = v2.WhyThisAd },
		{ id = "ReportAd", icon = "flag", text = v2.ReportAd }
	} or nil
	local v3

	if FFlagLuaAppInterstitialAdPlusUpsell then
		v3 = usePlusUpsellReachable() -- inferred equivalent call
	end

	local v4 = nil

	if FFlagLuaAppInterstitialAdPlayerR1 then
		v4 = FFlagLuaAppInterstitialAdPlusUpsell
			and view.offersPlusUpsell
			and v3
			and { id = "GoAdFree", icon = "roblox-plus", text = v2.GoAdFree }
			or nil
	elseif items and FFlagLuaAppInterstitialAdPlusUpsell and view.offersPlusUpsell and v3 then
		table.insert(items, 1, { id = "GoAdFree", icon = "roblox-plus", text = v2.GoAdFree })
	end

	local createElement = React.createElement
	local v5 = {
		tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y",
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
			Padding = UDim.new(0, v.Gap.Small)
		},
		ZIndex = 2
	}

	local children = {
		Scrim = React.createElement("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new(1, 0.1)
		}),
		Top = 0,
		ProgressRow = 0,
		Actions = 0
	}

	local createElement2 = React.createElement

	local createElement3 = React.createElement
	local ad

	if not (FFlagLuaAppInterstitialAdBadgeAfterFonts and not props.controlsVisible) then
		ad = React.createElement(Badge, {
			text = v2.Ad,
			variant = BadgeVariant.Standard,
			shape = BadgeShape.Box
		})
	end

	local children2 = {
		Information = createElement3(View, {
			LayoutOrder = 1,
			tag = "row align-y-center grow gap-small auto-y"
		}, {
			Ad = ad
		}),
		ActionRail = 0
	}

	local createElement4 = React.createElement

	local v6 = {
		Mute = React.createElement(IconButton, {
			LayoutOrder = 1,
			testId = "interstitial-ad-player--mute",
			icon = view.muted and "speaker-slash" or "speaker",
			size = InputSize.Large,
			onActivated = props.onToggleMute
		}),
		More = 0
	}
	local more

	if FFlagLuaAppInterstitialAdPlayerR1 then
		more = React.createElement(AdMenu.Menu, {
			LayoutOrder = 2,
			isOpen = view.overlay == "Menu",
			side = PopoverSide.Left,
			align = PopoverAlign.End,
			onOpenOverlay = props.onOpenOverlay,
			onClose = props.onCloseOverlay,
			leadingItems = v4 and { v4 } or nil,
			onLeadingItemActivated = FFlagLuaAppInterstitialAdPlusUpsell and function(p: string)
				if p == "GoAdFree" and props.onOpenPlusUpsell then
					props.onOpenPlusUpsell("menu")
				end
			end or nil
		}, {
			Button = React.createElement(IconButton, {
				testId = "interstitial-ad-player--more",
				icon = "three-dots-vertical",
				size = InputSize.Large,
				onActivated = props.onToggleMenu
			})
		})
	else
		more = React.createElement(Menu, {
			LayoutOrder = 2,
			ref = ref,
			selectionGroup = selectionGroup,
			isOpen = view.overlay == "Menu",
			items = items,
			size = InputSize.Large,
			side = PopoverSide.Left,
			align = PopoverAlign.End,
			onPressedOutside = props.onCloseOverlay,
			onActivated = function(p)
				if p == "WhyThisAd" or p == "ReportAd" then
					props.onOpenOverlay(p)
				elseif FFlagLuaAppInterstitialAdPlusUpsell and p == "GoAdFree" and props.onOpenPlusUpsell then
					props.onOpenPlusUpsell("menu")
				end
			end
		}, {
			Button = React.createElement(IconButton, {
				testId = "interstitial-ad-player--more",
				icon = "three-dots-vertical",
				size = InputSize.Large,
				onActivated = props.onToggleMenu
			})
		})
	end

	v6.More = more
	children2.ActionRail = createElement4(View, { LayoutOrder = 2, tag = "col auto-xy" }, v6)
	children.Top = createElement2(
		View,
		{ LayoutOrder = 1, tag = "row align-y-bottom gap-large size-full-0 auto-y" },
		children2
	)

	children.ProgressRow = React.createElement(View, {
		LayoutOrder = 2,
		tag = "row align-y-center size-full-400"
	}, {
		Progress = React.createElement(Progress, {
			shape = ProgressShape.Bar,
			size = ProgressSize.Small,
			width = UDim.new(1, 0),
			value = props.progress:map(function(p: number)
				return p * 100
			end)
		})
	})

	local createElement5 = React.createElement
	local v7 = {
		LayoutOrder = 3,
		tag = {
			["row flex-x-between align-y-center size-full-0 auto-y"] = view.hasClickThrough,
			["row align-x-right align-y-center size-full-0 auto-y"] = not view.hasClickThrough
		}
	}
	local clickOut

	if view.hasClickThrough then
		clickOut = React.createElement(OverMediaControls.ClickOutButton, {
			logo = props.advertiserLogo,
			ctaButtonType = props.ctaButtonType,
			onActivated = props.onClickOut
		})
	end

	local skip

	if view.isSkippable then
		local createElement6 = React.createElement
		local skipButton = OverMediaControls.SkipButton
		local text

		if FFlagLuaAppInterstitialAdPlayerR1 then
			text = if view.canSkip then v2.SkipAd else v2.SkipToGameIn
		else
			text = if view.canSkip then v2.SkipAd else v2.SkipIn
		end

		skip = createElement6(skipButton, {
			text = text,
			isDisabled = not view.canSkip,
			onActivated = props.onSkip
		})
	end

	children.Actions = createElement5(View, v7, { ClickOut = clickOut, Skip = skip })
	return createElement(View, v5, children)
end

local function ReportAdFocusRoot(p)
	local v = useTokens()
	local ref = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true
	})

	return React.createElement(View, {
		testId = "interstitial-ad-player--report-ad",
		tag = "size-full",
		ZIndex = 5,
		backgroundStyle = v.Color.Common.Backdrop,
		onActivated = function() end,
		stateLayer = { affordance = StateLayerAffordance.None },
		selection = { Selectable = false },
		ref = ref
	}, p.children)
end

local function InterstitialAdPlayerView(props)
	local view = props.view
	local video = props.video

	local v = {
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isAutoFocusRoot = true,
		isFocusable = 0,
		shouldRestoreFocus = false
	}
	local isFocusable

	if FFlagLuaAppInterstitialAdEndCard then
		if view.overlay == nil or view.overlay == "Browser" then
			isFocusable = not view.showsEndCard
		else
			isFocusable = false
		end
	else
		isFocusable = view.overlay == nil or view.overlay == "Browser"
	end

	v.isFocusable = isFocusable
	local ref, ref2 = useMostRecentOrDefaultFocusBehavior((useFocusRoot(v)))
	local v2

	if FFlagLuaAppInterstitialAdPlusUpsell then
		v2 = usePlusUpsellReachable() -- inferred equivalent call
	end

	local goAdFree

	if FFlagLuaAppInterstitialAdPlusUpsell then
		goAdFree = useLocalization({ GoAdFree = "CoreScripts.Ads.Action.GoAdFree" }).GoAdFree
	end

	local v3

	if FFlagLuaAppInterstitialAdPlusUpsell then
		if view.showsPlusUpsellChip == true then
			v3 = v2 == true
		else
			v3 = false
		end
	else
		v3 = nil
	end

	if FFlagLuaAppInterstitialAdPlusUpsell then
		React.useEffect(function()
			if v3 and props.onPlusUpsellChipShown then
				props.onPlusUpsellChipShown()
			end
		end, { v3, props.onPlusUpsellChipShown })
	end

	local createElement = React.createElement
	local v4 = {
		tag = "size-full",
		ZIndex = 2,
		Visible = props.controlsVisible,
		ref = ref2,
		selectionGroup = selectionGroup
	}

	local v5 = {
		TapToPause = React.createElement(View, {
			ref = ref,
			testId = "interstitial-ad-player--tap",
			tag = "size-full",
			ZIndex = 1,
			onActivated = props.onTogglePause,
			stateLayer = { affordance = StateLayerAffordance.None }
		}),
		PlaybackToggle = React.createElement(PlaybackToggleIndicator, {
			isPlaying = not view.userPaused,
			toggleCount = view.toggleCount
		}),
		JoiningServer = React.createElement(
			OverMediaControls.Fade,
			{
				tag = "position-top-center anchor-top-center size-full-0 auto-y",
				visible = view.showsJoiningServer,
				ease = ease
			},
			{
				JoiningServer = React.createElement(OverMediaControls.JoiningServer)
			}
		),
		TopLeft = 0,
		TopRight = 0,
		Info = 0,
		MenuBackdrop = 0
	}
	local topLeft

	if FFlagLuaAppInterstitialAdPlayerR1 then
		topLeft = React.createElement(View, {
			tag = "position-top-left anchor-top-left auto-xy",
			ZIndex = 3
		}, {
			Fade = React.createElement(OverMediaControls.Fade, {
				tag = "auto-xy padding-xlarge",
				visible = view.showsBackButton == true,
				ease = ease2
			}, {
				Back = React.createElement(OverMediaControls.BackButton, {
					onActivated = props.onBack
				})
			})
		})
	else
		topLeft = React.createElement(OverMediaControls.Fade, {
			tag = "position-top-left anchor-top-left auto-xy padding-xlarge",
			visible = view.userPaused and view.isActive,
			ease = ease2
		}, {
			Back = React.createElement(OverMediaControls.BackButton, { onActivated = props.onBack })
		})
	end

	v5.TopLeft = topLeft
	local topRight

	if FFlagLuaAppInterstitialAdPlusUpsell and props.onOpenPlusUpsell then
		topRight = React.createElement(OverMediaControls.Fade, {
			tag = "position-top-right anchor-top-right auto-xy padding-xlarge",
			visible = v3 == true,
			ease = ease
		}, {
			Chip = React.createElement(OverMediaControls.PlusUpsellChip, {
				text = goAdFree,
				onActivated = function()
					props.onOpenPlusUpsell("chip")
				end
			})
		})
	end

	v5.TopRight = topRight
	local info

	if view.isActive then
		info = React.createElement(InfoPanel, props)
	end

	v5.Info = info
	local menuBackdrop

	if FFlagLuaAppInterstitialAdPlayerR1 then
		if view.overlay == "Menu" then
			menuBackdrop = React.createElement(AdMenu.Backdrop, {
				testId = "interstitial-ad-player--menu-backdrop",
				onClose = props.onCloseOverlay
			})
		end
	elseif view.overlay == "Menu" then
		menuBackdrop = React.createElement(View, {
			testId = "interstitial-ad-player--menu-backdrop",
			tag = "size-full",
			ZIndex = 4,
			onActivated = props.onCloseOverlay,
			stateLayer = { affordance = StateLayerAffordance.None },
			selection = { Selectable = false }
		})
	end

	v5.MenuBackdrop = menuBackdrop
	local element = createElement(View, v4, v5)

	local videoSize = props.videoSize
	local v6

	if videoSize == nil or not (videoSize.X >= vector2.X) then
		v6 = false
	else
		v6 = videoSize.Y >= vector2.Y
	end

	local createElement2 = React.createElement
	local v7 = { tag = "size-full", onAbsoluteSizeChanged = props.onScreenSize }

	local createElement3 = React.createElement

	local v8 = {
		VideoBounds = React.createElement(View, {
			tag = "position-center-center anchor-center-center size-full",
			aspectRatio = {
				AspectRatio = props.videoAspect,
				AspectType = Enum.AspectType.FitWithinMaxSize
			},
			onAbsoluteSizeChanged = props.onVideoSize
		}, {
			Video = React.createElement(video.Component, {
				video = video.content,
				shouldStartPlayback = video.shouldPlay,
				loadImmediately = true,
				preservePlaybackPosition = true,
				showVideoWhenPaused = true,
				muted = video.muted,
				looped = false,
				internalVideoUsage = internalVideoUsage,
				videoPlaybackStateRef = video.playbackStateRef,
				Size = UDim2.fromScale(1, 1),
				ScaleType = Enum.ScaleType.Fit,
				onLoadingStateChanged = video.onLoadingStateChanged,
				onVideoEnded = video.onVideoEnded,
				onAspectRatioChanged = video.onAspectRatioChanged
			})
		}),
		Controls = 0
	}

	local createElement4 = React.createElement
	local size

	if v6 and videoSize then
		size = UDim2.fromOffset(videoSize.X, videoSize.Y)
	else
		size = UDim2.fromScale(1, 1)
	end

	v8.Controls = createElement4(
		View,
		{ tag = "position-center-center anchor-center-center", Size = size, ZIndex = 2 },
		{ Controls = element }
	)
	local children = {
		Screen = createElement3(View, { tag = "size-full", backgroundStyle = backgroundStyle }, v8),
		EndCard = 0,
		WhyThisAd = 0,
		ReportAd = 0,
		EnterFade = 0
	}
	local endCard

	if FFlagLuaAppInterstitialAdEndCard and view.showsEndCard then
		local createElement5 = React.createElement
		local size2

		if v6 and videoSize then
			size2 = UDim2.fromOffset(videoSize.X, videoSize.Y)
		else
			size2 = UDim2.fromScale(1, 1)
		end

		local createElement6 = React.createElement
		local v9 = {
			advertiserName = props.advertiserName,
			advertiserLogo = props.advertiserLogo,
			ctaButtonType = props.ctaButtonType,
			hasClickThrough = view.hasClickThrough,
			universeId = 0,
			gameName = 0,
			secondsLeft = 0,
			time = 0,
			onBuy = 0,
			onPlay = 0,
			onBack = 0,
			isMenuOpen = 0,
			isCovered = 0,
			onToggleMenu = 0,
			onOpenOverlay = 0,
			onCloseOverlay = 0
		}
		local universeId

		if not FFlagLuaAppInterstitialAdPlayerR1 then
			universeId = props.universeId
		end

		v9.universeId = universeId
		local gameName

		if not FFlagLuaAppInterstitialAdPlayerR1 then
			gameName = props.gameName
		end

		v9.gameName = gameName
		local secondsLeft

		if not FFlagLuaAppInterstitialAdPlayerR1 then
			secondsLeft = view.endCardSecondsLeft
		end

		v9.secondsLeft = secondsLeft
		v9.time = props.endCardTime
		v9.onBuy = props.onClickOut
		v9.onPlay = props.onEndCardPlay
		v9.onBack = props.onBack
		local isMenuOpen

		if FFlagLuaAppInterstitialAdPlayerR1 then
			isMenuOpen = view.overlay == "Menu"
		end

		v9.isMenuOpen = isMenuOpen
		local isCovered

		if FFlagLuaAppInterstitialAdPlayerR1 then
			if view.overlay == nil then
				isCovered = false
			else
				isCovered = view.overlay ~= "Browser"
			end
		end

		v9.isCovered = isCovered
		local onToggleMenu

		if FFlagLuaAppInterstitialAdPlayerR1 then
			onToggleMenu = props.onToggleMenu
		end

		v9.onToggleMenu = onToggleMenu
		local onOpenOverlay

		if FFlagLuaAppInterstitialAdPlayerR1 then
			onOpenOverlay = props.onOpenOverlay
		end

		v9.onOpenOverlay = onOpenOverlay
		local onCloseOverlay

		if FFlagLuaAppInterstitialAdPlayerR1 then
			onCloseOverlay = props.onCloseOverlay
		end

		v9.onCloseOverlay = onCloseOverlay
		endCard = createElement5(
			View,
			{ tag = "position-center-center anchor-center-center", Size = size2, ZIndex = 3 },
			{ Card = createElement6(EndCard, v9) }
		)
	end

	children.EndCard = endCard
	local whyThisAd

	if view.overlay == "WhyThisAd" then
		whyThisAd = React.createElement(WhyThisAdDialog, {
			advertiserName = props.advertiserName,
			payerName = props.payerName,
			learnMoreUrl = props.learnMoreUrl,
			onLearnMore = props.onOpenExternally,
			onClose = props.onCloseOverlay
		})
	end

	children.WhyThisAd = whyThisAd
	local reportAd

	if view.overlay == "ReportAd" then
		local createElement5 = React.createElement
		local v9 = { onError = props.onCloseOverlay }
		local createElement6 = React.createElement
		local createElement7 = React.createElement
		local v10 = {
			illegalContentReportingUrl = props.illegalContentReportingUrl,
			reportAbuse = props.reportAbuse,
			reportAnalytics = 0,
			onOpenExternally = 0,
			onClose = 0
		}
		local reportAnalytics

		if FFlagLuaAppStudioPrerollAdSimulation then
			reportAnalytics = props.reportAnalytics
		end

		v10.reportAnalytics = reportAnalytics
		v10.onOpenExternally = props.onOpenExternally
		v10.onClose = props.onCloseOverlay
		reportAd = createElement5(ReportAdErrorBoundary, v9, {
			Root = createElement6(ReportAdFocusRoot, nil, {
				Dialog = createElement7(ReportAdDialog, v10)
			})
		})
	end

	children.ReportAd = reportAd

	children.EnterFade = React.createElement(View, {
		tag = "size-full",
		backgroundStyle = props.enterFade:map(function(p: number)
			return {
				Color3 = backgroundStyle.Color3,
				Transparency = 1 - p
			}
		end),
		ZIndex = 10
	})
	return createElement2(View, v7, children)
end

return InterstitialAdPlayerView
