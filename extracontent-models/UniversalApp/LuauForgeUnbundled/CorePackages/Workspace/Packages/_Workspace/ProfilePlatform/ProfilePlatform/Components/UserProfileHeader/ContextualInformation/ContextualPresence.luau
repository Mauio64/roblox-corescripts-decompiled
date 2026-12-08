local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local roactAnalyticsCommonGameEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactServiceTags").RoactAnalyticsCommonGameEvents
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks").useRoactService

local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppEnums").AppPage
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils")
local useEffectOnMount = RoactUtils.Hooks.useEffectOnMount
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Navigation").useNavigation

local openGameDetails = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/GameDetail").OpenGameDetails
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UIBlox")
local useStyle = UIBlox.Core.Style.useStyle
local images = UIBlox.App.ImageSet.Images
local iconSize = UIBlox.App.ImageSet.Enum.IconSize
local getIconSize = UIBlox.App.ImageSet.getIconSize
local playerContext = UIBlox.App.Indicator.PlayerContext

local presenceType = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Rodux/Presence").Enums.PresenceType

local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Localization").Hooks.useLocalization
local TextKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/TextKeys")
local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local useProfileAnalyticsContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileAnalyticsContext")
local EventNames = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Analytics/EventNames")
local useProfileWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileWrapperContext")
local convertPresenceEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Utils/convertPresenceEnum")

local fFlagProfilePlatformImproveGameDetailsAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfilePlatformImproveGameDetailsAnalytics
local useGetPresenceByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/FriendsCommon").Hooks.useGetPresenceByUserId
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/DataHydration").Presence.PresenceStore.get()

local v6 = {
	userPresenceType = presenceType.Offline,
	lastLocation = "",
	universeId = "",
	placeId = ""
}

local v7 = { skipFetch = true }

local v8 = {
	[Enums.PresenceTypes.Offline] = images["component_assets/circle_26_stroke_3"],
	[Enums.PresenceTypes.Online] = images["component_assets/circle_16"],
	[Enums.PresenceTypes.InGame] = images["icons/menu/games_small"],
	[Enums.PresenceTypes.InStudio] = images["icons/logo/studiologo_small"]
}

local function contextualPresence(p2)
	local v9 = useDispatch()
	local v10 = useNavigation()
	local v11 = useStyle()
	local v12 = useProfileAnalyticsContext()
	local v13

	if fFlagProfilePlatformImproveGameDetailsAnalytics then
		v13 = useRoactService(roactAnalyticsCommonGameEvents)
	else
		v13 = nil
	end

	local ref = React.useRef(false)

	local profileId = useProfileWrapperContext().profileId

	useEffectOnMount(function()
		v5.RefreshPresenceByUserId((tostring(profileId)))
	end)
	local v14, v15 = useGetPresenceByUserId(profileId, v7)

	local v16 = v14 or p2.presenceInfoOverride or v6

	React.useEffect(function()
		if ref.current or v15 ~= "Ready" and v15 ~= "Failed" then
			return
		end

		ref.current = true

		local userPresenceType = v16.userPresenceType
		local v18 = if v16.universeId then tonumber(v16.universeId) else nil
		local v19 = convertPresenceEnum(userPresenceType, v18)

		v12.fireAnalyticsEvent(EventNames.ProfilePresenceLoaded, {
			presenceType = v19,
			universeId = v16.universeId
		})
	end, { v16, v15, v12 })

	local userPresenceType = v16.userPresenceType
	local v18 = if v16.universeId then tonumber(v16.universeId) else nil
	local v19 = convertPresenceEnum(userPresenceType, v18)

	local v20 = v16.lastLocation
	local universeId = v16.universeId

	local v21 = React.useCallback(function()
		v12.fireAnalyticsEvent(EventNames.GameDetailsButton)

		if fFlagProfilePlatformImproveGameDetailsAnalytics then
			v13.reportOpenGameDetailFromProfileContext(
				v16.placeId,
				v16.universeId,
				appPage.ProfilePlatform,
				profileId,
				"ProfilePlatformContextualPresence"
			)
		end

		v9(openGameDetails(universeId, v10, {
			mountAsFullView = true,
			showBackButton = true
		}))
	end, { universeId, v10, v12 })

	local v24 = useLocalization({
		[Enums.PresenceTypes.Online] = TextKeys.Online,
		[Enums.PresenceTypes.Offline] = TextKeys.Offline,
		[Enums.PresenceTypes.InStudio] = TextKeys.InStudio
	})

	local v25 = nil
	local v26, color, transparency, v27, v28

	if v16 then
		if v19 == Enums.PresenceTypes.Online then
			v26 = v8[Enums.PresenceTypes.Online]
			color = v11.Theme.OnlineStatus.Color
			transparency = v11.Theme.OnlineStatus.Transparency
			v20 = v24.Online
			v27 = v11.Theme.TextMuted
			v28 = 12
		elseif v19 == Enums.PresenceTypes.InGame then
			v26 = v8[Enums.PresenceTypes.InGame]
			color = v11.Theme.IconEmphasis.Color
			transparency = v11.Theme.IconEmphasis.Transparency

			v27 = v11.Theme.TextEmphasis
			v28 = getIconSize(iconSize.Small)
			v25 = v21
		elseif v19 == Enums.PresenceTypes.InStudio then
			v26 = v8[Enums.PresenceTypes.InStudio]
			color = v11.Theme.TextDefault.Color
			transparency = v11.Theme.TextDefault.Transparency
			v20 = v24.InStudio
			v27 = v11.Theme.TextMuted
			v28 = getIconSize(iconSize.Small)
		else
			v26 = v8[Enums.PresenceTypes.Offline]
			color = v11.Theme.OfflineStatus.Color
			transparency = v11.Theme.OfflineStatus.Transparency

			v20 = v24.Offline
			v27 = v11.Theme.TextMuted
			v28 = 12
		end
	else
		v20 = nil
	end

	return React.createElement(playerContext, {
		fontStyle = v11.Font.CaptionBody,
		icon = v26,
		iconColor = color,
		iconSize = UDim2.fromOffset(v28, v28),
		iconTransparency = transparency,
		layoutOrder = 2,
		text = v20,
		textColorStyle = v27,
		onActivated = v25
	})
end

return contextualPresence
