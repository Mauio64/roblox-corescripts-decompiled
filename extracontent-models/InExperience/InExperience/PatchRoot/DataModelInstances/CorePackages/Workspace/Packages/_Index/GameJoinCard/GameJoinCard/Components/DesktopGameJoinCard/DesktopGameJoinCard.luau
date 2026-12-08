local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local parent = GameJoinCard.Parent
local React = require(parent.React)
local ReactUtils = require(parent.ReactUtils)
local useComposedRef = ReactUtils.useComposedRef
local Foundation = require(parent.Foundation)

local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Button = Foundation.Button
local Skeleton = Foundation.Skeleton
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius
local getBuilderIconForCurrentPlatform = Foundation.Utility.getBuilderIconForCurrentPlatform
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local ControlState = Foundation.Enums.ControlState

local AnalyticsConstants = require(script.Parent.Parent.Parent.Analytics.AnalyticsConstants)
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues

local SharedFlags = require(parent.SharedFlags)
local FFlagBlockEDPClickthrough = SharedFlags.FFlagBlockEDPClickthrough
local FFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local FFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard
local FFlagJoinabilityCTAContextCopy = SharedFlags.FFlagJoinabilityCTAContextCopy
local FFlagDesktopGameJoinCardGamepadSupport = SharedFlags.FFlagDesktopGameJoinCardGamepadSupport
local FFlagConsoleOpenGameJoinCard = SharedFlags.FFlagConsoleOpenGameJoinCard
local FFlagGameJoinCardContent = SharedFlags.FFlagGameJoinCardContent
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local FFlagSocialPlayIarcRatingLogo_DEV = SharedFlags.FFlagSocialPlayIarcRatingLogo_DEV

