local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Navigation")
local SocialExperienceJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SocialExperienceJoin")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags")
local fFlagEnableFriendsWidgetDeepLink = SharedFlags.FFlagEnableFriendsWidgetDeepLink

local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useProfileWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileWrapperContext")
local useNavigation = Navigation.useNavigation

local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Localization").Hooks.useLocalization
local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience
local useLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks").useLocalUserId
local ProfileShareLinks = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfileShareLinks")
local contexts = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SocialLuaAnalytics").Analytics.Enums.Contexts

local TextKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/TextKeys")

local useAboutSections = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useAboutSections")
local useActionsComponentRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useActionsComponentRequest")
local useProfileAnalyticsContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileAnalyticsContext")
local useProfileJson = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfileJson")
local module13 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Utils/viewerOwnsOpenCommunity")
local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local useProfileShareLink = ProfileShareLinks.Hooks.useProfileShareLink
local useShortUrl = ProfileShareLinks.Hooks.useShortUrl
local useGetOrGenerateLinkUrl = ProfileShareLinks.Hooks.useGetOrGenerateLinkUrl
local useEffectOnce = RoactUtils.Hooks.useEffectOnce

local fFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV

local v5 = if fFlagFriendsCallingClientGate_DEV then require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/FriendsCalling/useIsCallButtonDisabled") else nil

local fFlagProfilePlatformAddTC = SharedFlags.FFlagProfilePlatformAddTC

local fFlagEnablePlatformProfileContextualMenuOption = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnablePlatformProfileContextualMenuOption
local fFlagProfilePlatformNewProfileHeader = SharedFlags.FFlagProfilePlatformNewProfileHeader
local fFlagProfileAboutDetailsUseSheet = SharedFlags.FFlagProfileAboutDetailsUseSheet

local fFlagProfilePlatformPassPresenceToJoinUserInExperience = SharedFlags.FFlagProfilePlatformPassPresenceToJoinUserInExperience
local useGetPresenceByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/FriendsCommon").Hooks.useGetPresenceByUserId

local FFlagProfilePlatformRefreshActionsRespectPolicies = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformRefreshActionsRespectPolicies")

local fFlagProfilePlatformEnableCurrencyTransfer = SharedFlags.FFlagProfilePlatformEnableCurrencyTransfer
local FFlagProfilePlatformEnableTradeItems = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformEnableTradeItems")

local FFlagProfilePlatformEnableEditAppearanceMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformEnableEditAppearanceMenu")

local FFlagProfilePlatformEditBackgroundMenuItem = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformEditBackgroundMenuItem")
local FFlagProfilePlatformEnableEditLook = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformEnableEditLook")
local FFlagHideLeaveFromOpenCommunityOwner = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagHideLeaveFromOpenCommunityOwner")
local fFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local fFlagJoinabilityCTAContextCopy = SharedFlags.FFlagJoinabilityCTAContextCopy

local ProfileActions = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/CTARow/ProfileActions")
require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/GenericAbuseReporting/AbuseVector")

local FFlagProfilePlatformEnableUserFollow = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformEnableUserFollow")

local unixTimestampMillis = tostring(DateTime.now().UnixTimestampMillis)

local v6 = { skipFetch = true }

