local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local parent = GameJoinCard.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local UserTile = require(parent.UserTile)
local userTile = UserTile.UserTile
local LayoutMode = UserTile.LayoutMode

local OverlayProvider = Foundation.OverlayProvider
local Sheet = Foundation.Sheet
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local GuiService = game:GetService("GuiService")

local AnalyticsConstants = require(script.Parent.Parent.Parent.Analytics.AnalyticsConstants)
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local CtaType = AnalyticsConstants.CtaType
local useJoinCardCtaLoadTime = require(script.Parent.Parent.Parent.Analytics.useJoinCardCtaLoadTime)

require(parent.VideoUtils)

local SharedFlags = require(parent.SharedFlags)
local FFlagMobileGameJoinCardGamepadSupport = SharedFlags.FFlagMobileGameJoinCardGamepadSupport
local FFlagGameJoinCardOptionalActions = SharedFlags.FFlagGameJoinCardOptionalActions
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

local function readMinimizedRatingIcon(p: string?)
	local v = useGetMinimizedRatingIcon

	if v == nil then
		return nil, nil
	end

	return v(p)
end

local useGameJoinCardGamepadNavigation, assignPrimaryFocusRef

if FFlagMobileGameJoinCardGamepadSupport then
	local useGameJoinCardGamepadNavigation2 = require(GameJoinCard.Hooks.useGameJoinCardGamepadNavigation)
	useGameJoinCardGamepadNavigation = useGameJoinCardGamepadNavigation2.useGameJoinCardGamepadNavigation
	assignPrimaryFocusRef = useGameJoinCardGamepadNavigation2.assignPrimaryFocusRef
else
	useGameJoinCardGamepadNavigation = nil
	assignPrimaryFocusRef = nil
end

local AgeCheckUpsellCTA = require(script.Parent.Parent.AgeCheckUpsellCTA)
local JoinCardBannerVideoContainer = require(script.Parent.JoinCardBannerVideo.JoinCardBannerVideoContainer)
local GameJoinCardTTI = require(script.Parent.Parent.Parent.Telemetry.GameJoinCardTTI)
local FFlagMobileGameJoinCardThumbnail = require(script.Parent.Parent.Parent.Flags.FFlagMobileGameJoinCardThumbnail)
local defineFastFlag = game:DefineFastFlag("MobileGameJoinCardHideUserAvatar", false)

local defineFastFlag2 = game:DefineFastFlag("MobileGameJoinCardShowExperienceNameOnly", false)
local FFlagMobileGameJoinCardEDPFromTitle = require(GameJoinCard.Flags.FFlagMobileGameJoinCardEDPFromTitle)
local FFlagMobileGameJoinCardTrapGamepadFocus = require(GameJoinCard.Flags.FFlagMobileGameJoinCardTrapGamepadFocus)

local selectionGroup = FFlagMobileGameJoinCardTrapGamepadFocus
	and {
		SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
		SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
		SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
		SelectionBehaviorRight = Enum.SelectionBehavior.Stop
	}
	or nil
local testId = FFlagMobileGameJoinCardTrapGamepadFocus and "mobile-game-join-card-selection" or nil
local FFlagMobileGameJoinCardEDPFromThumbnail = require(GameJoinCard.Flags.FFlagMobileGameJoinCardEDPFromThumbnail)
local SharedFlags2 = require(parent.SharedFlags)
local FFlagMobileGameJoinCardVideo = SharedFlags2.FFlagMobileGameJoinCardVideo
local defineFastFlag3 = game:DefineFastFlag("MobileGameCardDontShowChatWith", false)
local SharedFlags3 = require(parent.SharedFlags)
local FFlagJoinabilityCTARefactor = SharedFlags3.FFlagJoinabilityCTARefactor
local FFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard
local SharedFlags4 = require(parent.SharedFlags)
local FFlagJoinabilityCTAContextCopy = SharedFlags4.FFlagJoinabilityCTAContextCopy
require(GameJoinCard.Components.Actions.Types)
local buildJoinCardActionsComponent = require(GameJoinCard.Components.Actions.buildJoinCardActionsComponent)
local ContextCopyTextKeys = require(GameJoinCard.Components.Actions.ContextCopyTextKeys)
local UserCtaCommon = require(parent.UserCtaCommon)
local UserCtaAction = UserCtaCommon.Enums.UserCtaAction

