local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Foundation")
local horizontalPageMargin = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UIBlox").App.Container.HorizontalPageMargin
local view = Foundation.View
local text = Foundation.Text
local image = Foundation.Image
local skeleton = Foundation.Skeleton
local getRbxThumb = Foundation.Utility.getRbxThumb
local useTokens = Foundation.Hooks.useTokens
local radius = Foundation.Enums.Radius
local thumbnailSize = Foundation.Enums.ThumbnailSize
local thumbnailType = Foundation.Enums.ThumbnailType
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance

local useProfileJsonComponent = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfileJsonComponent")
local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local TextKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/TextKeys")
local module6 = require("@luauforge/bundled/fwt")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Localization").Hooks.useLocalization
local useProfileWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileWrapperContext")
local module8 = require("@luauforge/bundled/fCz")

local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils")
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Navigation").useNavigation
local openGameDetails = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/GameDetail").OpenGameDetails
local roactAnalyticsCommonGameEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactServiceTags").RoactAnalyticsCommonGameEvents
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks").useRoactService
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppEnums").AppPage
local ContentProvider = game:GetService("ContentProvider")

local FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail")
local FFlagProfileCurrentlyPlayingEDPFromCard = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfileCurrentlyPlayingEDPFromCard")

local fFlagProfilePlatformImproveGameDetailsAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfilePlatformImproveGameDetailsAnalytics
local fFlagJoinabilityCTAContextCopy = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagJoinabilityCTAContextCopy
local fFlagSocialPlayIarcRatingLogo_DEV = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagSocialPlayIarcRatingLogo_DEV

local FFlagExperienceGuidelinesRatingDisplayStore = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/DataHydration/FFlagExperienceGuidelinesRatingDisplayStore")
local useGetMinimizedRatingIcon

if fFlagSocialPlayIarcRatingLogo_DEV and FFlagExperienceGuidelinesRatingDisplayStore then
	useGetMinimizedRatingIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SocialCommon").Hooks.useGetMinimizedRatingIcon
else
	useGetMinimizedRatingIcon = nil
end

local appendIarcRatingIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SocialCommon").Components.appendIarcRatingIcon

