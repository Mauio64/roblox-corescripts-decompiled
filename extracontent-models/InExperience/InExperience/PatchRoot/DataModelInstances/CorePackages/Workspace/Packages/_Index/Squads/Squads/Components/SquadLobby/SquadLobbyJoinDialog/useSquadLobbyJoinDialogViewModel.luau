local Squads = script:FindFirstAncestor("Squads")
local parent = Squads.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local ExperienceService = require(parent.ExperienceService)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local InputHandlers = require(parent.InputHandlers)
require(parent.ReactFocusNavigation)
local UserProfiles = require(parent.UserProfiles)
local CrossExperienceVoice = require(parent.CrossExperienceVoice)
local useVoiceStatus = CrossExperienceVoice.Hooks.useVoiceStatus

local dependencies = require(Squads.dependencies)
local SquadPartySheetActionEnum = require(Squads.Enums.SquadPartySheetActionEnum)

local EventNames = require(parent.SquadsCore.EventNames)

local SquadExternalContractProvider = require(parent.SquadsCore.SquadExternalContractProvider)
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local Enums = require(parent.SquadsCore.Enums)
local SquadLocationEnum = Enums.SquadLocationEnum
local Hooks = require(parent.SquadsCore.Hooks)
local useCurrentSquadParentChannelId = Hooks.useCurrentSquadParentChannelId

require(script.Parent.SquadLobbyJoinDialogView)
local SquadLobbyRatingIcon = require(script.Parent.SquadLobbyRatingIcon)
local isPresenceJoinable = require(Squads.Common.isPresenceJoinable)