local function MobileGameJoinCard(props)
	local v = useTokens()
	local v2, v3

	if FFlagSocialPlayIarcRatingLogo_DEV then
		local universeId = props.universeId
		local v4 = useGetMinimizedRatingIcon

		if v4 ~= nil then
			v2, v3 = v4(universeId)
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

	local v4 = Foundation.Hooks.useOverlay()
	local v5 = not v4 or v4.AbsoluteSize.X > v4.AbsoluteSize.Y
	local v6 = GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small or not not v5
	local thumbnailImageUrl = props.thumbnailImageUrl
	local content

	if FFlagGameJoinCardContent then
		content = props.content
	else
		content = nil
	end

	local v7

	if FFlagMobileGameJoinCardGamepadSupport then
		v7 = useGameJoinCardGamepadNavigation(props.onClose, props.isNavigationFocused ~= false)
	end

	local rootRef

	if v7 then
		rootRef = v7.rootRef
	end

	local primaryButtonFocusRef

	if v7 then
		primaryButtonFocusRef = v7.primaryButtonFocusRef
	end

	local useCallback = React.useCallback
	local function fn(p)
		if p == Enum.AssetFetchStatus.Success then
			setState(true)

			if content ~= nil or FFlagGameJoinCardOptionalActions and props.disableAppTelemetry then
				return
			end

			GameJoinCardTTI.trackBannerLoaded()
		end
	end

	local v8 = content ~= nil
	local v9

	if FFlagGameJoinCardOptionalActions then
		v9 = props.disableAppTelemetry
	end

	local onLoaded = useCallback(fn, { v8, v9 })
	local onLoaded2

	if FFlagMobileGameJoinCardThumbnail then
		onLoaded2 = React.useCallback(function(p)
			if p == Enum.AssetFetchStatus.Success then
				setState2(true)
			end
		end, {})
	end

	local v10 = FFlagMobileGameJoinCardThumbnail

	if v10 then
		if thumbnailImageUrl == nil then
			v10 = false
		else
			v10 = not state
		end
	end

	local v11

	if content == nil then
		if FFlagMobileGameJoinCardThumbnail then
			v11 = not (state or state2)
		else
			v11 = not state
		end
	else
		v11 = false
	end

	if content ~= nil or v11 then
		v2 = nil
	end

	local useEffect = React.useEffect
	local function fn2()
		if content ~= nil or FFlagGameJoinCardOptionalActions and props.disableAppTelemetry then
			return
		end

		GameJoinCardTTI.trackCardMounted()
	end

	local v12 = content ~= nil
	local v13

	if FFlagGameJoinCardOptionalActions then
		v13 = props.disableAppTelemetry
	end

	useEffect(fn2, { v12, v13 })

	local onActivated = React.useCallback(function()
		if FFlagGameJoinCardOptionalActions and props.onViewProfile == nil then
			return
		end

		props.onViewProfile(viewProfileSourceValues.UserTile)
	end, { props })

	local onActivated2 = React.useCallback(function()
		if FFlagGameJoinCardOptionalActions and props.onViewProfile == nil then
			return
		end

		props.onViewProfile(viewProfileSourceValues.ViewProfileButton)
	end, { props })
	local onActivated3

	if FFlagMobileGameJoinCardEDPFromThumbnail then
		onActivated3 = React.useCallback(function()
			if FFlagGameJoinCardOptionalActions and props.onViewExperienceDetails == nil then
				return
			end

			props.onViewExperienceDetails(viewEDPsourceValues.Thumbnail)
		end, { props.onViewExperienceDetails })
	end

	local onActivated4

	if FFlagMobileGameJoinCardEDPFromTitle then
		onActivated4 = React.useCallback(function()
			if FFlagGameJoinCardOptionalActions and props.onViewExperienceDetails == nil then
				return
			end

			props.onViewExperienceDetails(viewEDPsourceValues.Title)
		end, { props.onViewExperienceDetails })
	end

	local v14 = v.Typography.TitleMedium.FontSize * v.Typography.TitleMedium.LineHeight

	local v15 = v14 + v.Typography.BodyMedium.FontSize * v.Typography.BodyMedium.LineHeight + v.Padding.Small
	local v16 = 88 + v15

	local v17 = false

	if FFlagJoinabilityCTARefactor then
		for _, action in props.actions do
			if action.id == UserCtaAction.UnlockExperience then
				v17 = true
				break
			end
		end
	end

	if not FFlagJoinabilityCTARefactor then
		v17 = props.ageCheckRequired == true
	end

	local v18 = {
		isLoading = props.isLoading or FFlagJoinabilityCTARefactor and props.areActionsLoading == true,
		ctaType = 0,
		wasCached = 0,
		isDisabled = 0
	}
	local ctaType = if v17 then CtaType.AgeCheckUnlock else CtaType.Join
	v18.ctaType = ctaType
	v18.wasCached = props.wasPlayabilityCached
	local isDisabled

	if content == nil then
		if FFlagGameJoinCardOptionalActions then
			isDisabled = props.disableAppTelemetry
		end
	else
		isDisabled = true
	end

	v18.isDisabled = isDisabled
	useJoinCardCtaLoadTime(v18)

	local v19 = useLocalization({
		playingExperience = {
			"Feature.Profile.Label.PlayingExperience",
			experienceName = props.experienceName
		},
		userIsPlayingExperience = {
			"Feature.Profile.Label.UserIsPlayingExperience",
			userName = props.playerName,
			experienceName = props.experienceName
		},
		playedExperience = FFlagCoplayHistoryGameJoinCard and {
			"Feature.GameJoin.Label.PlayedExperience",
			experienceName = props.experienceName
		} or nil,
		userPlayedExperience = FFlagCoplayHistoryGameJoinCard and {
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
	local v20

	if FFlagCoplayHistoryGameJoinCard then
		v20 = useLocalization(ContextCopyTextKeys)
	end

	local v21 = {}
	local v22 = nil

	if FFlagJoinabilityCTARefactor or content ~= nil then
		if props.areActionsLoading then
			v21.ActionsLoading = React.createElement(Skeleton, {
				Size = UDim2.new(1, 0, 0, v.Size.Size_600),
				LayoutOrder = 1
			})
		else
			local v23

			if primaryButtonFocusRef then
				v23 = assignPrimaryFocusRef(props.actions, primaryButtonFocusRef) or props.actions
			else
				v23 = props.actions
			end

			local v24 = not FFlagCoplayHistoryGameJoinCard
				and {
					playTogether = v19.playTogether,
					playTogetherSoon = v19.playTogetherSoon,
					differentServer = v19.differentServer
				}
				or v20

			local onClose = props.onClose
			local function fn3(props2, layoutOrder)
				local createElement = React.createElement
				local v25 = {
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
					LayoutOrder = layoutOrder,
					testId = 0
				}
				local testId2

				if FFlagLuaAppAddTestIdsForArrow then
					testId2 = `--game-join-card-action-{props2.id}`
				end

				v25.testId = testId2
				return createElement(Button, v25)
			end

			local v25

			if FFlagCoplayHistoryGameJoinCard then
				v25 = props.isCoplayInviteCard
			end

			v21, v22 = buildJoinCardActionsComponent(v23, v24, onClose, fn3, v25)
		end
	end

	local v23 = FFlagJoinabilityCTAContextCopy or FFlagCoplayHistoryGameJoinCard and props.isCoplayInviteCard == true

	local createElement = React.createElement
	local v24 = { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ref = setState3 }

	if state3 then
		local createElement2 = React.createElement

		local createElement3 = React.createElement
		local root = Sheet.Root
		local v25 = { preferCenterSheet = true, onClose = props.onClose, ref = 0 }

		if not FFlagMobileGameJoinCardGamepadSupport then
			rootRef = nil
		end

		v25.ref = rootRef

		local createElement4 = React.createElement
		local content2 = Sheet.Content
		local bottomPadding

		if v6 then
			bottomPadding = React.createElement("UIPadding", {
				PaddingBottom = UDim.new(0, v.Padding.Medium)
			})
		end

		local createElement5 = React.createElement

		local createElement6 = React.createElement
		local size

		if defineFastFlag then
			size = UDim2.new(1, 0, 0, 187 - v.Padding.XLarge)
		else
			size = UDim2.new(1, 0, 0, 111)
		end

		local createElement7 = React.createElement

		local v26 = {
			tag = "clip",
			Position = UDim2.new(0, -v.Padding.XLarge, 0, -v.Padding.XLarge),
			Size = UDim2.new(1, v.Padding.XLarge * 2, 0, 187)
		}

		local createElement8 = React.createElement
		local v27 = {
			Size = UDim2.new(1, 0, 0, 202),
			BackgroundTransparency = 1,
			GroupTransparency = 0
		}

		local v28 = {
			Corner = React.createElement("UICorner", { CornerRadius = UDim.new(0, 15) }),
			BannerImage = 0,
			BannerThumbnail = 0,
			Media = 0,
			BannerSkeleton = 0
		}

		local createElement9 = React.createElement
		local v29 = {
			BackgroundTransparency = 1,
			Image = props.bannerImageUrl,
			Size = UDim2.fromScale(1, 1),
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = FFlagMobileGameJoinCardThumbnail and 3 or 2,
			onLoaded = onLoaded,
			onActivated = 0,
			stateLayer = 0
		}
		local onActivated5

		if
			content == nil
			and (not FFlagGameJoinCardOptionalActions or props.onViewExperienceDetails ~= nil)
			and FFlagMobileGameJoinCardEDPFromThumbnail
			and state
		then
			onActivated5 = onActivated3
		end

		v29.onActivated = onActivated5

		v29.stateLayer = content == nil
			and (not FFlagGameJoinCardOptionalActions or props.onViewExperienceDetails ~= nil)
			and FFlagMobileGameJoinCardEDPFromThumbnail
			and state
			and { affordance = StateLayerAffordance.None }
			or nil
		v28.BannerImage = createElement9(Image, v29)
		local bannerThumbnail

		if v10 then
			bannerThumbnail = React.createElement(Image, {
				BackgroundTransparency = 1,
				Image = thumbnailImageUrl,
				Size = UDim2.fromScale(1, 1),
				ScaleType = Enum.ScaleType.Crop,
				ZIndex = 2,
				onLoaded = onLoaded2
			})
		end

		v28.BannerThumbnail = bannerThumbnail
		local media

		if content then
			media = React.createElement(View, { tag = "size-full", ZIndex = 4 }, {
				Content = content.media
			})
		end

		v28.Media = media
		local bannerSkeleton

		if v11 then
			bannerSkeleton = React.createElement(Skeleton, {
				Size = UDim2.fromScale(1, 1),
				ZIndex = 1
			})
		end

		v28.BannerSkeleton = bannerSkeleton
		local v30 = {
			BannerImageCanvas = createElement8("CanvasGroup", v27, v28),
			BannerVideo = 0
		}
		local bannerVideo

		if FFlagMobileGameJoinCardVideo and props.bannerVideoId then
			local createElement10 = React.createElement
			local v31 = {
				videoId = props.bannerVideoId,
				videoPlaybackContext = props.bannerVideoPlaybackContext,
				universeId = props.universeId,
				Size = UDim2.new(1, 0, 0, 202),
				cornerRadius = 15,
				ZIndex = 2,
				onActivated = 0
			}

			if not FFlagMobileGameJoinCardEDPFromThumbnail then
				onActivated3 = nil
			end

			v31.onActivated = onActivated3
			bannerVideo = createElement10(JoinCardBannerVideoContainer, v31)
		end

		v30.BannerVideo = bannerVideo
		local children = {
			BannerImageContainer = createElement6(View, {
				tag = "size-full-0",
				Size = size,
				LayoutOrder = 1
			}, {
				BannerImageClipper = createElement7(
					View,
					v26,
					appendIarcRatingIcon(v30, v2, v3, v.Size.Size_1300, v2 ~= nil and {
						AnchorPoint = Vector2.new(1, 1),
						Position = UDim2.new(1, -v.Padding.Medium, 1, -v.Padding.Medium),
						ZIndex = 5
					} or nil)
				)
			}),
			UserTileWrapper = 0,
			CtaContext = 0,
			Buttons = 0
		}
		local userTileWrapper

		if props.userId then
			local createElement10 = React.createElement
			local udim

			if defineFastFlag2 or content ~= nil then
				if content ~= nil then
					v14 = v15
				end

				udim = UDim2.new(1, 0, 0, v14)
			elseif defineFastFlag then
				udim = UDim2.new(1, 0, 0, v15)
			else
				udim = UDim2.new(1, 0, 0, v16)
			end

			local tile

			if defineFastFlag2 or content ~= nil then
				local createElement11 = React.createElement
				local v31 = {
					tag = content == nil and "row align-x-center align-y-center size-full" or "col align-x-center align-y-center gap-small size-full",
					onActivated = 0,
					stateLayer = 0
				}

				if
					content == nil
					and (not FFlagGameJoinCardOptionalActions or props.onViewExperienceDetails ~= nil)
				then
					if not FFlagMobileGameJoinCardEDPFromTitle then
						onActivated4 = nil
					end
				else
					onActivated4 = nil
				end

				v31.onActivated = onActivated4

				v31.stateLayer = content == nil
					and (not FFlagGameJoinCardOptionalActions or props.onViewExperienceDetails ~= nil)
					and FFlagMobileGameJoinCardEDPFromTitle
					and { affordance = StateLayerAffordance.None }
					or nil

				local createElement12 = React.createElement
				local v32 = {
					tag = "shrink auto-xy text-align-x-center content-emphasis",
					fontStyle = v.Typography.TitleMedium,
					Text = 0,
					LayoutOrder = 1,
					RichText = true,
					TextTruncate = 0
				}
				local text

				if content then
					text = content.title
				else
					text = props.experienceName
				end

				v32.Text = text

				v32.TextTruncate = Enum.TextTruncate.AtEnd
				local v67 = { ExperienceText = createElement12(Text, v32), Subtitle = 0 }
				local subtitle

				if content then
					subtitle = React.createElement(Text, {
						tag = "shrink auto-xy text-align-x-center content-default",
						fontStyle = v.Typography.BodyMedium,
						Text = content.subtitle,
						LayoutOrder = 2,
						TextTruncate = Enum.TextTruncate.AtEnd
					})
				end

				v67.Subtitle = subtitle
				tile = createElement11(View, v31, v67)
			elseif defineFastFlag then
				local createElement11 = React.createElement

				local createElement12 = React.createElement
				local v31 = {
					tag = "shrink auto-xy text-wrap text-align-x-center content-default",
					fontStyle = v.Typography.BodyMedium,
					Text = 0,
					LayoutOrder = 1,
					RichText = true
				}
				local text

				if FFlagCoplayHistoryGameJoinCard and props.isCoplayInviteCard then
					text = v19.userPlayedExperience
				else
					text = v19.userIsPlayingExperience
				end

				v31.Text = text
				tile = createElement11(View, { tag = "col align-x-center align-y-center size-full" }, {
					CombinedText = createElement12(Text, v31)
				})
			else
				local createElement11 = React.createElement
				local v31 = {
					userId = props.userId,
					title = props.playerName,
					subtitle = 0,
					layoutMode = 0,
					avatarSize = 0,
					backplateStyle = 0,
					onActivated = 0,
					selectable = 0
				}
				local subtitle

				if FFlagCoplayHistoryGameJoinCard and props.isCoplayInviteCard then
					subtitle = v19.playedExperience
				else
					subtitle = v19.playingExperience
				end

				v31.subtitle = subtitle

				v31.layoutMode = LayoutMode.compact
				v31.avatarSize = UDim2.fromOffset(88, 88)
				v31.backplateStyle = v.Color.Surface.Surface_100

				if FFlagGameJoinCardOptionalActions and props.onViewProfile == nil then
					onActivated = nil
				end

				v31.onActivated = onActivated

				v31.selectable = (not FFlagGameJoinCardOptionalActions or props.onViewProfile ~= nil) and nil
				tile = createElement11(userTile, v31)
			end

			userTileWrapper = createElement10(View, { Size = udim, ZIndex = 2, LayoutOrder = 2 }, {
				Tile = tile
			})
		end

		children.UserTileWrapper = userTileWrapper
		local ctaContext

		if v23 and v22 ~= nil then
			local createElement10 = React.createElement

			local v31 = {
				CtaContextTitle = React.createElement(Text, {
					Text = v22.title,
					tag = "auto-xy text-body-medium text-align-x-center content-emphasis",
					LayoutOrder = 1
				}),
				CtaContextSubtitle = 0
			}
			local ctaContextSubtitle

			if v22.subtitle ~= nil then
				ctaContextSubtitle = React.createElement(Text, {
					Text = v22.subtitle,
					tag = "auto-xy text-label-small text-align-x-center content-muted",
					LayoutOrder = 2
				})
			end

			v31.CtaContextSubtitle = ctaContextSubtitle
			ctaContext = createElement10(
				View,
				{
					tag = "col align-x-center items-center gap-xxsmall size-full-0 auto-y",
					LayoutOrder = 3
				},
				v31
			)
		end

		children.CtaContext = ctaContext

		local createElement10 = React.createElement

		local v31 = {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = v23 and v22 ~= nil and 4 or 3
		}

		if not FFlagJoinabilityCTARefactor and content == nil then
			v21 = { PrimaryButton = 0, ChatButton = 0, SecondaryButton = 0 }
			local primaryButton

			if v17 then
				local createElement11 = React.createElement
				local v32 = {
					onUnlockPressed = props.onAgeCheckPressed or function() end,
					LayoutOrder = 1,
					focusRef = 0
				}

				if not FFlagMobileGameJoinCardGamepadSupport then
					primaryButtonFocusRef = nil
				end

				v32.focusRef = primaryButtonFocusRef
				primaryButton = createElement11(AgeCheckUpsellCTA, v32)
			else
				local createElement11 = React.createElement

				if not FFlagMobileGameJoinCardGamepadSupport then
					primaryButtonFocusRef = nil
				end

				primaryButton = createElement11(Button, {
					ref = primaryButtonFocusRef,
					text = v19.join,
					onActivated = props.onJoin,
					variant = ButtonVariant.Emphasis,
					inputSize = InputSize.Medium,
					isLoading = props.isLoading,
					isDisabled = not props.isInExperience,
					width = UDim.new(1, 0),
					LayoutOrder = 1,
					testId = FFlagLuaAppAddTestIdsForArrow and "--game-join-card-action-JoinExperience" or nil
				})
			end

			v21.PrimaryButton = primaryButton
			local chatButton

			if props.canUsePlatformChat then
				local createElement11 = React.createElement
				local text

				if defineFastFlag2 and not defineFastFlag3 then
					text = v19.chatWithName
				else
					text = v19.chat
				end

				chatButton = createElement11(Button, {
					text = text,
					onActivated = props.onChat,
					variant = ButtonVariant.Standard,
					inputSize = InputSize.Medium,
					width = UDim.new(1, 0),
					LayoutOrder = 2
				})
			end

			v21.ChatButton = chatButton
			local secondaryButton

			if not (FFlagGameJoinCardOptionalActions and props.onViewProfile == nil) then
				secondaryButton = React.createElement(Button, {
					text = v19.viewProfile,
					onActivated = onActivated2,
					variant = ButtonVariant.Utility,
					inputSize = InputSize.Medium,
					width = UDim.new(1, 0),
					LayoutOrder = 3,
					testId = FFlagLuaAppAddTestIdsForArrow and "--game-join-card-action-ViewProfile" or nil
				})
			end

			v21.SecondaryButton = secondaryButton
		end

		children.Buttons = createElement10(View, v31, v21)
		state3 = createElement2(OverlayProvider, { gui = state3 }, {
			SheetRoot = createElement3(root, v25, {
				Content = createElement4(content2, nil, {
					BottomPadding = bottomPadding,
					Layout = createElement5(
						View,
						{
							tag = "col gap-medium size-full-0 auto-y",
							testId = testId,
							selectionGroup = selectionGroup
						},
						children
					)
				})
			})
		})
	end

	return createElement("Frame", v24, { SheetProvider = state3 })
end

return MobileGameJoinCard
