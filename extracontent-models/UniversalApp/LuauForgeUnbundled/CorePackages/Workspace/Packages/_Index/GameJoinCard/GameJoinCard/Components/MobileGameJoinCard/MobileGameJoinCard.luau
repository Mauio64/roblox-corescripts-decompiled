local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Foundation")
local UserTile = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/UserTile")
local userTile = UserTile.UserTile
local layoutMode = UserTile.LayoutMode

local overlayProvider = Foundation.OverlayProvider
local sheet = Foundation.Sheet
local view = Foundation.View
local text = Foundation.Text
local button = Foundation.Button
local buttonVariant = Foundation.Enums.ButtonVariant
local inputSize = Foundation.Enums.InputSize

local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Localization").Hooks.useLocalization

local image = Foundation.Image
local skeleton = Foundation.Skeleton
local useTokens = Foundation.Hooks.useTokens
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance

local GuiService = game:GetService("GuiService")

local AnalyticsConstants = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Analytics/AnalyticsConstants")
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local ctaType = AnalyticsConstants.CtaType
local useJoinCardCtaLoadTime = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Analytics/useJoinCardCtaLoadTime")

require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/VideoUtils")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SharedFlags")
local fFlagMobileGameJoinCardGamepadSupport = SharedFlags.FFlagMobileGameJoinCardGamepadSupport
local fFlagGameJoinCardOptionalActions = SharedFlags.FFlagGameJoinCardOptionalActions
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

local function readMinimizedRatingIcon(p2)
	local v5 = useGetMinimizedRatingIcon

	if v5 == nil then
		return nil, nil
	end

	return v5(p2)
end

local useGameJoinCardGamepadNavigation, assignPrimaryFocusRef

if fFlagMobileGameJoinCardGamepadSupport then
	local module8 = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Hooks/useGameJoinCardGamepadNavigation")
	useGameJoinCardGamepadNavigation = module8.useGameJoinCardGamepadNavigation
	assignPrimaryFocusRef = module8.assignPrimaryFocusRef
else
	useGameJoinCardGamepadNavigation = nil
	assignPrimaryFocusRef = nil
end

local module8 = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/AgeCheckUpsellCTA")
local JoinCardBannerVideoContainer = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/MobileGameJoinCard/JoinCardBannerVideo/JoinCardBannerVideoContainer")
local GameJoinCardTTI = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Telemetry/GameJoinCardTTI")
local FFlagMobileGameJoinCardThumbnail = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagMobileGameJoinCardThumbnail")
local defineFastFlag = game:DefineFastFlag("MobileGameJoinCardHideUserAvatar", false)

local defineFastFlag2 = game:DefineFastFlag("MobileGameJoinCardShowExperienceNameOnly", false)
local FFlagMobileGameJoinCardEDPFromTitle = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagMobileGameJoinCardEDPFromTitle")
local FFlagMobileGameJoinCardTrapGamepadFocus = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagMobileGameJoinCardTrapGamepadFocus")

local v5 = FFlagMobileGameJoinCardTrapGamepadFocus
	and {
		SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
		SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
		SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
		SelectionBehaviorRight = Enum.SelectionBehavior.Stop
	}
	or nil
local v6 = FFlagMobileGameJoinCardTrapGamepadFocus and "mobile-game-join-card-selection" or nil
local FFlagMobileGameJoinCardEDPFromThumbnail = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagMobileGameJoinCardEDPFromThumbnail")
local fFlagMobileGameJoinCardVideo = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SharedFlags").FFlagMobileGameJoinCardVideo
local defineFastFlag3 = game:DefineFastFlag("MobileGameCardDontShowChatWith", false)
local fFlagJoinabilityCTARefactor = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SharedFlags").FFlagJoinabilityCTARefactor
local fFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard
local fFlagJoinabilityCTAContextCopy = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SharedFlags").FFlagJoinabilityCTAContextCopy
require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions/Types")
local buildJoinCardActionsComponent = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions/buildJoinCardActionsComponent")
local ContextCopyTextKeys = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions/ContextCopyTextKeys")
local userCtaAction = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/UserCtaCommon").Enums.UserCtaAction