local FFlagExperienceGuidelinesRatingDisplayStore = require(parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local useGetRatingDisplayByUniverseId

if FFlagExperienceGuidelinesRatingDisplayStore then
	local SocialCommon = require(parent.SocialCommon)
	useGetRatingDisplayByUniverseId = SocialCommon.Hooks.useGetRatingDisplayByUniverseId
else
	useGetRatingDisplayByUniverseId = nil
end

local fFlagSquadLaunchExperienceMobileFix = dependencies.SharedFlags.FFlagSquadLaunchExperienceMobileFix
local fFlagGameJoinRatingContextParams = dependencies.SharedFlags.FFlagGameJoinRatingContextParams
local useLocalization = dependencies.Hooks.useLocalization
local useSelector = dependencies.Hooks.useSelector

local Flags = require(parent.SquadsCore.Flags)
local FFlagSquadsPresenceStoreMigration = Flags.FFlagSquadsPresenceStoreMigration
local useGetPresenceByUserId

if FFlagSquadsPresenceStoreMigration then
	local FriendsCommon = require(parent.FriendsCommon)
	useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId
else
	useGetPresenceByUserId = nil
end

local GameParams = ExperienceService.GameParams
local experienceService = ExperienceService.ExperienceService
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLastInputMode = FocusNavigationUtils.useLastInputMode

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function nonEmpty(p) -- 7 equivalent calls inferred from this helper
	if p == nil or p == "" then
		return nil
	end

	return (tostring(p))
end

local function useSquadLobbyJoinDialogViewModel(props)
	local userId = props.userId
	local onClose = props.onClose
	local v = React.useContext(SquadExternalContractContext)
	local voiceStatus = useVoiceStatus()
	local parentChannelId = useCurrentSquadParentChannelId() or ""

	local v2 = React.useCallback(function(p)
		return p.Squad.Presence.byUserId[userId]
	end, { userId })
	local v3

	if FFlagSquadsPresenceStoreMigration then
		v3 = useGetPresenceByUserId(userId)
	else
		v3 = useSelector(v2)
	end

	local placeId

	if v3 then
		if nonEmpty(v3.placeId) then -- inferred equivalent call
			placeId = v3.placeId
		else
			placeId = nil
		end
	else
		placeId = nil
	end

	local presenceJoinable = isPresenceJoinable(v3)
	local v4

	if v3 then
		v4 = nonEmpty(v3.rootPlaceId) or nonEmpty(v3.placeId) -- inferred equivalent call
	else
		v4 = v3
	end

	local v5

	if v3 then
		v5 = nonEmpty(v3.lastLocation) -- inferred equivalent call
	else
		v5 = v3
	end

	local universeId

	if fFlagGameJoinRatingContextParams then
		if v3 then
			universeId = nonEmpty(v3.universeId) -- inferred equivalent call
		else
			universeId = v3
		end
	else
		universeId = nil
	end

	local v6

	if FFlagExperienceGuidelinesRatingDisplayStore then
		if v3 then
			v3 = nonEmpty(v3.universeId) -- inferred equivalent call
		end

		v6 = useGetRatingDisplayByUniverseId(v3)
	end

	local minimizedIconVariant

	if type(v6) == "table" then
		minimizedIconVariant = v6.minimizedIconVariant
	end

	local v7 = UserProfiles.Hooks.useUserProfilesFetch({
		userIds = { userId },
		query = UserProfiles.Queries.userProfilesCombinedNameByUserIds
	})
	local v8

	if v7.data then
		v8 = UserProfiles.Selectors.getCombinedNameFromId(v7.data, userId)
	end

	local v9 = useLocalization({
		inExperience = "Common.Presence.Label.InExperience",
		isPlaying = "Feature.Friends.Text.IsPlaying",
		join = "Feature.Profile.Action.JoinGame",
		viewProfile = "Feature.Profile.Action.ViewProfile"
	})

	local ref = React.useRef(false)
	React.useEffect(function()
		if presenceJoinable then
			ref.current = true
		elseif ref.current then
			onClose()
		end
	end, { presenceJoinable, onClose })

	local onJoin = React.useCallback(function()
		onClose()

		if props.isInExperience and fFlagSquadLaunchExperienceMobileFix then
			game:Shutdown()
		end

		local v10 = v.squadLocation == SquadLocationEnum.UniversalApp and "SquadLobbyFromUA"
			or v.squadLocation == SquadLocationEnum.InExperience and "SquadLobbyFromInExp"
			or "SquadLobby"

		local v11 = GameParams.fromUserId(userId, placeId)

		if universeId then
			v11.universeId = universeId
		end

		experienceService:LaunchExperience(v11, v10, nil)
	end, { placeId, onClose, props.isInExperience, v.squadLocation, userId, universeId })

	local onViewProfile = React.useCallback(function()
		v.fireSquadAnalytics(EventNames.PartySheetAction, {
			parentChannelId = parentChannelId,
			actionType = SquadPartySheetActionEnum.ViewProfileButtonClicked,
			voiceStatus = voiceStatus
		})

		onClose()
		props.openViewProfile(userId)
	end, {
		v.fireSquadAnalytics,
		parentChannelId,
		voiceStatus,
		onClose,
		props.openViewProfile,
		userId
	})

	local eventHandlers = React.useMemo(function()
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					onClose()
					object:cancel()
				end)
			}
		}
	end, { onClose })

	local dialogRef = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})

	local v10 = useLastInputMode() == "Focus"

	local v11 = {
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
	local gameImage

	if v4 then
		gameImage = getRbxThumb(ThumbnailType.GameThumbnail, v4, ThumbnailSize.Large)
	end

	v11.gameImage = gameImage
	v11.playerName = nonEmpty(v8) -- inferred equivalent call
	v11.isPlayingText = v9.isPlaying
	v11.experienceName = v5 or v9.inExperience
	v11.joinText = v9.join
	v11.onJoin = onJoin
	local viewProfileText

	if not props.isInExperience then
		viewProfileText = v9.viewProfile
	end

	v11.viewProfileText = viewProfileText

	if props.isInExperience then
		onViewProfile = nil
	end

	v11.onViewProfile = onViewProfile
	local onClose2

	if not v10 then
		onClose2 = onClose
	end

	v11.onClose = onClose2
	local rating

	if
		type(minimizedIconVariant) == "table"
		and type(minimizedIconVariant.contentId) == "string"
		and minimizedIconVariant.contentId ~= ""
		and type(minimizedIconVariant.aspectRatio) == "number"
		and minimizedIconVariant.aspectRatio > 0
	then
		rating = React.createElement(SquadLobbyRatingIcon, {
			image = minimizedIconVariant.contentId,
			aspectRatio = minimizedIconVariant.aspectRatio
		})
	end

	v11.rating = rating

	v11.isWideMode = props.isWideMode
	v11.dialogRef = dialogRef
	v11.testId = `--social-squad-lobby-join-dialog-{userId}`
	return v11
end

return useSquadLobbyJoinDialogViewModel