return function(p2)
	local v7 = useLocalUserId()
	local v8 = useDispatch()
	local v9 = useNavigation()
	local v10 = useProfileWrapperContext()
	local navigateToTransfer = if v10.navigateTo then v10.navigateTo.navigateToTransfer or nil else nil

	local v11 = useProfileAnalyticsContext()
	local v12 = useShortUrl()
	useEffectOnce(useGetOrGenerateLinkUrl(), v12 == nil)

	local v14 = React.useMemo(function()
		return string.format("%s&source=ProfileShare&stamp=%s", v12 or "", unixTimestampMillis)
	end, { v12 })

	local acceptFriend = TextKeys.AcceptFriend
	local addFriend = TextKeys.AddFriend

	local v16 = {
		[Enums.ProfileActions.AcceptFriendRequest] = acceptFriend,
		[Enums.ProfileActions.AcceptOffNetworkFriendRequest] = acceptFriend,
		[Enums.ProfileActions.AddFriend] = addFriend,
		[Enums.ProfileActions.AddFriendFromContacts] = addFriend,
		[Enums.ProfileActions.AddFriendFromContactsSent] = TextKeys.PendingRequest
	}
	local addTrustedConnection = Enums.ProfileActions.AddTrustedConnection
	local v17 = if fFlagProfilePlatformAddTC then TextKeys.AddTrustedConnection else nil
	v16[addTrustedConnection] = v17

	local addIncomingTrustedConnection = Enums.ProfileActions.AddIncomingTrustedConnection
	local v18 = if fFlagProfilePlatformAddTC then TextKeys.AcceptTrustedConnection else nil
	v16[addIncomingTrustedConnection] = v18

	v16[Enums.ProfileActions.Block] = TextKeys.Block
	v16[Enums.ProfileActions.CannotAddFriend] = addFriend
	v16[Enums.ProfileActions.Chat] = TextKeys.Chat
	v16[Enums.ProfileActions.UnlockChat] = TextKeys.UnlockChat
	v16[Enums.ProfileActions.EditAlias] = TextKeys.CustomizeName
	local editAppearance = Enums.ProfileActions.EditAppearance
	local v19 = if FFlagProfilePlatformEnableEditAppearanceMenu then TextKeys.EditAppearance else nil
	v16[editAppearance] = v19

	local editEmotes = Enums.ProfileActions.EditEmotes
	local v20 = if FFlagProfilePlatformEnableEditAppearanceMenu then TextKeys.EditEmotes else nil
	v16[editEmotes] = v20

	local switchAvatar = Enums.ProfileActions.SwitchAvatar
	local v21 = if FFlagProfilePlatformEnableEditAppearanceMenu then TextKeys.SwitchAvatar else nil
	v16[switchAvatar] = v21

	local editBackground = Enums.ProfileActions.EditBackground

	local v22 = if FFlagProfilePlatformEnableEditAppearanceMenu and FFlagProfilePlatformEditBackgroundMenuItem then TextKeys.EditBackground else nil
	v16[editBackground] = v22

	v16[Enums.ProfileActions.EditAvatar] = TextKeys.EditAvatar
	local editLook = Enums.ProfileActions.EditLook
	local v23 = if FFlagProfilePlatformEnableEditLook then TextKeys.EditLook else nil
	v16[editLook] = v23

	v16[Enums.ProfileActions.EditProfile] = TextKeys.EditProfile
	v16[Enums.ProfileActions.IgnoreFriendRequest] = TextKeys.IgnoreFriendRequest
	v16[Enums.ProfileActions.JoinExperience] = TextKeys.Join
	local playExperience = Enums.ProfileActions.PlayExperience
	local v24

	if fFlagJoinabilityCTAContextCopy then
		v24 = TextKeys.Play
	elseif fFlagJoinabilityCTARefactor then
		v24 = TextKeys.Join
	end

	v16[playExperience] = v24

	v16[Enums.ProfileActions.PendingFriendRequest] = TextKeys.PendingRequest
	v16[Enums.ProfileActions.QrCode] = TextKeys.ToQRCode
	v16[Enums.ProfileActions.Report] = TextKeys.Report
	v16[Enums.ProfileActions.ShareProfile] = TextKeys.ShareProfile
	v16[Enums.ProfileActions.Unblock] = TextKeys.Unblock
	v16[Enums.ProfileActions.Unfriend] = TextKeys.Unfriend
	v16[Enums.ProfileActions.CopyLink] = TextKeys.CopyLink
	v16[Enums.ProfileActions.JoinCommunity] = TextKeys.JoinCommunity
	v16[Enums.ProfileActions.CancelJoinCommunityRequest] = TextKeys.CancelJoinCommunityRequest
	v16[Enums.ProfileActions.ViewCommunity] = TextKeys.ViewCommunity
	v16[Enums.ProfileActions.ViewFullProfile] = TextKeys.ViewFullProfile
	v16[Enums.ProfileActions.LeaveCommunity] = TextKeys.LeaveCommunity
	v16[Enums.ProfileActions.MakePrimaryCommunity] = TextKeys.MakePrimaryCommunity
	v16[Enums.ProfileActions.RemovePrimaryCommunity] = TextKeys.RemovePrimaryCommunity
	v16[Enums.ProfileActions.Follow] = TextKeys.Follow
	v16[Enums.ProfileActions.Unfollow] = TextKeys.Unfollow
	v16[Enums.ProfileActions.RemoveTrustedConnection] = TextKeys.RemoveTrustedConnection
	local viewAbout = Enums.ProfileActions.ViewAbout
	local v25 = if fFlagProfilePlatformNewProfileHeader then TextKeys.AboutThisProfile else nil
	v16[viewAbout] = v25

	local viewPlatformProfile = Enums.ProfileActions.ViewPlatformProfile
	local v26 = if fFlagEnablePlatformProfileContextualMenuOption then TextKeys.ViewPlatformProfile else nil
	v16[viewPlatformProfile] = v26

	local currencyTransfer = Enums.ProfileActions.CurrencyTransfer
	local v27 = if fFlagProfilePlatformEnableCurrencyTransfer then TextKeys.CurrencyTransfer else nil
	v16[currencyTransfer] = v27

	local tradeItems = Enums.ProfileActions.TradeItems
	local v28 = if FFlagProfilePlatformEnableTradeItems then TextKeys.TradeItems else nil
	v16[tradeItems] = v28
	v16.friendAcceptedToast = TextKeys.FriendAdded
	v16.friendRemovedToast = TextKeys.FriendRemoved
	v16.trustedConnectionRemovedToast = TextKeys.TrustedConnectionRemoved
	v16.friendRequestSentToast = TextKeys.FriendRequestSent
	v16.friendRequestIgnoredToast = TextKeys.RequestIgnored
	local v29 = if FFlagProfilePlatformEnableUserFollow then TextKeys.Followed else nil
	v16.followedToast = v29
	local v30 = if FFlagProfilePlatformEnableUserFollow then TextKeys.Unfollowed else nil
	v16.unfollowedToast = v30
	v16.userBlockedToast = TextKeys.UserBlocked
	v16.blockLimitReachedToast = TextKeys.BlockLimitReached
	v16.blocktargetAlreadyBlockedToast = TextKeys.BlockTargetAlreadyBlocked
	v16.blockedOnPlatformToast = TextKeys.UnblockTargetBlockedOnPlatform
	v16.unblockTargetNotBlockedToast = TextKeys.UnblockTargetNotBlocked
	v16.unblockTargetParentManagedToast = TextKeys.UnblockTargetParentManaged
	v16.somethingIsWrongToast = TextKeys.SomethingIsWrong

	v16.alreadyFriendError = TextKeys.AlreadyFriendError
	v16.defaultFriendingError = TextKeys.DefaultFriendingError
	v16.invalidNicknameError = TextKeys.InvalidNicknameError
	v16.invalidTargetUserError = TextKeys.InvalidTargetUserError
	v16.maxFriendsError = TextKeys.MaxFriendsError
	v16.unauthorizedError = TextKeys.UnauthorizedError
	v16.userBannedError = TextKeys.UserBannedError
	v16.userBlockedError = TextKeys.UserBlockedError
	v16.userNotPassedCaptchaError = TextKeys.UserNotPassedCaptchaError
	v16.tooManyRequestsError = TextKeys.TooManyRequestsError
	local v31 = useLocalization(v16)

	local v32 = React.useCallback(function()
		v10.navigateTo.previousView(true)
	end, { v10.navigateTo.previousView })
	local profileId = v10.profileId
	local profileType = v10.profileType

	local v33 = useGetPresenceByUserId(profileId, v6)
	local aboutSections, profileName

	if fFlagProfilePlatformNewProfileHeader then
		local v34 = useAboutSections()
		aboutSections = v34.aboutSections

		if fFlagProfileAboutDetailsUseSheet then
			profileName = v34.profileName
		end
	end

	local v34 = if FFlagProfilePlatformRefreshActionsRespectPolicies then useActionsComponentRequest() else nil

	local v35 = if FFlagHideLeaveFromOpenCommunityOwner then useProfileJson() else nil
	local v36

	if FFlagHideLeaveFromOpenCommunityOwner and profileType == Enums.ProfileTypes.Community then
		v36 = module13(v35, v7)
	else
		v36 = false
	end

	local v37 = fFlagEnableFriendsWidgetDeepLink and v10.sourceInfo.source == Enums.Sources.FriendsWidget
	local v38 = if fFlagFriendsCallingClientGate_DEV then v5() else false

	local v40 = {
		isHomePageCarousel = v10.sourceInfo.source == Enums.Sources.HomepageFriendsCarousel,
		homepageCarouselAbsolutePosition = v10.sourceInfo.homepageCarouselAbsolutePosition,
		analyticProps = v37 and { context = Enums.Sources.FriendsWidget } or nil,
		joinAttemptOrigin = 0,
		openGameDetailsPeekViewClosed = 0,
		presence = 0
	}
	local v41 = if v37 then Enums.Sources.FriendsWidget else nil
	v40.joinAttemptOrigin = v41
	v40.openGameDetailsPeekViewClosed = v32

	if not fFlagProfilePlatformPassPresenceToJoinUserInExperience then
		v33 = nil
	end

	v40.presence = v33
	local v42 = useJoinUserInExperience(profileId, v40)

	local qRCodePage = v10.navigateTo.qRCodePage
	local editUsername = v10.navigateTo.editUsername

	local editEmotes2 = if FFlagProfilePlatformEnableEditAppearanceMenu then v10.navigateTo.editEmotes else nil

	local switchAvatar2 = if FFlagProfilePlatformEnableEditAppearanceMenu then v10.navigateTo.switchAvatar else nil

	local editAvatar = v10.navigateTo.editAvatar

	local v43 = useProfileShareLink({ context = contexts.ProfileCard })

	local v44 = {
		localized = v31,
		analytics = v11,
		buttonSurface = p2,
		profileWrapperContext = v10,
		navigateTo = v10.navigateTo,
		dispatch = v8,
		profileId = profileId,
		localUserId = v7,
		navigation = v9,
		profileType = profileType,
		experienceUtilities = v42,
		profileShareLink = v43,
		PROFILE_SHARE_LINK_URL = v14,
		aboutSections = if fFlagProfilePlatformNewProfileHeader then aboutSections else nil,
		aboutProfileName = if fFlagProfileAboutDetailsUseSheet then profileName else nil,
		actionsComponentRequest = if FFlagProfilePlatformRefreshActionsRespectPolicies then v34 else nil,
		viewerOwnsOpenCommunity = v36,
		isCallButtonDisabled = 0
	}

	if not fFlagFriendsCallingClientGate_DEV then
		v38 = nil
	end

	v44.isCallButtonDisabled = v38

	local useMemo = React.useMemo
	local function fn()
		local result = {}

		for k, v48 in ProfileActions do
			local v49 = v48(v44)

			if v49 ~= nil then
				result[k] = v49
			end
		end

		return result
	end

	if not fFlagProfilePlatformEnableCurrencyTransfer then
		navigateToTransfer = nil
	end

	local joinExperience = v42.joinExperience
	local playExperience2 = if fFlagJoinabilityCTARefactor then v42.playExperience else nil
	local isLoading = v42.isLoading

	if not fFlagProfilePlatformNewProfileHeader then
		aboutSections = nil
	end

	if not fFlagProfileAboutDetailsUseSheet then
		profileName = nil
	end

	local v48 = {
		v8,
		profileId,
		v10,
		navigateToTransfer,
		qRCodePage,
		v31,
		v7,
		v9,
		editUsername,
		joinExperience,
		playExperience2,
		isLoading,
		v11,
		p2,
		aboutSections,
		profileName,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil
	}

	if not FFlagProfilePlatformEnableEditAppearanceMenu then
		editEmotes2 = nil
	end

	if not FFlagProfilePlatformEnableEditAppearanceMenu then
		switchAvatar2 = nil
	end

	local isInExperience = v42.isInExperience

	if not FFlagProfilePlatformRefreshActionsRespectPolicies then
		v34 = nil
	end

	v48[17], v48[18], v48[19], v48[20], v48[21], v48[22], v48[23], v48[24], v48[25] = profileType, editAvatar, editEmotes2, switchAvatar2, v14, isInExperience, v44, v34, v36
	return (useMemo(fn, v48))
end
