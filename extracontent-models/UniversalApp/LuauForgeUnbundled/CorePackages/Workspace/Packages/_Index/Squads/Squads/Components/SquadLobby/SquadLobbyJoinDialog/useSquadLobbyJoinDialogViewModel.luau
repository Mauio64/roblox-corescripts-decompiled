local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/Foundation")
local ExperienceService = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/ExperienceService")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/FocusNavigationUtils")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/InputHandlers")
require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/ReactFocusNavigation")
local UserProfiles = require("@game/CorePackages/Workspace/Packages/_Index/Squads/UserProfiles")
local useVoiceStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/CrossExperienceVoice").Hooks.useVoiceStatus

local dependencies = require("@game/CorePackages/Workspace/Packages/_Index/Squads/Squads/dependencies")
local SquadPartySheetActionEnum = require("@game/CorePackages/Workspace/Packages/_Index/Squads/Squads/Enums/SquadPartySheetActionEnum")

local EventNames = require("@game/CorePackages/Workspace/Packages/_Index/Squads/SquadsCore/EventNames")

local squadExternalContractContext = require("@game/CorePackages/Workspace/Packages/_Index/Squads/SquadsCore/SquadExternalContractProvider").SquadExternalContractContext
local squadLocationEnum = require("@game/CorePackages/Workspace/Packages/_Index/Squads/SquadsCore/Enums").SquadLocationEnum
local useCurrentSquadParentChannelId = require("@game/CorePackages/Workspace/Packages/_Index/Squads/SquadsCore/Hooks").useCurrentSquadParentChannelId

require("@game/CorePackages/Workspace/Packages/_Index/Squads/Squads/Components/SquadLobby/SquadLobbyJoinDialog/SquadLobbyJoinDialogView")
local SquadLobbyRatingIcon = require("@game/CorePackages/Workspace/Packages/_Index/Squads/Squads/Components/SquadLobby/SquadLobbyJoinDialog/SquadLobbyRatingIcon")
local isPresenceJoinable = require("@game/CorePackages/Workspace/Packages/_Index/Squads/Squads/Common/isPresenceJoinable")

local FFlagExperienceGuidelinesRatingDisplayStore = require("@game/CorePackages/Workspace/Packages/_Index/Squads/DataHydration/FFlagExperienceGuidelinesRatingDisplayStore")

local useGetRatingDisplayByUniverseId = if FFlagExperienceGuidelinesRatingDisplayStore then require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/SocialCommon").Hooks.useGetRatingDisplayByUniverseId else nil

local fFlagSquadLaunchExperienceMobileFix = dependencies.SharedFlags.FFlagSquadLaunchExperienceMobileFix
local fFlagGameJoinRatingContextParams = dependencies.SharedFlags.FFlagGameJoinRatingContextParams
local useLocalization = dependencies.Hooks.useLocalization
local useSelector = dependencies.Hooks.useSelector

local fFlagSquadsPresenceStoreMigration = require("@game/CorePackages/Workspace/Packages/_Index/Squads/SquadsCore/Flags").FFlagSquadsPresenceStoreMigration
local useGetPresenceByUserId

if fFlagSquadsPresenceStoreMigration then
	useGetPresenceByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/FriendsCommon").Hooks.useGetPresenceByUserId
else
	useGetPresenceByUserId = nil
end

local gameParams = ExperienceService.GameParams
local experienceService = ExperienceService.ExperienceService
local getRbxThumb = Foundation.Utility.getRbxThumb
local thumbnailSize = Foundation.Enums.ThumbnailSize
local thumbnailType = Foundation.Enums.ThumbnailType

local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLastInputMode = FocusNavigationUtils.useLastInputMode

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function nonEmpty(p2)
	if p2 == nil or p2 == "" then
		return nil
	end

	return (tostring(p2))
end