local function CurrentlyPlaying(p2)
	local v5 = useTokens()
	local v6 = useProfileJsonComponent(Enums.Components.CurrentlyPlaying)
	local v7 = useDispatch()

	local v8 = if FFlagProfileCurrentlyPlayingEDPFromCard or FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then useNavigation() else nil

	local v9 = if FFlagProfileCurrentlyPlayingEDPFromCard or FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then useProfileWrapperContext() else nil

	local profileId = v9 and v9.profileId
	local v10

	if fFlagProfilePlatformImproveGameDetailsAnalytics then
		v10 = useRoactService(roactAnalyticsCommonGameEvents)
	else
		v10 = nil
	end

	local v11

	if fFlagJoinabilityCTAContextCopy then
		v11 = useLocalization({
			playTogether = TextKeys.PlayTogether,
			playTogetherSoon = TextKeys.PlayTogetherSoon
		})
	end

	local universeId = v6.universeId

	local v12 = useGetMinimizedRatingIcon
	local v13, v14

	if v12 ~= nil then
		local v15 = if universeId ~= nil then tostring(universeId) else nil
		v14, v13 = v12(v15)
	end

	local size_1300 = v5.Size.Size_1300

	React.useEffect(function()
		if not universeId then
			return
		end

		v7(module8.GetExperiencesDetails.API({ (tostring(universeId)) })):catch(function(p3)
			warn("CurrentlyPlaying: failed to fetch experience details for universeId", universeId, p3)
		end)
	end, { universeId, v7 })

	local v15 = useSelector(function(p3)
		return module6(p3, `ProfilePlatform.Games.byGameId.{tostring(universeId)}`)
	end)

	local rootPlaceId = v15 and v15.rootPlaceId
	local name = v15 and v15.name or ""
	local v16

	if FFlagProfileCurrentlyPlayingEDPFromCard or FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
		v16 = React.useCallback(function(p3)
			if rootPlaceId == nil then
				return
			end

			if fFlagProfilePlatformImproveGameDetailsAnalytics then
				v10.reportOpenGameDetailFromProfileContext(
					rootPlaceId,
					tostring(universeId),
					appPage.ProfilePlatform,
					profileId,
					p3
				)
			end

			v7(openGameDetails(tostring(universeId), v8, {
				mountAsFullView = true,
				showBackButton = true
			}))
		end, { universeId, rootPlaceId, profileId, v10, v7, v8 })
	else
		v16 = nil
	end

	local v17

	if FFlagProfileCurrentlyPlayingEDPFromCard then
		v17 = React.useCallback(function()
			v16("ProfilePlatformCurrentlyPlayingCard")
		end, { v16 })
	end

	local v18

	if FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
		v18 = React.useCallback(function()
			v16("ProfilePlatformCurrentlyPlayingThumbnail")
		end, { v16 })
	end

	local v19

	if FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
		v19 = React.useCallback(function()
			v16("ProfilePlatformCurrentlyPlayingGameName")
		end, { v16 })
	end

	local v20

	if universeId then
		v20 = getRbxThumb(thumbnailType.GameIcon, universeId, thumbnailSize.Small)
	else
		v20 = nil
	end

	local useState = React.useState
	local v21 = if v20 then ContentProvider:GetAssetFetchStatus(v20) else Enum.AssetFetchStatus.None
	local state, setState = useState(v21)

	React.useEffect(function()
		if not v20 then
			return
		end

		local connection = ContentProvider:GetAssetFetchStatusChangedSignal(v20):Connect(setState)
		return function()
			connection:Disconnect()
		end
	end, { v20 })

	local v22 = module6(
		v6,
		"ageRecommendation.ageRecommendationSummary.ageRecommendation.displayNameWithHeaderShort"
	)

	local v23 = name == "" or state == Enum.AssetFetchStatus.Loading
	local v24

	if fFlagJoinabilityCTAContextCopy and not v23 then
		if v6.joinability == "Joinable" then
			v24 = v11.playTogether
		elseif v6.joinability == "NotJoinable" then
			v24 = v11.playTogetherSoon
		end
	end

	if not universeId then
		return nil
	end

	local createElement = React.createElement
	local v26 = {
		size = UDim2.new(1, 0, 0, 0),
		backgroundTransparency = 1,
		layoutOrder = p2.layoutOrder,
		useAutomaticSizing = true
	}

	local createElement2 = React.createElement

	if not FFlagProfileCurrentlyPlayingEDPFromCard or v23 then
		v17 = nil
	end

	local v29 = {
		tag = "row align-y-center gap-medium size-full-0 auto-y padding-large stroke-standard stroke-default radius-medium bg-shift-100",
		onActivated = v17,
		stateLayer = FFlagProfileCurrentlyPlayingEDPFromCard and not v23 and { affordance = stateLayerAffordance.None } or nil
	}
	local v32

	if v23 then
		v32 = React.createElement(skeleton, {
			LayoutOrder = 1,
			Size = UDim2.fromOffset(v5.Size.Size_1000, v5.Size.Size_1000),
			Radius = radius.Small
		})
	else
		local createElement3 = React.createElement
		local v34 = {
			tag = "radius-small aspect-1-1 size-1000-1000 auto-xy align-y-center",
			LayoutOrder = 1,
			Image = v20,
			onActivated = nil,
			stateLayer = 0
		}

		if not FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
			v18 = nil
		end

		v34.onActivated = v18

		v34.stateLayer = FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail and { affordance = stateLayerAffordance.None } or nil
		v32 = createElement3(image, v34)
	end

	local createElement3 = React.createElement
	local v36

	if v23 then
		v36 = React.createElement(skeleton, {
			Size = UDim2.new(0.7, 0, 0, v5.Typography.TitleMedium.FontSize),
			Radius = radius.Small,
			LayoutOrder = 1
		})
	elseif FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
		v36 = React.createElement(view, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1,
			onActivated = v19,
			stateLayer = { affordance = stateLayerAffordance.None }
		}, {
			Label = React.createElement(text, {
				tag = "emphasis size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end",
				Text = name
			})
		})
	else
		v36 = React.createElement(text, {
			tag = "emphasis size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end",
			Text = name,
			LayoutOrder = 1
		})
	end

	local v37 = if v23 then React.createElement(skeleton, {
		Size = UDim2.new(0.5, 0, 0, v5.Typography.BodyMedium.FontSize),
		Radius = radius.Small,
		LayoutOrder = 2
	}) else React.createElement(text, {
		tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end",
		Text = v22,
		LayoutOrder = 2
	})

	local v38 = if v24 ~= nil then React.createElement(text, {
		tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end",
		Text = v24,
		LayoutOrder = 3
	}) else nil
	local v31 = {
		GameThumbnail = v32,
		TextStack = createElement3(
			view,
			{
				tag = "col align-y-center fill gap-xsmall auto-y content-default",
				LayoutOrder = 2
			},
			{
				GameTitle = v36,
				AgeRecommendationText = v37,
				JoinabilityStatusText = v38
			}
		)
	}

	if v23 then
		v14 = nil
	end

	return createElement(horizontalPageMargin, v26, {
		Content = createElement2(view, v29, appendIarcRatingIcon(v31, v14, v13, size_1300))
	})
end

return CurrentlyPlaying