local FFlagExperienceGuidelinesRatingDisplayStore = require(parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local useGetMinimizedRatingIcon

if FFlagSocialPlayIarcRatingLogo_DEV and FFlagExperienceGuidelinesRatingDisplayStore then
	local SocialCommon = require(parent.SocialCommon)
	useGetMinimizedRatingIcon = SocialCommon.Hooks.useGetMinimizedRatingIcon
else
	useGetMinimizedRatingIcon = nil
end

local SocialCommon = require(parent.SocialCommon)
local appendIarcRatingIcon = SocialCommon.Components.appendIarcRatingIcon
local useGameJoinCardGamepadNavigation, assignPrimaryFocusRef

if FFlagDesktopGameJoinCardGamepadSupport or FFlagConsoleOpenGameJoinCard then
	local useGameJoinCardGamepadNavigation2 = require(GameJoinCard.Hooks.useGameJoinCardGamepadNavigation)
	useGameJoinCardGamepadNavigation = useGameJoinCardGamepadNavigation2.useGameJoinCardGamepadNavigation
	assignPrimaryFocusRef = useGameJoinCardGamepadNavigation2.assignPrimaryFocusRef
else
	useGameJoinCardGamepadNavigation = nil
	assignPrimaryFocusRef = nil
end

local AgeCheckUpsellCTA = require(script.Parent.Parent.AgeCheckUpsellCTA)
require(GameJoinCard.Components.Actions.Types)
local buildJoinCardActionsComponent = require(GameJoinCard.Components.Actions.buildJoinCardActionsComponent)
local ContextCopyTextKeys = require(GameJoinCard.Components.Actions.ContextCopyTextKeys)
local v = FFlagSocialPlayIarcRatingLogo_DEV and FFlagExperienceGuidelinesRatingDisplayStore and 300 or 260

local function DesktopGameJoinCard(props)
	local v2 = useTokens()
	local v3 = useScaledValue(v)
	local v4 = useLocalization({
		isPlaying = "Feature.Friends.Text.IsPlaying",
		joinButton = "Feature.Profile.Action.JoinGame",
		chat = "Feature.Profile.Action.Chat",
		viewProfile = "Feature.Profile.Action.ViewProfile",
		playTogether = "Feature.GameJoin.Label.PlayTogether",
		playTogetherSoon = "Feature.GameJoin.Label.PlayTogetherSoon",
		differentServer = "Feature.GameJoin.Description.DifferentServer",
		played = "Feature.GameJoin.Label.Played"
	})
	local v5

	if FFlagCoplayHistoryGameJoinCard then
		v5 = useLocalization(ContextCopyTextKeys)
	end

	local layoutOrder = props.layoutOrder
	local playerName = props.playerName
	local experienceName = props.experienceName
	local v6 = nil
	local v7 = nil
	local v8

	if FFlagSocialPlayIarcRatingLogo_DEV then
		local v9 = useGetMinimizedRatingIcon

		if v9 ~= nil then
			local v10

			if props.isOpen then
				v10 = props.universeId
			end

			v6, v7 = v9(v10)
		end

		if props.isConsole then
			v8 = v2.Size.Size_1500
		else
			v8 = v2.Size.Size_1300
		end
	else
		v8 = 0
	end

	local gameIconUrl = props.gameIconUrl
	local isLoading = props.isLoading
	local v9

	if props.isConsole then
		v9 = v2.Size.Size_1500
	else
		v9 = v2.Size.Size_1000
	end

	local name = React.useMemo(function()
		return getBuilderIconForCurrentPlatform()
	end, {})

	local onActivated = React.useCallback(function()
		props.onViewExperienceDetails(viewEDPsourceValues.Thumbnail)
	end, { props })

	local onActivated2 = React.useCallback(function()
		props.onViewExperienceDetails(viewEDPsourceValues.Title)
	end, { props })

	local onActivated3 = React.useCallback(function()
		if props.onViewProfile then
			props.onViewProfile(viewProfileSourceValues.ViewProfileButton)
		end
	end, { props })

	local state, setState = React.useState(false)
	local onStateChanged = React.useCallback(function(p)
		setState(p == ControlState.Hover)
	end, {})
	local text

	if state then
		text = `<u>{v4.viewProfile}</u>`
	else
		text = v4.viewProfile
	end

	local isConsole = FFlagConsoleOpenGameJoinCard and props.isConsole
	local v10

	if FFlagDesktopGameJoinCardGamepadSupport or FFlagConsoleOpenGameJoinCard then
		v10 = useGameJoinCardGamepadNavigation(props.onClose, props.isOpen ~= false)
	end

	local primaryButtonFocusRef

	if not (v10 == nil or not FFlagDesktopGameJoinCardGamepadSupport or props.isConsole) then
		primaryButtonFocusRef = v10.primaryButtonFocusRef
	end

	local rootRef

	if v10 ~= nil then
		local v11

		if props.isConsole then
			v11 = isConsole
		else
			v11 = FFlagDesktopGameJoinCardGamepadSupport
		end

		if v11 then
			rootRef = v10.rootRef
		end
	end

	local ref

	if FFlagDesktopGameJoinCardGamepadSupport or FFlagConsoleOpenGameJoinCard then
		ref = useComposedRef(rootRef, props.focusRootRef)
	end

	local ageCheckRequired = props.ageCheckRequired == true
	local v11 = {}
	local v12 = nil

	if FFlagJoinabilityCTARefactor or FFlagGameJoinCardContent and props.content ~= nil then
		if props.areActionsLoading then
			v11.ActionsLoading = React.createElement(Skeleton, {
				Size = UDim2.new(1, 0, 0, v2.Size.Size_600),
				radius = Radius.Medium,
				LayoutOrder = 1
			})
		else
			local v13

			if primaryButtonFocusRef then
				v13 = assignPrimaryFocusRef(props.actions, primaryButtonFocusRef) or props.actions
			else
				v13 = props.actions
			end

			local v14 = not FFlagCoplayHistoryGameJoinCard
				and {
					playTogether = v4.playTogether,
					playTogetherSoon = v4.playTogetherSoon,
					differentServer = v4.differentServer
				}
				or v5

			local onClose = props.onClose
			local function fn(props2, layoutOrder2)
				local createElement = React.createElement
				local v15 = {
					ref = props2.focusRef,
					text = props2.text,
					onActivated = function()
						props2.onActivated()
					end,
					isLoading = props2.isLoading,
					isDisabled = props2.isDisabled,
					variant = props2.variant,
					size = props2.inputSize,
					width = props2.width,
					tag = "align-x-center fill size-full-0",
					LayoutOrder = layoutOrder2,
					testId = 0
				}
				local testId

				if FFlagLuaAppAddTestIdsForArrow then
					testId = `--game-join-card-action-{props2.id}`
				end

				v15.testId = testId
				return createElement(Button, v15)
			end

			local v15

			if FFlagCoplayHistoryGameJoinCard then
				v15 = props.isCoplayInviteCard
			end

			v11, v12 = buildJoinCardActionsComponent(v13, v14, onClose, fn, v15)
		end
	end

	local v13

	if FFlagJoinabilityCTAContextCopy then
		v13 = not props.isConsole
	else
		v13 = FFlagCoplayHistoryGameJoinCard

		if v13 then
			if props.isCoplayInviteCard == true then
				v13 = not props.isConsole
			else
				v13 = false
			end
		end
	end

	local createElement = React.createElement
	local v14 = {
		Size = UDim2.fromOffset(v3, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = layoutOrder,
		backgroundStyle = 0,
		tag = "col gap-medium padding-large radius-medium stroke-thin stroke-muted",
		ref = 0,
		selectionGroup = 0
	}
	local backgroundStyle

	if FFlagSocialPlayIarcRatingLogo_DEV then
		backgroundStyle = v2.Color.OverMedia.OverMedia_100
	else
		backgroundStyle = v2.Color.OverMedia.OverMedia_300
	end

	v14.backgroundStyle = backgroundStyle

	if rootRef == nil then
		ref = props.focusRootRef
	end

	v14.ref = ref
	v14.selectionGroup = isConsole
		and {
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		}
		or nil

	local createElement2 = React.createElement
	local gameIcon

	if isLoading then
		gameIcon = React.createElement(Skeleton, {
			LayoutOrder = 1,
			Size = UDim2.fromOffset(v9, v9),
			radius = Radius.Small
		})
	else
		local createElement3 = React.createElement
		local v15 = { Size = UDim2.fromOffset(v9, v9), LayoutOrder = 1, ClipsDescendants = true }
		local media

		if FFlagGameJoinCardContent and props.content then
			media = props.content.media
		end

		local createElement4 = React.createElement
		local v16 = {
			Image = gameIconUrl,
			Size = UDim2.fromScale(1, 1),
			ScaleType = Enum.ScaleType.Fit,
			tag = "radius-small",
			onActivated = 0,
			stateLayer = 0
		}

		if FFlagBlockEDPClickthrough or FFlagGameJoinCardContent and props.content ~= nil then
			onActivated = nil
		end

		v16.onActivated = onActivated

		v16.stateLayer = not FFlagBlockEDPClickthrough
			and (not FFlagGameJoinCardContent or props.content == nil)
			and props.onViewExperienceDetails
			and { affordance = StateLayerAffordance.None }
			or nil
		gameIcon = createElement3(View, v15, {
			Media = media,
			Thumbnail = createElement4(Image, v16)
		})
	end

	local createElement3 = React.createElement
	local v15 = {
		tag = "col size-full-0 auto-y gap-xxsmall shrink align-x-left items-start",
		LayoutOrder = 2,
		ZIndex = FFlagSocialPlayIarcRatingLogo_DEV and 2 or nil,
		AutomaticSize = Enum.AutomaticSize.Y
	}

	local createElement4 = React.createElement
	local v16 = {
		tag = "col size-full-0 auto-y shrink align-x-left items-start",
		LayoutOrder = 1,
		AutomaticSize = Enum.AutomaticSize.Y
	}
	local gameTitle

	if isLoading then
		gameTitle = React.createElement(Skeleton, {
			Size = UDim2.new(0.7, 0, 0, v2.Typography.BodyMedium.FontSize),
			radius = Radius.Small,
			LayoutOrder = 1
		})
	else
		local createElement5 = React.createElement

		local v17 = {
			PlayerName = React.createElement(Text, {
				Text = playerName,
				tag = "shrink auto-xy text-body-medium content-default text-no-wrap text-truncate-end text-align-x-left",
				LayoutOrder = 1
			}),
			IsPlaying = 0
		}

		local createElement6 = React.createElement
		local text2

		if FFlagGameJoinCardContent and props.content then
			text2 = props.content.activityText
		elseif FFlagCoplayHistoryGameJoinCard and props.isCoplayInviteCard then
			text2 = v4.played
		else
			text2 = v4.isPlaying
		end

		v17.IsPlaying = createElement6(Text, {
			Text = text2,
			tag = "shrink-0 auto-xy text-body-medium content-default text-align-x-left",
			LayoutOrder = 2
		})
		gameTitle = createElement5(
			View,
			{
				tag = "row auto-y gap-xxsmall size-full-0 align-x-left align-y-center text-body-medium content-default text-align-x-left",
				LayoutOrder = 1
			},
			v17
		)
	end

	local gameName

	if isLoading then
		gameName = React.createElement(Skeleton, {
			Size = UDim2.new(0.5, 0, 0, v2.Typography.TitleMedium.FontSize),
			radius = Radius.Small,
			LayoutOrder = 2
		})
	else
		local createElement5 = React.createElement

		if FFlagBlockEDPClickthrough or FFlagGameJoinCardContent and props.content ~= nil then
			onActivated2 = nil
		end

		gameName = createElement5(View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 2,
			onActivated = onActivated2,
			stateLayer = not FFlagBlockEDPClickthrough and (not FFlagGameJoinCardContent or props.content == nil) and {
				affordance = StateLayerAffordance.None
			} or nil
		}, {
			Label = React.createElement(Text, {
				Text = experienceName,
				tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-split content-emphasis",
				LayoutOrder = FFlagSocialPlayIarcRatingLogo_DEV and 1 or nil
			})
		})
	end

	local v17 = {
		GameInfo = createElement4(View, v16, { GameTitle = gameTitle, GameName = gameName }),
		PlatformName = 0
	}
	local platformName

	if props.isConsole then
		if isLoading then
			platformName = React.createElement(Skeleton, {
				Size = UDim2.new(0.6, 0, 0, v2.Typography.BodySmall.FontSize),
				radius = Radius.Small,
				LayoutOrder = 2
			})
		else
			platformName = React.createElement(View, {
				LayoutOrder = 2,
				tag = "row align-x-left items-center gap-small size-full-0 auto-y",
				onActivated = props.onPlatformProfilePressed,
				selection = props.onPlatformProfilePressed and { Selectable = true } or nil,
				stateLayer = props.onPlatformProfilePressed and {
					affordance = StateLayerAffordance.Background
				} or nil
			}, {
				PlatformLogo = React.createElement(View, { tag = "auto-xy shrink", LayoutOrder = 1 }, {
					LogoImage = React.createElement(Icon, { name = name, size = IconSize.XSmall })
				}),
				PlatformNameLabel = React.createElement(Text, {
					Text = props.consolePlatformLabel,
					tag = "fill shrink auto-y text-body-small content-default text-no-wrap text-truncate-end text-align-x-left",
					LayoutOrder = 2
				})
			})
		end
	end

	v17.PlatformName = platformName
	local v18 = { GameIcon = gameIcon, TextContainer = createElement3(View, v15, v17) }

	if isLoading then
		v6 = nil
	end

	local v19 = {
		GameInfoRow = createElement2(
			View,
			{ tag = "row gap-small items-center size-full-0 auto-y align-x-left", LayoutOrder = 1 },
			appendIarcRatingIcon(v18, v6, v7, v8)
		),
		CtaContext = 0,
		Actions = 0
	}
	local ctaContext

	if v13 and v12 ~= nil then
		local createElement5 = React.createElement

		local v20 = {
			CtaContextTitle = React.createElement(Text, {
				Text = v12.title,
				tag = "auto-xy text-body-medium text-align-x-left content-emphasis",
				LayoutOrder = 1
			}),
			CtaContextSubtitle = 0
		}
		local ctaContextSubtitle

		if v12.subtitle ~= nil then
			ctaContextSubtitle = React.createElement(Text, {
				Text = v12.subtitle,
				tag = "auto-xy text-label-small text-align-x-left content-muted",
				LayoutOrder = 2
			})
		end

		v20.CtaContextSubtitle = ctaContextSubtitle
		ctaContext = createElement5(
			View,
			{ tag = "col align-x-left items-start gap-xxsmall size-full-0 auto-y", LayoutOrder = 2 },
			v20
		)
	end

	v19.CtaContext = ctaContext
	local actions

	if not props.isConsole then
		local createElement5 = React.createElement

		if not FFlagJoinabilityCTARefactor and (not FFlagGameJoinCardContent or props.content == nil) then
			v11 = { JoinButton = 0, ChatButton = 0, ViewProfileButton = 0 }
			local joinButton

			if ageCheckRequired then
				joinButton = React.createElement(AgeCheckUpsellCTA, {
					onUnlockPressed = props.onAgeCheckPressed or function() end,
					LayoutOrder = 1,
					focusRef = primaryButtonFocusRef
				})
			else
				joinButton = React.createElement(Button, {
					ref = primaryButtonFocusRef,
					text = v4.joinButton,
					onActivated = props.onJoin,
					isLoading = isLoading,
					variant = ButtonVariant.Emphasis,
					size = InputSize.Medium,
					tag = "align-x-center fill size-full-0",
					width = UDim.new(1, 0),
					LayoutOrder = 1,
					testId = FFlagLuaAppAddTestIdsForArrow and "--game-join-card-action-JoinExperience" or nil
				})
			end

			v11.JoinButton = joinButton
			local chatButton

			if props.onChat ~= nil then
				chatButton = React.createElement(Button, {
					text = v4.chat,
					onActivated = props.onChat,
					variant = ButtonVariant.Standard,
					size = InputSize.Medium,
					tag = "align-x-center fill size-full-0",
					width = UDim.new(1, 0),
					LayoutOrder = 2
				})
			end

			v11.ChatButton = chatButton
			local viewProfileButton

			if props.onViewProfile ~= nil then
				viewProfileButton = React.createElement(View, {
					Size = UDim2.new(1, 0, 0, v2.Size.Size_600),
					tag = "row align-x-center align-y-center",
					onActivated = onActivated3,
					onStateChanged = onStateChanged,
					stateLayer = { affordance = StateLayerAffordance.None },
					LayoutOrder = 3,
					testId = FFlagLuaAppAddTestIdsForArrow and "--game-join-card-action-ViewProfile" or nil
				}, {
					Label = React.createElement(Text, {
						Text = text,
						RichText = true,
						tag = "auto-xy text-title-medium text-align-x-center content-emphasis"
					})
				})
			end

			v11.ViewProfileButton = viewProfileButton
		end

		actions = createElement5(View, { tag = "col gap-small size-full-0 auto-y", LayoutOrder = 3 }, v11)
	end

	v19.Actions = actions
	local element = createElement(View, v14, v19)

	local createElement5 = React.createElement
	local root = Foundation.Popover.Root
	local v20 = { isOpen = props.isOpen }
	local v21 = {
		Anchor = React.createElement(Foundation.Popover.Anchor, { anchorRef = props.anchorRef }),
		Content = 0
	}

	local createElement6 = React.createElement
	local content = Foundation.Popover.Content
	local v22 = {
		align = Foundation.Enums.PopoverAlign.Center,
		side = 0,
		radius = 0,
		hasArrow = false,
		backgroundStyle = 0,
		onPressedOutside = 0
	}
	local side

	if props.isConsole then
		side = { position = Foundation.Enums.PopoverSide.Bottom, offset = v2.Padding.Small }
	else
		side = Foundation.Enums.PopoverSide.Bottom
	end

	v22.side = side

	v22.radius = Foundation.Enums.Radius.Medium

	v22.backgroundStyle = v2.Color.None
	v22.onPressedOutside = props.onClose
	v21.Content = createElement6(content, v22, { GameJoinCard = element })
	return createElement5(root, v20, v21)
end

return DesktopGameJoinCard
