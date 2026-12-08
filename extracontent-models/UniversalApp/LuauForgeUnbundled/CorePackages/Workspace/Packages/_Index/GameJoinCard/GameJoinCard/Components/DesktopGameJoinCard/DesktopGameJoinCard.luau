local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/React")
local useComposedRef = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/ReactUtils").useComposedRef
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Foundation")

local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Localization").Hooks.useLocalization

local view = Foundation.View
local text = Foundation.Text
local image = Foundation.Image
local icon = Foundation.Icon
local button = Foundation.Button
local skeleton = Foundation.Skeleton
local buttonVariant = Foundation.Enums.ButtonVariant
local iconSize = Foundation.Enums.IconSize
local inputSize = Foundation.Enums.InputSize
local radius = Foundation.Enums.Radius
local getBuilderIconForCurrentPlatform = Foundation.Utility.getBuilderIconForCurrentPlatform
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance
local controlState = Foundation.Enums.ControlState

local AnalyticsConstants = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Analytics/AnalyticsConstants")
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SharedFlags")
local fFlagBlockEDPClickthrough = SharedFlags.FFlagBlockEDPClickthrough
local fFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local fFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard
local fFlagJoinabilityCTAContextCopy = SharedFlags.FFlagJoinabilityCTAContextCopy
local fFlagDesktopGameJoinCardGamepadSupport = SharedFlags.FFlagDesktopGameJoinCardGamepadSupport
local fFlagConsoleOpenGameJoinCard = SharedFlags.FFlagConsoleOpenGameJoinCard
local fFlagGameJoinCardContent = SharedFlags.FFlagGameJoinCardContent
local fFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local fFlagSocialPlayIarcRatingLogo_DEV = SharedFlags.FFlagSocialPlayIarcRatingLogo_DEV

local FFlagExperienceGuidelinesRatingDisplayStore = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/DataHydration/FFlagExperienceGuidelinesRatingDisplayStore")
local useGetMinimizedRatingIcon

if fFlagSocialPlayIarcRatingLogo_DEV and FFlagExperienceGuidelinesRatingDisplayStore then
	useGetMinimizedRatingIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SocialCommon").Hooks.useGetMinimizedRatingIcon
else
	useGetMinimizedRatingIcon = nil
end

local appendIarcRatingIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SocialCommon").Components.appendIarcRatingIcon
local useGameJoinCardGamepadNavigation, assignPrimaryFocusRef

if fFlagDesktopGameJoinCardGamepadSupport or fFlagConsoleOpenGameJoinCard then
	local module6 = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Hooks/useGameJoinCardGamepadNavigation")
	useGameJoinCardGamepadNavigation = module6.useGameJoinCardGamepadNavigation
	assignPrimaryFocusRef = module6.assignPrimaryFocusRef
else
	useGameJoinCardGamepadNavigation = nil
	assignPrimaryFocusRef = nil
end

local module6 = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/AgeCheckUpsellCTA")
require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions/Types")
local buildJoinCardActionsComponent = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions/buildJoinCardActionsComponent")
local ContextCopyTextKeys = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions/ContextCopyTextKeys")
local v5 = fFlagSocialPlayIarcRatingLogo_DEV and FFlagExperienceGuidelinesRatingDisplayStore and 300 or 260