local function useSquadLobbyJoinDialogViewModel(props)
	local userId = props.userId
	local onClose = props.onClose
	local v5 = React.useContext(squadExternalContractContext)
	local v6 = useVoiceStatus()
	local v7 = useCurrentSquadParentChannelId() or ""

	local v8 = React.useCallback(function(p2)
		return p2.Squad.Presence.byUserId[userId]
	end, { userId })
	local v9

	if fFlagSquadsPresenceStoreMigration then
		v9 = useGetPresenceByUserId(userId)
	else
		v9 = useSelector(v8)
	end

	local placeId

	if v9 then
		local placeId2 = v9.placeId
		local v10 = if not (placeId2 == nil or placeId2 == "") then tostring(placeId2) else nil

		placeId = if v10 then v9.placeId else nil
	else
		placeId = nil
	end

	local v10 = isPresenceJoinable(v9)
	local v11

	if v9 then
		local rootPlaceId = v9.rootPlaceId

		if not (rootPlaceId == nil or rootPlaceId == "") then
			v11 = tostring(rootPlaceId)
		end

		if not v11 then
			local placeId2 = v9.placeId
			v11 = if not (placeId2 == nil or placeId2 == "") then tostring(placeId2) else nil
		end
	else
		v11 = v9
	end

	local v12

	if v9 then
		local lastLocation = v9.lastLocation

		if not (lastLocation == nil or lastLocation == "") then
			v12 = tostring(lastLocation)
		end
	else
		v12 = v9
	end

	local v13

	if fFlagGameJoinRatingContextParams then
		if v9 then
			local universeId = v9.universeId
			v13 = if not (universeId == nil or universeId == "") then tostring(universeId) else nil
		else
			v13 = v9
		end
	else
		v13 = nil
	end

	local v14

	if FFlagExperienceGuidelinesRatingDisplayStore then
		if v9 then
			local universeId = v9.universeId
			v9 = if not (universeId == nil or universeId == "") then tostring(universeId) else nil
		end

		v14 = useGetRatingDisplayByUniverseId(v9)
	end

	local minimizedIconVariant = if type(v14) == "table" then v14.minimizedIconVariant else nil

	local v15 = UserProfiles.Hooks.useUserProfilesFetch({
		userIds = { userId },
		query = UserProfiles.Queries.userProfilesCombinedNameByUserIds
	})

	local v16 = if v15.data then UserProfiles.Selectors.getCombinedNameFromId(v15.data, userId) else nil

	local v17 = useLocalization({
		inExperience = "Common.Presence.Label.InExperience",
		isPlaying = "Feature.Friends.Text.IsPlaying",
		join = "Feature.Profile.Action.JoinGame",
		viewProfile = "Feature.Profile.Action.ViewProfile"
	})

	local ref = React.useRef(false)
	React.useEffect(function()
		if v10 then
			ref.current = true
		elseif ref.current then
			onClose()
		end
	end, { v10, onClose })

	local v18 = React.useCallback(function()
		onClose()

		if props.isInExperience and fFlagSquadLaunchExperienceMobileFix then
			game:Shutdown()
		end

		local v19 = v5.squadLocation == squadLocationEnum.UniversalApp and "SquadLobbyFromUA"
			or v5.squadLocation == squadLocationEnum.InExperience and "SquadLobbyFromInExp"
			or "SquadLobby"

		local v20 = gameParams.fromUserId(userId, placeId)

		if v13 then
			v20.universeId = v13
		end

		experienceService:LaunchExperience(v20, v19, nil)
	end, { placeId, onClose, props.isInExperience, v5.squadLocation, userId, v13 })

	local v19 = React.useCallback(function()
		v5.fireSquadAnalytics(EventNames.PartySheetAction, {
			parentChannelId = v7,
			actionType = SquadPartySheetActionEnum.ViewProfileButtonClicked,
			voiceStatus = v6
		})

		onClose()
		props.openViewProfile(userId)
	end, { v5.fireSquadAnalytics, v7, v6, onClose, props.openViewProfile, userId })

	local v20 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					onClose()
					object:cancel()
				end)
			}
		}
	end, { onClose })

	local v21 = useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		eventMap = navigateBacks,
		eventHandlers = v20
	})

	local v22 = useLastInputMode() == "Focus"

	local v23 = {
		userId = tonumber(userId) or 0,
		gameImage = 0,
		playerName = 0,
		isPlayingText = 0,
		experienceName = 0,
		joinText = 0,
		onJoin = 0,
		viewProfileText = 0,
		onViewProfile = 0,
		onClose = 0,
		rating = 0,
		isWideMode = 0,
		dialogRef = 0,
		testId = 0
	}

	local v24 = if v11 then getRbxThumb(thumbnailType.GameThumbnail, v11, thumbnailSize.Large) else nil
	v23.gameImage = v24
	local v25 = if v16 ~= nil and v16 ~= "" then tostring(v16) else nil

	v23.playerName = v25
	v23.isPlayingText = v17.isPlaying
	v23.experienceName = v12 or v17.inExperience
	v23.joinText = v17.join
	v23.onJoin = v18
	local v26 = if not props.isInExperience then v17.viewProfile else nil
	v23.viewProfileText = v26

	if props.isInExperience then
		v19 = nil
	end

	v23.onViewProfile = v19
	v23.onClose = if not v22 then onClose else nil

	local v28 = if type(minimizedIconVariant) == "table" and type(minimizedIconVariant.contentId) == "string" and minimizedIconVariant.contentId ~= "" and type(minimizedIconVariant.aspectRatio) == "number" and minimizedIconVariant.aspectRatio > 0 then React.createElement(SquadLobbyRatingIcon, {
		image = minimizedIconVariant.contentId,
		aspectRatio = minimizedIconVariant.aspectRatio
	}) else nil
	v23.rating = v28

	v23.isWideMode = props.isWideMode
	v23.dialogRef = v21
	v23.testId = `--social-squad-lobby-join-dialog-{userId}`
	return v23
end

return useSquadLobbyJoinDialogViewModel
