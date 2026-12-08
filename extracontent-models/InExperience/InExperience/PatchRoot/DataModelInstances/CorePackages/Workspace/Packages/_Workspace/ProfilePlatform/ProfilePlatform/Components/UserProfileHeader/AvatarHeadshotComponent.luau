local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local UserTile = require(parent.UserTile)
local userTile = UserTile.UserTile
local UserTile2 = require(parent.UserTile)
local LayoutMode = UserTile2.LayoutMode
local FoundationImages = require(parent.FoundationImages)
local iconsactionseditcopy = FoundationImages.Images["icons/actions/edit/copy"]
local Constants = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)
local useCurrentProfileFriendStatus = require(ProfilePlatform.Hooks.useCurrentProfileFriendStatus)
local SocialCommon = require(parent.SocialCommon)
local convertToFoundationPresenceEnum = SocialCommon.Utils.convertToFoundationPresenceEnum
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local useTokens = Foundation.Hooks.useTokens
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useLocalUserId = RobloxAppHooks.useLocalUserId

local ExternalContentSharingProtocol = require(parent.ExternalContentSharingProtocol)
local default = ExternalContentSharingProtocol.ExternalContentSharingProtocol.default
local SocialLuaAnalytics = require(parent.SocialLuaAnalytics)
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local ToastRodux = require(parent.ToastRodux)
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local TextKeys = require(ProfilePlatform.Common.TextKeys)

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableFontStylisticAlternativesOnSocialScreens = SharedFlags.FFlagEnableFontStylisticAlternativesOnSocialScreens
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlags2.FFlagEnableBlackbirdCheck
local SharedFlags3 = require(parent.SharedFlags)
local FFlagDisableCopyUsernameOnConsole = SharedFlags3.FFlagDisableCopyUsernameOnConsole
local SharedFlags4 = require(parent.SharedFlags)
local FFlagEnableUserRecentActivityEntryPoint = SharedFlags4.FFlagEnableUserRecentActivityEntryPoint
local Responsive = require(parent.Responsive)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation

local SharedFlags5 = require(parent.SharedFlags)
local FFlagProfilePlatformUniformIdentityBadgeSize = SharedFlags5.FFlagProfilePlatformUniformIdentityBadgeSize
local SharedFlags6 = require(parent.SharedFlags)
local FFlagTrustedFriendStarEnabled = SharedFlags6.FFlagTrustedFriendStarEnabled

local UserProfiles = require(parent.UserProfiles)
local useIsRobloxSubscriber = UserProfiles.Hooks.useIsRobloxSubscriber

local getBuilderIconForCurrentPlatform = Foundation.Utility.getBuilderIconForCurrentPlatform

local function AvatarHeadshotComponent(props)
	local v = useTokens()
	local v2 = FFlagTrustedFriendStarEnabled and props.showInsignia == true
	local v3, v4 = useDynamicSizeMargin()
	local v5 = useLocalUserId()

	local userId = props.userId
	local v6 = userId == tostring(v5)
	local userPresenceType

	if not (v6 or not props.userPresenceType) then
		userPresenceType = convertToFoundationPresenceEnum(props.userPresenceType)
	end

	local subtitle

	if props.username and props.username ~= "" then
		if FFlagEnableFontStylisticAlternativesOnSocialScreens then
			subtitle = `<font features="zero, ss03">@{props.username}</font>`
		else
			subtitle = "@" .. props.username
		end
	else
		subtitle = ""
	end

	local v7 = useDispatch()
	local v8 = useLocalization({
		usernameCopied = TextKeys.UsernameCopied,
		viewRecentActivity = TextKeys.ViewRecentActivity
	})

	local contextualInfoIcon = React.useMemo(function()
		return getBuilderIconForCurrentPlatform()
	end, {})
	local isRobloxSubscriber

	if FFlagEnableBlackbirdCheck then
		isRobloxSubscriber = useIsRobloxSubscriber(userId)
	end

	local v9

	if FFlagDisableCopyUsernameOnConsole then
		v9 = Responsive.usePreferredInput() == Responsive.Input.Directional
	else
		v9 = false
	end

	local v10

	if FFlagEnableUserRecentActivityEntryPoint then
		v10 = useCurrentProfileFriendStatus()
	end

	local v11

	if FFlagEnableUserRecentActivityEntryPoint then
		v11 = v6 or v10 == Enums.FriendStatus.Friends
	else
		v11 = false
	end

	local v12

	if FFlagEnableUserRecentActivityEntryPoint then
		v12 = useNavigation()
	else
		v12 = nil
	end

	local onExtraInfoClicked

	if FFlagEnableUserRecentActivityEntryPoint then
		onExtraInfoClicked = React.useCallback(function()
			v12.navigate(AppPage.UserRecentActivity, {
				userId = props.userId,
				primaryName = props.primaryName
			})
		end, { v12, props.userId, props.primaryName })
	end

	local onSubtitleClicked = React.useCallback(function()
		default:setClipboardText({ context = Contexts.ProfileCard, text = props.username })

		v7(SetCurrentToastMessage({
			toastMessage = v8.usernameCopied,
			isLocalized = true,
			toastIcon = iconsactionseditcopy
		}))
	end)

	local createElement = React.createElement
	local v13 = {
		Size = UDim2.new(1, 0, 0, Constants.AVATAR_HEADSHOT_HEIGHT),
		Position = UDim2.new(0, 0, 0, -(Constants.AVATAR_HEADSHOT_HEIGHT / 2) - v.Gap.Large),
		LayoutOrder = props.layoutOrder,
		BackgroundTransparency = 1,
		[React.Change.AbsoluteSize] = v4
	}
	local v14 = {
		UIPadding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, v3),
			PaddingRight = UDim.new(0, v3)
		}),
		UserTile = 0
	}

	local createElement2 = React.createElement
	local v15 = {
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
	local badgeSize

	if FFlagProfilePlatformUniformIdentityBadgeSize or v2 then
		badgeSize = Foundation.Enums.IconSize.Medium
	end

	v15.badgeSize = badgeSize

	v15.subtitle = subtitle
	v15.contextualInfo = props.platformName
	v15.contextualInfoIcon = contextualInfoIcon
	v15.layoutMode = LayoutMode.wide
	v15.userPresenceType = userPresenceType
	v15.titleStyle = v.Typography.HeadingSmall
	v15.subtitleStyle = v.Typography.BodyMedium

	if v9 then
		onSubtitleClicked = nil
	end

	v15.onSubtitleClicked = onSubtitleClicked

	if not FFlagEnableBlackbirdCheck then
		isRobloxSubscriber = nil
	end

	v15.isRobloxSubscriber = isRobloxSubscriber
	local extraInfo

	if v11 then
		extraInfo = v8.viewRecentActivity
	end

	v15.extraInfo = extraInfo

	if not v11 then
		onExtraInfoClicked = nil
	end

	v15.onExtraInfoClicked = onExtraInfoClicked
	v15.showInsignia = v2 and true or nil
	v15.showTrustedLabel = not v2 and nil
	v14.UserTile = createElement2(userTile, v15)
	return createElement("Frame", v13, v14)
end

return AvatarHeadshotComponent
