local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local VideoPlayer = require(parent.VideoPlayer)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)

require(InterstitialAdPlayer.AdSession)
local OverMediaControls = require(InterstitialAdPlayer.Components.OverMediaControls)
local PlaybackToggleIndicator = require(InterstitialAdPlayer.Components.PlaybackToggleIndicator)
local ReportAdDialog = require(InterstitialAdPlayer.Components.ReportAdDialog)
local ReportAdErrorBoundary = require(InterstitialAdPlayer.Components.ReportAdErrorBoundary)
local WhyThisAdDialog = require(InterstitialAdPlayer.Components.WhyThisAdDialog)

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

local FFlagLuaAppInterstitialAdVideoUsage = VideoPlayer.FFlagLuaAppInterstitialAdVideoUsage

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

local function InfoPanel(props)
	local v = useTokens()
	local view = props.view
	local v2 = useLocalization({
		Ad = "Feature.NativeAds.Label.Ad",
		WhyThisAd = "CoreScripts.Ads.Label.WhyThisAd",
		ReportAd = "CoreScripts.Ads.Label.ReportAd",
		SkipAd = "CoreScripts.Ads.Label.SkipAd",
		SkipIn = {
			"CoreScripts.Ads.Label.SkipIn",
			RBX_NUMBER = view.secondsUntilSkip
		}
	})

	local ref = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isAutoFocusRoot = true,
		isFocusable = view.overlay == "Menu"
	})

	local items = {
		{ id = "WhyThisAd", icon = "circle-i", text = v2.WhyThisAd },
		{ id = "ReportAd", icon = "flag", text = v2.ReportAd }
	}

	local createElement = React.createElement
	local v3 = {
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

	local v4 = {
		Scrim = React.createElement("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new(1, 0.1)
		}),
		Top = React.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-y-bottom gap-large size-full-0 auto-y"
		}, {
			Information = React.createElement(
				View,
				{ LayoutOrder = 1, tag = "row align-y-center grow gap-small auto-y" },
				{
					Ad = React.createElement(Badge, {
						text = v2.Ad,
						variant = BadgeVariant.Standard,
						shape = BadgeShape.Box
					})
				}
			),
			ActionRail = React.createElement(View, { LayoutOrder = 2, tag = "col auto-xy" }, {
				Mute = React.createElement(IconButton, {
					LayoutOrder = 1,
					testId = "interstitial-ad-player--mute",
					icon = view.muted and "speaker-slash" or "speaker",
					size = InputSize.Large,
					onActivated = props.onToggleMute
				}),
				More = React.createElement(Menu, {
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
			})
		}),
		ProgressRow = React.createElement(View, {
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
		}),
		Actions = 0
	}

	local createElement2 = React.createElement
	local v5 = {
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
		local createElement3 = React.createElement
		local skipButton = OverMediaControls.SkipButton
		local text = if view.canSkip then v2.SkipAd else v2.SkipIn
		skip = createElement3(skipButton, {
			text = text,
			isDisabled = not view.canSkip,
			onActivated = props.onSkip
		})
	end

	v4.Actions = createElement2(View, v5, { ClickOut = clickOut, Skip = skip })
	return createElement(View, v3, v4)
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

	local ref, ref2 = useMostRecentOrDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isAutoFocusRoot = true,
		isFocusable = view.overlay == nil or view.overlay == "Browser",
		shouldRestoreFocus = false
	})))

	local createElement = React.createElement
	local v = {
		tag = "size-full",
		ZIndex = 2,
		Visible = props.controlsVisible,
		ref = ref2,
		selectionGroup = selectionGroup
	}

	local v2 = {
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
		TopLeft = React.createElement(OverMediaControls.Fade, {
			tag = "position-top-left anchor-top-left auto-xy padding-xlarge",
			visible = view.userPaused and view.isActive,
			ease = ease2
		}, {
			Back = React.createElement(OverMediaControls.BackButton, { onActivated = props.onBack })
		}),
		Info = 0,
		MenuBackdrop = 0
	}
	local info

	if view.isActive then
		info = React.createElement(InfoPanel, props)
	end

	v2.Info = info
	local menuBackdrop

	if view.overlay == "Menu" then
		menuBackdrop = React.createElement(View, {
			testId = "interstitial-ad-player--menu-backdrop",
			tag = "size-full",
			ZIndex = 4,
			onActivated = props.onCloseOverlay,
			stateLayer = { affordance = StateLayerAffordance.None },
			selection = { Selectable = false }
		})
	end

	v2.MenuBackdrop = menuBackdrop
	local element = createElement(View, v, v2)

	local videoSize = props.videoSize
	local v3

	if videoSize == nil or not (videoSize.X >= vector2.X) then
		v3 = false
	else
		v3 = videoSize.Y >= vector2.Y
	end

	local createElement2 = React.createElement
	local v4 = { tag = "size-full", onAbsoluteSizeChanged = props.onScreenSize }

	local createElement3 = React.createElement

	local v5 = {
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

	if v3 and videoSize then
		size = UDim2.fromOffset(videoSize.X, videoSize.Y)
	else
		size = UDim2.fromScale(1, 1)
	end

	v5.Controls = createElement4(
		View,
		{ tag = "position-center-center anchor-center-center", Size = size, ZIndex = 2 },
		{ Controls = element }
	)
	local children = {
		Screen = createElement3(View, { tag = "size-full", backgroundStyle = backgroundStyle }, v5),
		WhyThisAd = 0,
		ReportAd = 0,
		EnterFade = 0
	}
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
		reportAd = React.createElement(ReportAdErrorBoundary, { onError = props.onCloseOverlay }, {
			Root = React.createElement(ReportAdFocusRoot, nil, {
				Dialog = React.createElement(ReportAdDialog, {
					illegalContentReportingUrl = props.illegalContentReportingUrl,
					reportAbuse = props.reportAbuse,
					onOpenExternally = props.onOpenExternally,
					onClose = props.onCloseOverlay
				})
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
	return createElement2(View, v4, children)
end

return InterstitialAdPlayerView