local function DesktopGameJoinCard(props)
	local v6 = useTokens()
	local v7 = useScaledValue(v5)
	local v8 = useLocalization({
		isPlaying = "Feature.Friends.Text.IsPlaying",
		joinButton = "Feature.Profile.Action.JoinGame",
		chat = "Feature.Profile.Action.Chat",
		viewProfile = "Feature.Profile.Action.ViewProfile",
		playTogether = "Feature.GameJoin.Label.PlayTogether",
		playTogetherSoon = "Feature.GameJoin.Label.PlayTogetherSoon",
		differentServer = "Feature.GameJoin.Description.DifferentServer",
		played = "Feature.GameJoin.Label.Played"
	})

	local v9 = if fFlagCoplayHistoryGameJoinCard then useLocalization(ContextCopyTextKeys) else nil

	local layoutOrder = props.layoutOrder
	local playerName = props.playerName
	local experienceName = props.experienceName
	local v10 = nil
	local v11 = nil
	local v12

	if fFlagSocialPlayIarcRatingLogo_DEV then
		local v13 = useGetMinimizedRatingIcon

		if v13 ~= nil then
			local v14 = if props.isOpen then props.universeId else nil
			v10, v11 = v13(v14)
		end

		v12 = if props.isConsole then v6.Size.Size_1500 else v6.Size.Size_1300
	else
		v12 = 0
	end

	local gameIconUrl = props.gameIconUrl
	local isLoading = props.isLoading
	local v13 = if props.isConsole then v6.Size.Size_1500 else v6.Size.Size_1000
	local v14 = React.useMemo(function()
		return getBuilderIconForCurrentPlatform()
	end, {})

	local v15 = React.useCallback(function()
		props.onViewExperienceDetails(viewEDPsourceValues.Thumbnail)
	end, { props })

	local v16 = React.useCallback(function()
		props.onViewExperienceDetails(viewEDPsourceValues.Title)
	end, { props })

	local v17 = React.useCallback(function()
		if props.onViewProfile then
			props.onViewProfile(viewProfileSourceValues.ViewProfileButton)
		end
	end, { props })

	local state, setState = React.useState(false)
	local v18 = React.useCallback(function(p2)
		setState(p2 == controlState.Hover)
	end, {})
	local v19 = if state then `<u>{v8.viewProfile}</u>` else v8.viewProfile

	local isConsole = fFlagConsoleOpenGameJoinCard and props.isConsole
	local v20

	if fFlagDesktopGameJoinCardGamepadSupport or fFlagConsoleOpenGameJoinCard then
		v20 = useGameJoinCardGamepadNavigation(props.onClose, props.isOpen ~= false)
	end

	local primaryButtonFocusRef

	if not (v20 == nil or not fFlagDesktopGameJoinCardGamepadSupport or props.isConsole) then
		primaryButtonFocusRef = v20.primaryButtonFocusRef
	end

	local rootRef

	if v20 ~= nil then
		local v21 = if props.isConsole then isConsole else fFlagDesktopGameJoinCardGamepadSupport

		if v21 then
			rootRef = v20.rootRef
		end
	end

	local v21

	if fFlagDesktopGameJoinCardGamepadSupport or fFlagConsoleOpenGameJoinCard then
		v21 = useComposedRef(rootRef, props.focusRootRef)
	end

	local ageCheckRequired = props.ageCheckRequired == true
	local v22 = {}
	local v23 = nil

	if fFlagJoinabilityCTARefactor or fFlagGameJoinCardContent and props.content ~= nil then
		if props.areActionsLoading then
			v22.ActionsLoading = React.createElement(skeleton, {
				Size = UDim2.new(1, 0, 0, v6.Size.Size_600),
				radius = radius.Medium,
				LayoutOrder = 1
			})
		else
			local v24

			if primaryButtonFocusRef then
				v24 = assignPrimaryFocusRef(props.actions, primaryButtonFocusRef) or props.actions
			else
				v24 = props.actions
			end

			local v26 = not fFlagCoplayHistoryGameJoinCard
				and {
					playTogether = v8.playTogether,
					playTogetherSoon = v8.playTogetherSoon,
					differentServer = v8.differentServer
				}
				or v9

			local onClose = props.onClose
			local function fn(props2, p2)
				local createElement = React.createElement
				local v28 = {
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
					LayoutOrder = p2,
					testId = 0
				}

				local v29 = if fFlagLuaAppAddTestIdsForArrow then `--game-join-card-action-{props2.id}` else nil
				v28.testId = v29
				return createElement(button, v28)
			end

			local v27 = if fFlagCoplayHistoryGameJoinCard then props.isCoplayInviteCard else nil
			v22, v23 = buildJoinCardActionsComponent(v24, v26, onClose, fn, v27)
		end
	end

	local v24

	if fFlagJoinabilityCTAContextCopy then
		v24 = not props.isConsole
	else
		v24 = fFlagCoplayHistoryGameJoinCard

		if v24 then
			v24 = props.isCoplayInviteCard == true and not props.isConsole
		end
	end

	local createElement = React.createElement
	local v26 = {
		Size = UDim2.fromOffset(v7, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = layoutOrder,
		backgroundStyle = 0,
		tag = "col gap-medium padding-large radius-medium stroke-thin stroke-muted",
		ref = 0,
		selectionGroup = 0
	}

	local v27 = if fFlagSocialPlayIarcRatingLogo_DEV then v6.Color.OverMedia.OverMedia_100 else v6.Color.OverMedia.OverMedia_300
	v26.backgroundStyle = v27

	if rootRef == nil then
		v21 = props.focusRootRef
	end

	v26.ref = v21
	v26.selectionGroup = isConsole
		and {
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		}
		or nil

	local createElement2 = React.createElement
	local v33

	if isLoading then
		v33 = React.createElement(skeleton, {
			LayoutOrder = 1,
			Size = UDim2.fromOffset(v13, v13),
			radius = radius.Small
		})
	else
		local createElement3 = React.createElement
		local v35 = {
			Size = UDim2.fromOffset(v13, v13),
			LayoutOrder = 1,
			ClipsDescendants = true
		}

		local v37 = if fFlagGameJoinCardContent and props.content then props.content.media else nil
		local createElement4 = React.createElement
		local v39 = {
			Image = gameIconUrl,
			Size = UDim2.fromScale(1, 1),
			ScaleType = Enum.ScaleType.Fit,
			tag = "radius-small",
			onActivated = 0,
			stateLayer = 0
		}

		if fFlagBlockEDPClickthrough or fFlagGameJoinCardContent and props.content ~= nil then
			v15 = nil
		end

		v39.onActivated = v15

		v39.stateLayer = not fFlagBlockEDPClickthrough
			and (not fFlagGameJoinCardContent or props.content == nil)
			and props.onViewExperienceDetails
			and { affordance = stateLayerAffordance.None }
			or nil
		v33 = createElement3(view, v35, {
			Media = v37,
			Thumbnail = createElement4(image, v39)
		})
	end

	local createElement3 = React.createElement
	local v35 = {
		tag = "col size-full-0 auto-y gap-xxsmall shrink align-x-left items-start",
		LayoutOrder = 2,
		ZIndex = fFlagSocialPlayIarcRatingLogo_DEV and 2 or nil,
		AutomaticSize = Enum.AutomaticSize.Y
	}

	local createElement4 = React.createElement
	local v38 = {
		tag = "col size-full-0 auto-y shrink align-x-left items-start",
		LayoutOrder = 1,
		AutomaticSize = Enum.AutomaticSize.Y
	}
	local v40

	if isLoading then
		v40 = React.createElement(skeleton, {
			Size = UDim2.new(0.7, 0, 0, v6.Typography.BodyMedium.FontSize),
			radius = radius.Small,
			LayoutOrder = 1
		})
	else
		local createElement5 = React.createElement

		local v43 = {
			PlayerName = React.createElement(text, {
				Text = playerName,
				tag = "shrink auto-xy text-body-medium content-default text-no-wrap text-truncate-end text-align-x-left",
				LayoutOrder = 1
			}),
			IsPlaying = 0
		}

		local createElement6 = React.createElement
		local v46

		if fFlagGameJoinCardContent and props.content then
			v46 = props.content.activityText
		elseif fFlagCoplayHistoryGameJoinCard and props.isCoplayInviteCard then
			v46 = v8.played
		else
			v46 = v8.isPlaying
		end

		v43.IsPlaying = createElement6(text, {
			Text = v46,
			tag = "shrink-0 auto-xy text-body-medium content-default text-align-x-left",
			LayoutOrder = 2
		})
		v40 = createElement5(
			view,
			{
				tag = "row auto-y gap-xxsmall size-full-0 align-x-left align-y-center text-body-medium content-default text-align-x-left",
				LayoutOrder = 1
			},
			v43
		)
	end

	local v41

	if isLoading then
		v41 = React.createElement(skeleton, {
			Size = UDim2.new(0.5, 0, 0, v6.Typography.TitleMedium.FontSize),
			radius = radius.Small,
			LayoutOrder = 2
		})
	else
		local createElement5 = React.createElement

		if fFlagBlockEDPClickthrough or fFlagGameJoinCardContent and props.content ~= nil then
			v16 = nil
		end

		v41 = createElement5(view, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 2,
			onActivated = v16,
			stateLayer = not fFlagBlockEDPClickthrough and (not fFlagGameJoinCardContent or props.content == nil) and {
				affordance = stateLayerAffordance.None
			} or nil
		}, {
			Label = React.createElement(text, {
				Text = experienceName,
				tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-split content-emphasis",
				LayoutOrder = fFlagSocialPlayIarcRatingLogo_DEV and 1 or nil
			})
		})
	end

	local v36 = {
		GameInfo = createElement4(view, v38, { GameTitle = v40, GameName = v41 }),
		PlatformName = 0
	}
	local v42

	if props.isConsole then
		if isLoading then
			v42 = React.createElement(skeleton, {
				Size = UDim2.new(0.6, 0, 0, v6.Typography.BodySmall.FontSize),
				radius = radius.Small,
				LayoutOrder = 2
			})
		else
			v42 = React.createElement(view, {
				LayoutOrder = 2,
				tag = "row align-x-left items-center gap-small size-full-0 auto-y",
				onActivated = props.onPlatformProfilePressed,
				selection = props.onPlatformProfilePressed and { Selectable = true } or nil,
				stateLayer = props.onPlatformProfilePressed and {
					affordance = stateLayerAffordance.Background
				} or nil
			}, {
				PlatformLogo = React.createElement(view, {
					tag = "auto-xy shrink",
					LayoutOrder = 1
				}, {
					LogoImage = React.createElement(icon, {
						name = v14,
						size = iconSize.XSmall
					})
				}),
				PlatformNameLabel = React.createElement(text, {
					Text = props.consolePlatformLabel,
					tag = "fill shrink auto-y text-body-small content-default text-no-wrap text-truncate-end text-align-x-left",
					LayoutOrder = 2
				})
			})
		end
	end

	v36.PlatformName = v42
	local v32 = { GameIcon = v33, TextContainer = createElement3(view, v35, v36) }

	if isLoading then
		v10 = nil
	end

	local v28 = {
		GameInfoRow = createElement2(
			view,
			{
				tag = "row gap-small items-center size-full-0 auto-y align-x-left",
				LayoutOrder = 1
			},
			appendIarcRatingIcon(v32, v10, v11, v12)
		),
		CtaContext = 0,
		Actions = 0
	}
	local v43

	if v24 and v23 ~= nil then
		local createElement5 = React.createElement

		local v46 = {
			CtaContextTitle = React.createElement(text, {
				Text = v23.title,
				tag = "auto-xy text-body-medium text-align-x-left content-emphasis",
				LayoutOrder = 1
			}),
			CtaContextSubtitle = 0
		}

		local v47 = if v23.subtitle ~= nil then React.createElement(text, {
			Text = v23.subtitle,
			tag = "auto-xy text-label-small text-align-x-left content-muted",
			LayoutOrder = 2
		}) else nil
		v46.CtaContextSubtitle = v47
		v43 = createElement5(
			view,
			{
				tag = "col align-x-left items-start gap-xxsmall size-full-0 auto-y",
				LayoutOrder = 2
			},
			v46
		)
	end

	v28.CtaContext = v43
	local v44

	if not props.isConsole then
		local createElement5 = React.createElement

		if not fFlagJoinabilityCTARefactor and (not fFlagGameJoinCardContent or props.content == nil) then
			v22 = { JoinButton = 0, ChatButton = 0, ViewProfileButton = 0 }
			local v47

			if ageCheckRequired then
				v47 = React.createElement(module6, {
					onUnlockPressed = props.onAgeCheckPressed or function() end,
					LayoutOrder = 1,
					focusRef = primaryButtonFocusRef
				})
			else
				v47 = React.createElement(button, {
					ref = primaryButtonFocusRef,
					text = v8.joinButton,
					onActivated = props.onJoin,
					isLoading = isLoading,
					variant = buttonVariant.Emphasis,
					size = inputSize.Medium,
					tag = "align-x-center fill size-full-0",
					width = UDim.new(1, 0),
					LayoutOrder = 1,
					testId = fFlagLuaAppAddTestIdsForArrow and "--game-join-card-action-JoinExperience" or nil
				})
			end

			v22.JoinButton = v47

			local v48 = if props.onChat ~= nil then React.createElement(button, {
				text = v8.chat,
				onActivated = props.onChat,
				variant = buttonVariant.Standard,
				size = inputSize.Medium,
				tag = "align-x-center fill size-full-0",
				width = UDim.new(1, 0),
				LayoutOrder = 2
			}) else nil
			v22.ChatButton = v48

			local v49 = if props.onViewProfile ~= nil then React.createElement(view, {
				Size = UDim2.new(1, 0, 0, v6.Size.Size_600),
				tag = "row align-x-center align-y-center",
				onActivated = v17,
				onStateChanged = v18,
				stateLayer = { affordance = stateLayerAffordance.None },
				LayoutOrder = 3,
				testId = fFlagLuaAppAddTestIdsForArrow and "--game-join-card-action-ViewProfile" or nil
			}, {
				Label = React.createElement(text, {
					Text = v19,
					RichText = true,
					tag = "auto-xy text-title-medium text-align-x-center content-emphasis"
				})
			}) else nil
			v22.ViewProfileButton = v49
		end

		v44 = createElement5(view, {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = 3
		}, v22)
	end

	v28.Actions = v44
	local element = createElement(view, v26, v28)

	local createElement5 = React.createElement
	local root = Foundation.Popover.Root
	local v45 = { isOpen = props.isOpen }
	local v46 = {
		Anchor = React.createElement(Foundation.Popover.Anchor, {
			anchorRef = props.anchorRef
		}),
		Content = 0
	}

	local createElement6 = React.createElement
	local content = Foundation.Popover.Content
	local v47 = {
		align = Foundation.Enums.PopoverAlign.Center,
		side = 0,
		radius = 0,
		hasArrow = false,
		backgroundStyle = 0,
		onPressedOutside = 0
	}
	local v48 = if props.isConsole then {
		position = Foundation.Enums.PopoverSide.Bottom,
		offset = v6.Padding.Small
	} else Foundation.Enums.PopoverSide.Bottom
	v47.side = v48

	v47.radius = Foundation.Enums.Radius.Medium

	v47.backgroundStyle = v6.Color.None
	v47.onPressedOutside = props.onClose
	v46.Content = createElement6(content, v47, { GameJoinCard = element })
	return createElement5(root, v45, v46)
end

return DesktopGameJoinCard