local function MobileGameJoinCard(props)
	local v7 = useTokens()
	local v8, v9

	if fFlagSocialPlayIarcRatingLogo_DEV then
		local universeId = props.universeId
		local v10 = useGetMinimizedRatingIcon

		if v10 ~= nil then
			v8, v9 = v10(universeId)
		end
	end

	local state, setState = React.useState(false)
	local state2, setState2

	if FFlagMobileGameJoinCardThumbnail then
		state2, setState2 = React.useState(false)
	else
		setState2 = nil
	end

	local state3, setState3 = React.useState(nil)

	local v10 = Foundation.Hooks.useOverlay()
	local v11 = not v10 or v10.AbsoluteSize.X > v10.AbsoluteSize.Y
	local v13 = GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small or not not v11
	local thumbnailImageUrl = props.thumbnailImageUrl
	local content = if fFlagGameJoinCardContent then props.content else nil
	local v14

	if fFlagMobileGameJoinCardGamepadSupport then
		v14 = useGameJoinCardGamepadNavigation(props.onClose, props.isNavigationFocused ~= false)
	end

	local rootRef = if v14 then v14.rootRef else nil
	local primaryButtonFocusRef = if v14 then v14.primaryButtonFocusRef else nil

	local useCallback = React.useCallback
	local function fn(p2)
		if p2 == Enum.AssetFetchStatus.Success then
			setState(true)

			if content ~= nil or fFlagGameJoinCardOptionalActions and props.disableAppTelemetry then
				return
			end

			GameJoinCardTTI.trackBannerLoaded()
		end
	end

	local v16 = content ~= nil
	local v17 = if fFlagGameJoinCardOptionalActions then props.disableAppTelemetry else nil
	local v18 = useCallback(fn, { v16, v17 })
	local v19

	if FFlagMobileGameJoinCardThumbnail then
		v19 = React.useCallback(function(p2)
			if p2 == Enum.AssetFetchStatus.Success then
				setState2(true)
			end
		end, {})
	end

	local v20 = FFlagMobileGameJoinCardThumbnail

	if v20 then
		v20 = not (thumbnailImageUrl == nil) and not state
	end

	local v21 = content == nil and (if FFlagMobileGameJoinCardThumbnail then not (state or state2) else not state)

	if content ~= nil or v21 then
		v8 = nil
	end

	local useEffect = React.useEffect
	local function fn2()
		if content ~= nil or fFlagGameJoinCardOptionalActions and props.disableAppTelemetry then
			return
		end

		GameJoinCardTTI.trackCardMounted()
	end

	local v23 = content ~= nil
	local v24 = if fFlagGameJoinCardOptionalActions then props.disableAppTelemetry else nil
	useEffect(fn2, { v23, v24 })

	local v25 = React.useCallback(function()
		if fFlagGameJoinCardOptionalActions and props.onViewProfile == nil then
			return
		end

		props.onViewProfile(viewProfileSourceValues.UserTile)
	end, { props })

	local v26 = React.useCallback(function()
		if fFlagGameJoinCardOptionalActions and props.onViewProfile == nil then
			return
		end

		props.onViewProfile(viewProfileSourceValues.ViewProfileButton)
	end, { props })
	local v27

	if FFlagMobileGameJoinCardEDPFromThumbnail then
		v27 = React.useCallback(function()
			if fFlagGameJoinCardOptionalActions and props.onViewExperienceDetails == nil then
				return
			end

			props.onViewExperienceDetails(viewEDPsourceValues.Thumbnail)
		end, { props.onViewExperienceDetails })
	end

	local v28

	if FFlagMobileGameJoinCardEDPFromTitle then
		v28 = React.useCallback(function()
			if fFlagGameJoinCardOptionalActions and props.onViewExperienceDetails == nil then
				return
			end

			props.onViewExperienceDetails(viewEDPsourceValues.Title)
		end, { props.onViewExperienceDetails })
	end

	local v29 = v7.Typography.TitleMedium.FontSize * v7.Typography.TitleMedium.LineHeight

	local v30 = v29 + v7.Typography.BodyMedium.FontSize * v7.Typography.BodyMedium.LineHeight + v7.Padding.Small
	local v31 = 88 + v30

	local v32 = false

	if fFlagJoinabilityCTARefactor then
		for k, action in props.actions do
			if action.id == userCtaAction.UnlockExperience then
				v32 = true
				break
			end
		end
	end

	if not fFlagJoinabilityCTARefactor then
		v32 = props.ageCheckRequired == true
	end

	local v34 = {
		isLoading = props.isLoading or fFlagJoinabilityCTARefactor and props.areActionsLoading == true,
		ctaType = 0,
		wasCached = 0,
		isDisabled = 0
	}
	local v35 = if v32 then ctaType.AgeCheckUnlock else ctaType.Join
	v34.ctaType = v35
	v34.wasCached = props.wasPlayabilityCached
	local v36

	if content == nil then
		if fFlagGameJoinCardOptionalActions then
			v36 = props.disableAppTelemetry
		end
	else
		v36 = true
	end

	v34.isDisabled = v36
	useJoinCardCtaLoadTime(v34)

	local v37 = useLocalization({
		playingExperience = {
			"Feature.Profile.Label.PlayingExperience",
			experienceName = props.experienceName
		},
		userIsPlayingExperience = {
			"Feature.Profile.Label.UserIsPlayingExperience",
			userName = props.playerName,
			experienceName = props.experienceName
		},
		playedExperience = fFlagCoplayHistoryGameJoinCard and {
			"Feature.GameJoin.Label.PlayedExperience",
			experienceName = props.experienceName
		} or nil,
		userPlayedExperience = fFlagCoplayHistoryGameJoinCard and {
			"Feature.GameJoin.Label.UserPlayedExperience",
			userName = props.playerName,
			experienceName = props.experienceName
		} or nil,
		join = "Feature.Profile.Action.JoinGame",
		viewProfile = "Feature.Profile.Action.ViewProfile",
		chat = "Feature.Profile.Action.Chat",
		chatWithName = {
			"Feature.Home.PeopleList.ChatWith",
			username = props.playerName
		},
		playTogether = "Feature.GameJoin.Label.PlayTogether",
		playTogetherSoon = "Feature.GameJoin.Label.PlayTogetherSoon",
		differentServer = "Feature.GameJoin.Description.DifferentServer"
	})

	local v38 = if fFlagCoplayHistoryGameJoinCard then useLocalization(ContextCopyTextKeys) else nil

	local v39 = {}
	local v40 = nil

	if fFlagJoinabilityCTARefactor or content ~= nil then
		if props.areActionsLoading then
			v39.ActionsLoading = React.createElement(skeleton, {
				Size = UDim2.new(1, 0, 0, v7.Size.Size_600),
				LayoutOrder = 1
			})
		else
			local v41

			if primaryButtonFocusRef then
				v41 = assignPrimaryFocusRef(props.actions, primaryButtonFocusRef) or props.actions
			else
				v41 = props.actions
			end

			local v43 = not fFlagCoplayHistoryGameJoinCard
				and {
					playTogether = v37.playTogether,
					playTogetherSoon = v37.playTogetherSoon,
					differentServer = v37.differentServer
				}
				or v38

			local onClose = props.onClose
			local function fn3(props2, p2)
				local createElement = React.createElement
				local v45 = {
					ref = props2.focusRef,
					text = props2.text,
					onActivated = function()
						props2.onActivated()
					end,
					variant = props2.variant,
					size = props2.inputSize,
					isLoading = props2.isLoading,
					isDisabled = props2.isDisabled,
					width = props2.width,
					LayoutOrder = p2,
					testId = 0
				}

				local v46 = if fFlagLuaAppAddTestIdsForArrow then `--game-join-card-action-{props2.id}` else nil
				v45.testId = v46
				return createElement(button, v45)
			end

			local v44 = if fFlagCoplayHistoryGameJoinCard then props.isCoplayInviteCard else nil
			v39, v40 = buildJoinCardActionsComponent(v41, v43, onClose, fn3, v44)
		end
	end

	local v41 = fFlagJoinabilityCTAContextCopy
		or fFlagCoplayHistoryGameJoinCard and props.isCoplayInviteCard == true

	local createElement = React.createElement
	local v43 = {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ref = setState3
	}

	if state3 then
		local createElement2 = React.createElement

		local createElement3 = React.createElement
		local root = sheet.Root
		local v48 = { preferCenterSheet = true, onClose = props.onClose, ref = 0 }

		if not fFlagMobileGameJoinCardGamepadSupport then
			rootRef = nil
		end

		v48.ref = rootRef

		local createElement4 = React.createElement
		local content2 = sheet.Content

		local v52 = if v13 then React.createElement("UIPadding", {
			PaddingBottom = UDim.new(0, v7.Padding.Medium)
		}) else nil

		local createElement5 = React.createElement

		local createElement6 = React.createElement

		local v57 = if defineFastFlag then UDim2.new(1, 0, 0, 187 - v7.Padding.XLarge) else UDim2.new(1, 0, 0, 111)

		local createElement7 = React.createElement

		local v60 = {
			tag = "clip",
			Position = UDim2.new(0, -v7.Padding.XLarge, 0, -v7.Padding.XLarge),
			Size = UDim2.new(1, v7.Padding.XLarge * 2, 0, 187)
		}

		local createElement8 = React.createElement
		local v64 = {
			Size = UDim2.new(1, 0, 0, 202),
			BackgroundTransparency = 1,
			GroupTransparency = 0
		}

		local v65 = {
			Corner = React.createElement("UICorner", { CornerRadius = UDim.new(0, 15) }),
			BannerImage = 0,
			BannerThumbnail = 0,
			Media = 0,
			BannerSkeleton = 0
		}

		local createElement9 = React.createElement
		local v67 = {
			BackgroundTransparency = 1,
			Image = props.bannerImageUrl,
			Size = UDim2.fromScale(1, 1),
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = FFlagMobileGameJoinCardThumbnail and 3 or 2,
			onLoaded = v18,
			onActivated = 0,
			stateLayer = 0
		}
		local v68

		if
			content == nil
			and (not fFlagGameJoinCardOptionalActions or props.onViewExperienceDetails ~= nil)
			and FFlagMobileGameJoinCardEDPFromThumbnail
			and state
		then
			v68 = v27
		end

		v67.onActivated = v68

		v67.stateLayer = content == nil
			and (not fFlagGameJoinCardOptionalActions or props.onViewExperienceDetails ~= nil)
			and FFlagMobileGameJoinCardEDPFromThumbnail
			and state
			and { affordance = stateLayerAffordance.None }
			or nil
		v65.BannerImage = createElement9(image, v67)

		local v69 = if v20 then React.createElement(image, {
			BackgroundTransparency = 1,
			Image = thumbnailImageUrl,
			Size = UDim2.fromScale(1, 1),
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = 2,
			onLoaded = v19
		}) else nil
		v65.BannerThumbnail = v69

		local v70 = if content then React.createElement(view, {
			tag = "size-full",
			ZIndex = 4
		}, {
			Content = content.media
		}) else nil
		v65.Media = v70

		local v71 = if v21 then React.createElement(skeleton, {
			Size = UDim2.fromScale(1, 1),
			ZIndex = 1
		}) else nil
		v65.BannerSkeleton = v71
		local v62 = {
			BannerImageCanvas = createElement8("CanvasGroup", v64, v65),
			BannerVideo = 0
		}
		local v72

		if fFlagMobileGameJoinCardVideo and props.bannerVideoId then
			local createElement10 = React.createElement
			local v74 = {
				videoId = props.bannerVideoId,
				videoPlaybackContext = props.bannerVideoPlaybackContext,
				universeId = props.universeId,
				Size = UDim2.new(1, 0, 0, 202),
				cornerRadius = 15,
				ZIndex = 2,
				onActivated = 0
			}

			if not FFlagMobileGameJoinCardEDPFromThumbnail then
				v27 = nil
			end

			v74.onActivated = v27
			v72 = createElement10(JoinCardBannerVideoContainer, v74)
		end

		v62.BannerVideo = v72
		local children = {
			BannerImageContainer = createElement6(
				view,
				{ tag = "size-full-0", Size = v57, LayoutOrder = 1 },
				{
					BannerImageClipper = createElement7(
						view,
						v60,
						appendIarcRatingIcon(v62, v8, v9, v7.Size.Size_1300, v8 ~= nil and {
							AnchorPoint = Vector2.new(1, 1),
							Position = UDim2.new(1, -v7.Padding.Medium, 1, -v7.Padding.Medium),
							ZIndex = 5
						} or nil)
					)
				}
			),
			UserTileWrapper = 0,
			CtaContext = 0,
			Buttons = 0
		}
		local v73

		if props.userId then
			local createElement10 = React.createElement
			local udim

			if defineFastFlag2 or content ~= nil then
				local newUDim2 = UDim2.new

				if content ~= nil then
					v29 = v30
				end

				udim = newUDim2(1, 0, 0, v29)
			else
				udim = if defineFastFlag then UDim2.new(1, 0, 0, v30) else UDim2.new(1, 0, 0, v31)
			end

			local v77

			if defineFastFlag2 or content ~= nil then
				local createElement11 = React.createElement
				local v79 = {
					tag = content == nil and "row align-x-center align-y-center size-full" or "col align-x-center align-y-center gap-small size-full",
					onActivated = 0,
					stateLayer = 0
				}

				if
					content == nil
					and (not fFlagGameJoinCardOptionalActions or props.onViewExperienceDetails ~= nil)
				then
					if not FFlagMobileGameJoinCardEDPFromTitle then
						v28 = nil
					end
				else
					v28 = nil
				end

				v79.onActivated = v28

				v79.stateLayer = content == nil
					and (not fFlagGameJoinCardOptionalActions or props.onViewExperienceDetails ~= nil)
					and FFlagMobileGameJoinCardEDPFromTitle
					and { affordance = stateLayerAffordance.None }
					or nil

				local createElement12 = React.createElement
				local v82 = {
					tag = "shrink auto-xy text-align-x-center content-emphasis",
					fontStyle = v7.Typography.TitleMedium,
					Text = 0,
					LayoutOrder = 1,
					RichText = true,
					TextTruncate = 0
				}
				local v83 = if content then content.title else props.experienceName
				v82.Text = v83

				v82.TextTruncate = Enum.TextTruncate.AtEnd
				local v80 = {
					ExperienceText = createElement12(text, v82),
					Subtitle = 0
				}

				local v84 = if content then React.createElement(text, {
					tag = "shrink auto-xy text-align-x-center content-default",
					fontStyle = v7.Typography.BodyMedium,
					Text = content.subtitle,
					LayoutOrder = 2,
					TextTruncate = Enum.TextTruncate.AtEnd
				}) else nil
				v80.Subtitle = v84
				v77 = createElement11(view, v79, v80)
			elseif defineFastFlag then
				local createElement11 = React.createElement

				local createElement12 = React.createElement
				local v82 = {
					tag = "shrink auto-xy text-wrap text-align-x-center content-default",
					fontStyle = v7.Typography.BodyMedium,
					Text = 0,
					LayoutOrder = 1,
					RichText = true
				}
				local v83 = if fFlagCoplayHistoryGameJoinCard and props.isCoplayInviteCard then v37.userPlayedExperience else v37.userIsPlayingExperience
				v82.Text = v83
				v77 = createElement11(view, {
					tag = "col align-x-center align-y-center size-full"
				}, {
					CombinedText = createElement12(text, v82)
				})
			else
				local createElement11 = React.createElement
				local v79 = {
					userId = props.userId,
					title = props.playerName,
					subtitle = 0,
					layoutMode = 0,
					avatarSize = 0,
					backplateStyle = 0,
					onActivated = 0,
					selectable = 0
				}
				local v80 = if fFlagCoplayHistoryGameJoinCard and props.isCoplayInviteCard then v37.playedExperience else v37.playingExperience
				v79.subtitle = v80

				v79.layoutMode = layoutMode.compact
				v79.avatarSize = UDim2.fromOffset(88, 88)
				v79.backplateStyle = v7.Color.Surface.Surface_100

				if fFlagGameJoinCardOptionalActions and props.onViewProfile == nil then
					v25 = nil
				end

				v79.onActivated = v25

				local v81 = if fFlagGameJoinCardOptionalActions and props.onViewProfile == nil then false else nil
				v79.selectable = v81
				v77 = createElement11(userTile, v79)
			end

			v73 = createElement10(view, { Size = udim, ZIndex = 2, LayoutOrder = 2 }, {
				Tile = v77
			})
		end

		children.UserTileWrapper = v73
		local v74

		if v41 and v40 ~= nil then
			local createElement10 = React.createElement

			local v77 = {
				CtaContextTitle = React.createElement(text, {
					Text = v40.title,
					tag = "auto-xy text-body-medium text-align-x-center content-emphasis",
					LayoutOrder = 1
				}),
				CtaContextSubtitle = 0
			}

			local v78 = if v40.subtitle ~= nil then React.createElement(text, {
				Text = v40.subtitle,
				tag = "auto-xy text-label-small text-align-x-center content-muted",
				LayoutOrder = 2
			}) else nil
			v77.CtaContextSubtitle = v78
			v74 = createElement10(
				view,
				{
					tag = "col align-x-center items-center gap-xxsmall size-full-0 auto-y",
					LayoutOrder = 3
				},
				v77
			)
		end

		children.CtaContext = v74

		local createElement10 = React.createElement

		local v76 = {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = v41 and v40 ~= nil and 4 or 3
		}

		if not fFlagJoinabilityCTARefactor and content == nil then
			v39 = { PrimaryButton = 0, ChatButton = 0, SecondaryButton = 0 }
			local v77

			if v32 then
				local createElement11 = React.createElement
				local v79 = {
					onUnlockPressed = props.onAgeCheckPressed or function() end,
					LayoutOrder = 1,
					focusRef = 0
				}

				if not fFlagMobileGameJoinCardGamepadSupport then
					primaryButtonFocusRef = nil
				end

				v79.focusRef = primaryButtonFocusRef
				v77 = createElement11(module8, v79)
			else
				local createElement11 = React.createElement

				if not fFlagMobileGameJoinCardGamepadSupport then
					primaryButtonFocusRef = nil
				end

				v77 = createElement11(button, {
					ref = primaryButtonFocusRef,
					text = v37.join,
					onActivated = props.onJoin,
					variant = buttonVariant.Emphasis,
					inputSize = inputSize.Medium,
					isLoading = props.isLoading,
					isDisabled = not props.isInExperience,
					width = UDim.new(1, 0),
					LayoutOrder = 1,
					testId = fFlagLuaAppAddTestIdsForArrow and "--game-join-card-action-JoinExperience" or nil
				})
			end

			v39.PrimaryButton = v77
			local v78

			if props.canUsePlatformChat then
				local createElement11 = React.createElement

				local v81 = if defineFastFlag2 and not defineFastFlag3 then v37.chatWithName else v37.chat
				v78 = createElement11(button, {
					text = v81,
					onActivated = props.onChat,
					variant = buttonVariant.Standard,
					inputSize = inputSize.Medium,
					width = UDim.new(1, 0),
					LayoutOrder = 2
				})
			end

			v39.ChatButton = v78

			local v79 = if not fFlagGameJoinCardOptionalActions or props.onViewProfile ~= nil then React.createElement(button, {
				text = v37.viewProfile,
				onActivated = v26,
				variant = buttonVariant.Utility,
				inputSize = inputSize.Medium,
				width = UDim.new(1, 0),
				LayoutOrder = 3,
				testId = fFlagLuaAppAddTestIdsForArrow and "--game-join-card-action-ViewProfile" or nil
			}) else nil
			v39.SecondaryButton = v79
		end

		children.Buttons = createElement10(view, v76, v39)
		state3 = createElement2(overlayProvider, { gui = state3 }, {
			SheetRoot = createElement3(root, v48, {
				Content = createElement4(content2, nil, {
					BottomPadding = v52,
					Layout = createElement5(
						view,
						{
							tag = "col gap-medium size-full-0 auto-y",
							testId = v6,
							selectionGroup = v5
						},
						children
					)
				})
			})
		})
	end

	return createElement("Frame", v43, { SheetProvider = state3 })
end

return MobileGameJoinCard
