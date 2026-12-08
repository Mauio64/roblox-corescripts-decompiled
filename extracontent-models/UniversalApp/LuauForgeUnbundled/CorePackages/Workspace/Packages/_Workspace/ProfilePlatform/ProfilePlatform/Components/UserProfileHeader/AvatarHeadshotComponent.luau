local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Foundation")
local userTile = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UserTile").UserTile
local layoutMode = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UserTile").LayoutMode
local iconsactionseditcopy = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/FoundationImages").Images["icons/actions/edit/copy"]
local Constants = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Constants")
local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local useCurrentProfileFriendStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useCurrentProfileFriendStatus")
local convertToFoundationPresenceEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SocialCommon").Utils.convertToFoundationPresenceEnum
local useDynamicSizeMargin = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useDynamicSizeMargin")
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Localization").Hooks.useLocalization
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils").Hooks.RoactRodux.useDispatch
local useLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks").useLocalUserId

local default = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ExternalContentSharingProtocol").ExternalContentSharingProtocol.default
local contexts = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SocialLuaAnalytics").Analytics.Enums.Contexts
local setCurrentToastMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ToastRodux").Actions.SetCurrentToastMessage
local TextKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/TextKeys")

local fFlagEnableFontStylisticAlternativesOnSocialScreens = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableFontStylisticAlternativesOnSocialScreens
local fFlagEnableBlackbirdCheck = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableBlackbirdCheck
local fFlagDisableCopyUsernameOnConsole = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagDisableCopyUsernameOnConsole
local fFlagEnableUserRecentActivityEntryPoint = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableUserRecentActivityEntryPoint
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Responsive")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppEnums").AppPage
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Navigation").useNavigation

local fFlagProfilePlatformUniformIdentityBadgeSize = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfilePlatformUniformIdentityBadgeSize
local fFlagTrustedFriendStarEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagTrustedFriendStarEnabled

local useIsRobloxSubscriber = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UserProfiles").Hooks.useIsRobloxSubscriber

local getBuilderIconForCurrentPlatform = Foundation.Utility.getBuilderIconForCurrentPlatform

local function AvatarHeadshotComponent(props)
	local v5 = useTokens()
	local v6 = fFlagTrustedFriendStarEnabled and props.showInsignia == true
	local v7, v8 = useDynamicSizeMargin()
	local v9 = useLocalUserId()

	local userId = props.userId
	local v10 = userId == tostring(v9)
	local v11

	if not (v10 or not props.userPresenceType) then
		v11 = convertToFoundationPresenceEnum(props.userPresenceType)
	end

	local v12

	if props.username and props.username ~= "" then
		if fFlagEnableFontStylisticAlternativesOnSocialScreens then
			v12 = `<font features="zero, ss03">@{props.username}</font>`
		else
			v12 = "@" .. props.username
		end
	else
		v12 = ""
	end

	local v13 = useDispatch()
	local v14 = useLocalization({
		usernameCopied = TextKeys.UsernameCopied,
		viewRecentActivity = TextKeys.ViewRecentActivity
	})

	local v15 = React.useMemo(function()
		return getBuilderIconForCurrentPlatform()
	end, {})

	local v16 = if fFlagEnableBlackbirdCheck then useIsRobloxSubscriber(userId) else nil
	local v17

	if fFlagDisableCopyUsernameOnConsole then
		v17 = Responsive.usePreferredInput() == Responsive.Input.Directional
	else
		v17 = false
	end

	local v18 = if fFlagEnableUserRecentActivityEntryPoint then useCurrentProfileFriendStatus() else nil
	local v19

	if fFlagEnableUserRecentActivityEntryPoint then
		v19 = v10 or v18 == Enums.FriendStatus.Friends
	else
		v19 = false
	end

	local v20 = if fFlagEnableUserRecentActivityEntryPoint then useNavigation() else nil
	local v21

	if fFlagEnableUserRecentActivityEntryPoint then
		v21 = React.useCallback(function()
			v20.navigate(appPage.UserRecentActivity, {
				userId = props.userId,
				primaryName = props.primaryName
			})
		end, { v20, props.userId, props.primaryName })
	end

	local v22 = React.useCallback(function()
		default:setClipboardText({
			context = contexts.ProfileCard,
			text = props.username
		})

		v13(setCurrentToastMessage({
			toastMessage = v14.usernameCopied,
			isLocalized = true,
			toastIcon = iconsactionseditcopy
		}))
	end)

	local createElement = React.createElement
	local v24 = {
		Size = UDim2.new(1, 0, 0, Constants.AVATAR_HEADSHOT_HEIGHT),
		Position = UDim2.new(0, 0, 0, -(Constants.AVATAR_HEADSHOT_HEIGHT / 2) - v5.Gap.Large),
		LayoutOrder = props.layoutOrder,
		BackgroundTransparency = 1,
		[React.Change.AbsoluteSize] = v8
	}
	local v25 = {
		UIPadding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, v7),
			PaddingRight = UDim.new(0, v7)
		}),
		UserTile = 0
	}

	local createElement2 = React.createElement
	local v27 = {
		layoutOrder = 1,
		userId = props.userId,
		title = props.primaryName,
		isVerified = props.isVerified,
		isPremium = props.isPremium,
		isRobloxAdmin = props.isRobloxAdmin,
		badgeSize = 0,
		subtitle = 0,
		contextualInfo = 0,
		contextualInfoIcon = 0,
		layoutMode = 0,
		userPresenceType = 0,
		titleStyle = 0,
		subtitleStyle = 0,
		onSubtitleClicked = 0,
		trustedConnectionIndicatorEnabled = true,
		isRobloxSubscriber = 0,
		extraInfo = 0,
		onExtraInfoClicked = 0,
		showInsignia = 0,
		showTrustedLabel = 0
	}

	local v28 = if fFlagProfilePlatformUniformIdentityBadgeSize or v6 then Foundation.Enums.IconSize.Medium else nil
	v27.badgeSize = v28

	v27.subtitle = v12
	v27.contextualInfo = props.platformName
	v27.contextualInfoIcon = v15
	v27.layoutMode = layoutMode.wide
	v27.userPresenceType = v11
	v27.titleStyle = v5.Typography.HeadingSmall
	v27.subtitleStyle = v5.Typography.BodyMedium

	if v17 then
		v22 = nil
	end

	v27.onSubtitleClicked = v22

	if not fFlagEnableBlackbirdCheck then
		v16 = nil
	end

	v27.isRobloxSubscriber = v16
	local v29 = if v19 then v14.viewRecentActivity else nil
	v27.extraInfo = v29

	if not v19 then
		v21 = nil
	end

	v27.onExtraInfoClicked = v21
	v27.showInsignia = v6 and true or nil
	v27.showTrustedLabel = if v6 then false else nil
	v25.UserTile = createElement2(userTile, v27)
	return createElement("Frame", v24, v25)
end

return AvatarHeadshotComponent
