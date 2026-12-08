local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent
local React = require(parent.React)
local RoactServiceTags = require(parent.RoactServiceTags)
local RoactAnalyticsCommonGameEvents = RoactServiceTags.RoactAnalyticsCommonGameEvents
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local RoactUtils = require(parent.RoactUtils)
local useEffectOnMount = RoactUtils.Hooks.useEffectOnMount
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation

local GameDetail = require(parent.GameDetail)
local OpenGameDetails = GameDetail.OpenGameDetails
local UIBlox = require(parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local getIconSize = UIBlox.App.ImageSet.getIconSize
local PlayerContext = UIBlox.App.Indicator.PlayerContext

local Presence = require(ProfilePlatform.Rodux.Presence)
local PresenceType = Presence.Enums.PresenceType

local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local convertPresenceEnum = require(ProfilePlatform.Utils.convertPresenceEnum)

local SharedFlags = require(parent.SharedFlags)
local FFlagProfilePlatformImproveGameDetailsAnalytics = SharedFlags.FFlagProfilePlatformImproveGameDetailsAnalytics
local FriendsCommon = require(parent.FriendsCommon)
local useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId
local DataHydration = require(parent.DataHydration)
local v = DataHydration.Presence.PresenceStore.get()

local v2 = {
	userPresenceType = PresenceType.Offline,
	lastLocation = "",
	universeId = "",
	placeId = ""
}

local v3 = { skipFetch = true }

local v4 = {
	[Enums.PresenceTypes.Offline] = Images["component_assets/circle_26_stroke_3"],
	[Enums.PresenceTypes.Online] = Images["component_assets/circle_16"],
	[Enums.PresenceTypes.InGame] = Images["icons/menu/games_small"],
	[Enums.PresenceTypes.InStudio] = Images["icons/logo/studiologo_small"]
}

local function contextualPresence(p)
	local v5 = useDispatch()
	local v6 = useNavigation()
	local v7 = useStyle()
	local v8 = useProfileAnalyticsContext()
	local v9

	if FFlagProfilePlatformImproveGameDetailsAnalytics then
		v9 = useRoactService(RoactAnalyticsCommonGameEvents)
	else
		v9 = nil
	end

	local ref = React.useRef(false)

	local profileId = useProfileWrapperContext().profileId

	useEffectOnMount(function()
		v.RefreshPresenceByUserId((tostring(profileId)))
	end)
	local v10, v11 = useGetPresenceByUserId(profileId, v3)

	local v12 = v10 or p.presenceInfoOverride or v2

	React.useEffect(function()
		if ref.current or v11 ~= "Ready" and v11 ~= "Failed" then
			return
		end

		ref.current = true

		local userPresenceType = v12.userPresenceType
		local v13

		if v12.universeId then
			v13 = tonumber(v12.universeId)
		end

		local presenceType = convertPresenceEnum(userPresenceType, v13)

		v8.fireAnalyticsEvent(EventNames.ProfilePresenceLoaded, {
			presenceType = presenceType,
			universeId = v12.universeId
		})
	end, { v12, v11, v8 })

	local userPresenceType = v12.userPresenceType
	local v13

	if v12.universeId then
		v13 = tonumber(v12.universeId)
	end

	local v14 = convertPresenceEnum(userPresenceType, v13)

	local text = v12.lastLocation
	local universeId = v12.universeId

	local v15 = React.useCallback(function()
		v8.fireAnalyticsEvent(EventNames.GameDetailsButton)

		if FFlagProfilePlatformImproveGameDetailsAnalytics then
			v9.reportOpenGameDetailFromProfileContext(
				v12.placeId,
				v12.universeId,
				AppPage.ProfilePlatform,
				profileId,
				"ProfilePlatformContextualPresence"
			)
		end

		v5(OpenGameDetails(universeId, v6, { mountAsFullView = true, showBackButton = true }))
	end, { universeId, v6, v8 })

	local v16 = useLocalization({
		[Enums.PresenceTypes.Online] = TextKeys.Online,
		[Enums.PresenceTypes.Offline] = TextKeys.Offline,
		[Enums.PresenceTypes.InStudio] = TextKeys.InStudio
	})

	local onActivated = nil
	local icon, color, transparency, textColorStyle, v17

	if v12 then
		if v14 == Enums.PresenceTypes.Online then
			icon = v4[Enums.PresenceTypes.Online]
			color = v7.Theme.OnlineStatus.Color
			transparency = v7.Theme.OnlineStatus.Transparency
			text = v16.Online
			textColorStyle = v7.Theme.TextMuted
			v17 = 12
		elseif v14 == Enums.PresenceTypes.InGame then
			icon = v4[Enums.PresenceTypes.InGame]
			color = v7.Theme.IconEmphasis.Color
			transparency = v7.Theme.IconEmphasis.Transparency

			textColorStyle = v7.Theme.TextEmphasis
			v17 = getIconSize(IconSize.Small)
			onActivated = v15
		elseif v14 == Enums.PresenceTypes.InStudio then
			icon = v4[Enums.PresenceTypes.InStudio]
			color = v7.Theme.TextDefault.Color
			transparency = v7.Theme.TextDefault.Transparency
			text = v16.InStudio
			textColorStyle = v7.Theme.TextMuted
			v17 = getIconSize(IconSize.Small)
		else
			icon = v4[Enums.PresenceTypes.Offline]
			color = v7.Theme.OfflineStatus.Color
			transparency = v7.Theme.OfflineStatus.Transparency

			text = v16.Offline
			textColorStyle = v7.Theme.TextMuted
			v17 = 12
		end
	else
		text = nil
	end

	return React.createElement(PlayerContext, {
		fontStyle = v7.Font.CaptionBody,
		icon = icon,
		iconColor = color,
		iconSize = UDim2.fromOffset(v17, v17),
		iconTransparency = transparency,
		layoutOrder = 2,
		text = text,
		textColorStyle = textColorStyle,
		onActivated = onActivated
	})
end

return contextualPresence
