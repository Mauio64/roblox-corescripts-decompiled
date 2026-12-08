local CorePackages = game:GetService("CorePackages")
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")

local Cryo = require(CorePackages.Packages.Cryo)
local module = require("@luauforge/bundled/fXs")
local fFlagEnableAmpV2Wizard = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableAmpV2Wizard

local experienceService = require("@luauforge/bundled/ciJ").ExperienceService

local gamesMultigetPlaceDetails = require("@luauforge/bundled/dLf").GamesByPlaceId.GamesMultigetPlaceDetails
local default = require("@luauforge/bundled/ciH").LinkingProtocol.default

local chatEntryPointNames = require("@luauforge/bundled/abd").Enums.ChatEntryPointNames
local ixpServiceWrapper = require("@luauforge/bundled/fNf").IXPServiceWrapper

local module2 = require("@luauforge/bundled/dPm")
local module3 = require("@luauforge/bundled/fXt")
local module4 = require("@luauforge/bundled/dJS")
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local navigationParams = require("@luauforge/bundled/fRd").Enums.NavigationParams

local fFlagAXBackgroundGenerationDeepLink = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXBackgroundGenerationDeepLink

local fFlagAXCustomizeTabDeepLink = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXCustomizeTabDeepLink
local module5 = require("@luauforge/bundled/ehk")
local createConversation = module3.http.CreateConversation
local module6 = require("@luauforge/bundled/fXu")
local module7 = require("@luauforge/bundled/fXw")
local module8 = require("@luauforge/bundled/fXx")
local module9 = require("@luauforge/bundled/fXy")
local module10 = require("@luauforge/bundled/fXz")
local module11 = require("@luauforge/bundled/fXA")
local module12 = require("@luauforge/bundled/fXB")
require("@luauforge/bundled/fXC")
local module13 = require("@luauforge/bundled/fXD")
local module14 = require("@luauforge/bundled/fXE")
local module15 = require("@luauforge/bundled/fXq")
local module16 = require("@luauforge/bundled/fXF")
require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux")
local module17 = require("@luauforge/bundled/eAd")
local searchTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").SearchTypes
local searchUuid = require("@luauforge/bundled/eiX").SearchUuid
local module18 = require("@luauforge/bundled/fXG")
local module19 = require("@luauforge/bundled/fQv")
local UrlBuilder = require("@game/CorePackages/Packages/_Index/UrlBuilder/UrlBuilder")
local module21 = require("@luauforge/bundled/fOB")
local useGameDetailsPeekView = require("@luauforge/bundled/dME").PeekView.UseGameDetailsPeekView
local module22 = require("@luauforge/bundled/eiD")
local module23 = require("@luauforge/bundled/eiW")
local module24 = require("@luauforge/bundled/fRy")
local module25 = require("@luauforge/bundled/fXI")
local constants = require("@luauforge/bundled/cyu").Constants

local upsellEntrySurfaceType = require("@luauforge/bundled/fSn").Analytics.Enum.UpsellEntrySurfaceType

local contactImporterModalInfo = require("@luauforge/bundled/cyu").Utils.contactImporterModalInfo
local module26 = require("@luauforge/bundled/fXJ")
local module27 = require("@luauforge/bundled/fXK")
local hardwareSafeAreaInsets = require("@game/CorePackages/Workspace/Packages/Responsive").HardwareSafeAreaInsets
local streamNotificationStore = require("@luauforge/bundled/fQd").StreamNotificationStore
local module28 = require("@luauforge/bundled/fWC")
local surfaceContext = module28.SurfaceContext
local surfaceName = module28.SurfaceName

local module29 = require("@luauforge/bundled/fXL")
local module30 = require("@luauforge/bundled/fYo")
local module31 = require("@luauforge/bundled/fYt")

local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local defineFastFlag = game:DefineFastFlag("EnablePrivacySettingsDeeplinks", false)
local defineFastFlag2 = game:DefineFastFlag("EnableParentalControlsDeeplinks", false)
local defineFastFlag3 = game:DefineFastFlag("EnableAccountInfoDeeplinks", false)
local defineFastFlag4 = game:DefineFastFlag("EnableRobuxSettingsDeeplink", false)
game:SetFlagVersion("EnableDevicePreferencesDeeplink", 2)
local defineFastFlag5 = game:DefineFastFlag("EnableDevicePreferencesDeeplink", false)

local fFlagUIScaleDiscoveryEducation = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUIScaleDiscoveryEducation
local module32 = require("@luauforge/bundled/fYH")

local module33 = require("@luauforge/bundled/fYI")
local defineFastFlag6 = game:DefineFastFlag("LuaAppLaunchDestinationDeepLink", false)
local defineFastFlag7 = game:DefineFastFlag("EnableSettingSubpageDeeplinks", false)
local defineFastFlag8 = game:DefineFastFlag("EnableNotificationSettingsTypeDeeplink", false)
local defineFastFlag9 = game:DefineFastFlag("NotificationsDeeplinkNavigateToHome", false)

local getFFlagEnableSecurityAlertDeeplink = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableSecurityAlertDeeplink

local getFFlagGenerateLinkWithChannel = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagGenerateLinkWithChannel
local module34 = require("@luauforge/bundled/enf")

local module35 = require("@luauforge/bundled/fYJ")
local module36 = require("@luauforge/bundled/fYK")
local module37 = require("@luauforge/bundled/fYL")
local defineFastFlag10 = game:DefineFastFlag("EnableBuyRobuxDeepLink", false)

local fFlagEnableCurrencyTransferDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableCurrencyTransferDeepLink

local fFlagCurrencyTransferDeepLinkValidateSender = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagCurrencyTransferDeepLinkValidateSender

local fFlagSduiOpenIncomingTransferUpsellAction = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSduiOpenIncomingTransferUpsellAction
local fFlagEnablePlusUpsellDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnablePlusUpsellDeepLink

local fFlagEnablePlusReferralDashboardDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnablePlusReferralDashboardDeepLink
local fFlagEnableTimespentAuditPage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableTimespentAuditPage

local fFlagEnablePlusReferralLandingSheet = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnablePlusReferralLandingSheet

local fFlagEnablePlusReferralEntrypointTelemetry = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnablePlusReferralEntrypointTelemetry

local module38 = require("@luauforge/bundled/fYM")

local fFlagPlusSubscribeDeepLinkIncludeUpgrades = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagPlusSubscribeDeepLinkIncludeUpgrades

local module39 = require("@luauforge/bundled/fYN")
local fFlagLuaAppForumsDeeplinkFix = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppForumsDeeplinkFix

local fFlagEnablePlusWebviewDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnablePlusWebviewDeepLink
local fFlagEnableGroupOverviewPane = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableGroupOverviewPane
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableGroupSidebarSdui

local defineFastFlag11 = game:DefineFastFlag("EnableBundleItemDetailHttpLink", false)
local defineFastFlag12 = game:DefineFastFlag("EnableEmptyContainerWidgetDeepLink", false)
local module40 = require("@luauforge/bundled/fYe")
local module41 = require("@luauforge/bundled/fYO")
local module42 = require("@luauforge/bundled/fYP")
local module43 = require("@luauforge/bundled/fYQ")

local fFlagEditProfileImageV2Enabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEditProfileImageV2Enabled
local fFlagEditProfileFramesEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEditProfileFramesEnabled
local fFlagNavigationCallbackParam = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagNavigationCallbackParam

local fFlagEnableShareLinksInGameDetailEvent = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableShareLinksInGameDetailEvent

local fFlagLuaAppSupportDeviceSafeInsets = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppSupportDeviceSafeInsets

local getFFlagUseCommunitiesTranslation = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagUseCommunitiesTranslation
local getFFlagEnableSupportCenter = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableSupportCenter
local module44 = require("@luauforge/bundled/fYR")

local fFlagEnableSquadDeeplinkWithChatId = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSquadDeeplinkWithChatId
local fFlagLuaAppSortDeeplinkFix = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppSortDeeplinkFix
local fFlagEnableAmpWizardDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableAmpWizardDeepLink

local fFlagEnableAccountUnlockDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableAccountUnlockDeepLink

local fFlagAccountUnlockAllowMissingUserId = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAccountUnlockAllowMissingUserId

local fFlagEnableAmpWizardDeepLinkValidateUserId = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableAmpWizardDeepLinkValidateUserId
local module45 = require("@luauforge/bundled/eai")

local fFlagCiDeprecateFindFriendsModal = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagCiDeprecateFindFriendsModal

local fFlagEnableNotificationsDeeplink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableNotificationsDeeplink

local fFlagStreamNotificationDropdownSingleOwner = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagStreamNotificationDropdownSingleOwner
local fFlagTCParentChildAutoUpgrade = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagTCParentChildAutoUpgrade

local fFlagLuaAppSduiLandingPageEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppSduiLandingPageEnabled
local fFlagAppNavMyStatsTab = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAppNavMyStatsTab
local fFlagBuildExperienceLibrary = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagBuildExperienceLibrary

local fFlagBuildAdsNotificationRouting = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagBuildAdsNotificationRouting
local fFlagBuildAdUpsell = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagBuildAdUpsell

local fFlagLuaEnableGenreLandingDeeplink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaEnableGenreLandingDeeplink
local fFlagEnableSchoolEntry = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSchoolEntry

local fFlagSchoolDeepLinkUseConnectionsHub = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSchoolDeepLinkUseConnectionsHub

local fFlagFriendsDeepLinkInitialFilter = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagFriendsDeepLinkInitialFilter

local fFlagFriendsDeepLinkScrollToCandidates = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagFriendsDeepLinkScrollToCandidates

local fFlagFriendsDeepLinkUseConnectionsHub = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagFriendsDeepLinkUseConnectionsHub
local fFlagEnableArgus = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableArgus

local fFlagAppIaHomeCampaignDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAppIaHomeCampaignDeepLink

local fFlagCampaignDeepLinkRefreshEligibility = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagCampaignDeepLinkRefreshEligibility
local fFlagAppIaHomeSubTab = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAppIaHomeSubTab
local defineFastFlag13 = game:DefineFastFlag("EnableMomentsDeepLink", false)
local fFlagMomentsCommentDeepLinks = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagMomentsCommentDeepLinks
local fFlagMomentsPostFeedbackM2 = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagMomentsPostFeedbackM2

local fFlagEnableCommunitiesHttpDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableCommunitiesHttpDeepLink
local defineFastFlag14 = game:DefineFastFlag("PinnedShortcutDeepLinkTelemetry", false)
local defineFastFlag15 = game:DefineFastFlag("FixGameDetailsDeepLinkHomeRootRoute", false)
local defineFastFlag16 = game:DefineFastFlag("GameDetailsHomeRootTelemetry", false)
local defineFastFlag17 = game:DefineFastFlag("CommunitiesHttpDeepLinkIxpEnabled", false)

local defineFastString = game:DefineFastString(
	"CommunitiesHttpDeepLinkIxpLayer",
	"Social.CommunityProfileView"
)
local module46 = require("@luauforge/bundled/fYS")
local defineFastInt = game:DefineFastInt("FriendsWidgetPresenceTimeoutMs", 2000)

game:DefineFastString("SearchDeepLinkPattern", "roblox.*://navigation/search.*")
game:DefineFastString("GamesPageDeepLinkPattern", "roblox.*://navigation/games")
game:DefineFastString("HomePageDeepLinkPattern", "roblox.*://navigation/home")
game:DefineFastString("CampaignPageDeepLinkPattern", "roblox.*://navigation/campaign")

game:DefineFastString("CampaignPageWithQueryDeepLinkPattern", "roblox.*://navigation/campaign%?.*")
game:DefineFastString("BuildPageDeepLinkPattern", "roblox.*://navigation/build.*")
game:DefineFastString("AvatarClothingSortingView", "roblox.*://navigation/avatar_clothing_sort")
game:DefineFastString("AvatarProfilePictureEditor", "roblox.*://navigation/avatar_profile_picture_editor")
game:DefineFastString("AvatarProfileFramesEditor", "roblox.*://navigation/avatar_profile_frames")
game:DefineFastString("AvatarBackgroundGeneration", "roblox.*://navigation/avatar_background_generation")
game:DefineFastString("AvatarDeepLinkPattern", "roblox.*://navigation/avatar.*")
game:DefineFastString("AvatarHttpPattern", "/my/avatar")
game:DefineFastString("MorePageDeepLinkPattern", "roblox.*://navigation/more")
game:DefineFastString("NotificationsDeepLinkPattern", "roblox.*://navigation/notifications")
game:DefineFastString(
	"NotificationSettingsDeepLinkPattern",
	"roblox.*://navigation/notification_settings.*"
)
game:DefineFastString("RoactChatDeepLinkPattern", "roblox.*://navigation/chat.*")
game:DefineFastString("GameDetailsDeepLinkPattern", "roblox.*://navigation/game_details.*")
game:DefineFastString("GameDetailsHttpPattern", "/games/(%d+)/?[%w_-]*%??r?e?f?P?a?g?e?I?d?=?[%w%-]*")
game:DefineFastString("GameDetailsReferralHttpPattern", "/games/refer.*")
game:DefineFastString("ProfileCardDeepLinkPattern", "roblox.*://navigation/profile_card.*")
game:DefineFastString(
	"ProfileTrustedFriendsDeepLinkPattern",
	"roblox.*://navigation/profile_trustedfriends.*"
)
game:DefineFastString("ProfileDeepLinkPattern", "roblox.*://navigation/profile.*")
game:DefineFastString("CatalogSearchDeepLinkPattern", "roblox.*://navigation/catalog?.+")
game:DefineFastString("CatalogEquipDeepLinkPattern", "roblox.*://navigation/catalog/equip?.+")
game:DefineFastString("CatalogDeepLinkPattern", "roblox.*://navigation/catalog")
game:DefineFastString("CatalogHttpPattern", "/catalog[^/]*")
game:DefineFastString("ItemDetailsDeepLinkPattern", "roblox.*://navigation/item_details.*")
game:DefineFastString("ItemDetailsHttpPattern", "/catalog/(%d+)/.*")
game:DefineFastString("BundleItemDetailsHttpPattern", "/bundles/(%d+)/.*")
game:DefineFastString("LookItemDetailsHttpPattern", "/looks/(%d+)/.*")
game:DefineFastString("ItemRedemptionDeepLinkPattern", "roblox.*://navigation/qr_code_redemption.*")

if defineFastFlag7 then
	game:DefineFastString("FriendsPageDeepLinkPattern", "roblox.*://navigation/friends$")
else
	game:DefineFastString("FriendsPageDeepLinkPattern", "roblox.*://navigation/friends")
end

game:DefineFastString("FriendsPageWithQueryDeepLinkPattern", "roblox.*://navigation/friends%?.*")
game:DefineFastString("GiftCardsPageDeepLinkPattern", "roblox.*://navigation/gift_cards")
game:DefineFastString("BuyRobuxDeepLinkPattern", "roblox.*://navigation/buy_robux")
game:DefineFastString("PlusUpsellDeepLinkPattern", "roblox.*://navigation/plus_upsell")
game:DefineFastString(
	"RobloxSubscriptionOnboardingSheetDeepLinkPattern",
	"roblox.*://navigation/plus_onboarding"
)
game:DefineFastString(
	"PlusReferralDashboardDeepLinkPattern",
	"roblox.*://navigation/plus_referral_dashboard"
)
game:DefineFastString("PlusSubscribeDeepLinkPattern", "roblox.*://navigation/plus_subscribe.*")
game:DefineFastString("CurrencyTransferDeepLinkPattern", "roblox.*://navigation/currency_transfer.*")
game:DefineFastString("PlusWebviewDeepLinkPattern", "roblox.*://navigation/plus_webview")
game:DefineFastString("GroupsDeepLinkPattern", "roblox.*://navigation/group.*")
game:DefineFastString("CommunitiesHttpPattern", "/communities/(%d+)(.*)")
game:DefineFastString("GroupsHttpPattern", "/groups/(%d+)(.*)")
game:DefineFastString("CrossDeviceLoginDeepLinkPattern", "roblox.*://navigation/crossdevice.*")
game:DefineFastString("EventDetailsPageDeepLinkPattern", "roblox.*://navigation/event_details.*")
game:DefineFastString("ShareLinkDeepLinkPattern", "roblox.*://navigation/share_links.*")
game:DefineFastString(
	"StaticShareLinkDeepLinkPattern",
	"roblox.*://navigation/share_links/(%w)/([%w%-]+).*"
)
game:DefineFastString("JoinLinkHttpPattern", "/join/([%w]+).*")
game:DefineFastString("ShareLinkHttpPattern", "/share.*")
game:DefineFastString("StaticShareLinkHttpPattern", "/share/(%w)/([%w%-]+).*")
game:DefineFastString("ShortShareLinkHttpPattern", "/shortlink.*")
game:DefineFastString("ContentPostDeepLinkPattern", "roblox.*://navigation/content_post.*")
game:DefineFastString("AddSchoolDeepLinkPattern", "roblox.*://navigation/add_school.*")
game:DefineFastString("ContactsDeepLinkPattern", "roblox.*://navigation/contacts.*")
game:DefineFastString("AppealsPortalDeepLinkPattern", "roblox.*://navigation/appeals.*")
game:DefineFastString("SupportCenterDeepLinkPattern", "roblox.*://navigation/support_center.*")
game:DefineFastString("PrivacySettingsDeepLinkPattern", "roblox.*://navigation/privacy_settings")
game:DefineFastString(
	"AppPermissionsSettingsDeepLinkPattern",
	"roblox.*://navigation/app_permissions_settings"
)
game:DefineFastString("ScreentimeSettingsDeepLinkPattern", "roblox.*://navigation/screentime_subsettings")
game:DefineFastString(
	"CommunicationSettingsDeepLinkPattern",
	"roblox.*://navigation/communication_subsettings"
)
game:DefineFastString(
	"BlockedUsersSettingsDeepLinkPattern",
	"roblox.*://navigation/blocked_users_subsettings"
)
game:DefineFastString(
	"BlockedExpSettingsDeepLinkPattern",
	"roblox.*://navigation/blocked_experiences_subsettings"
)
game:DefineFastString(
	"ExperienceChatSettingsDeepLinkPattern",
	"roblox.*://navigation/experience_chat_subsettings"
)
game:DefineFastString("PartySettingsDeepLinkPattern", "roblox.*://navigation/party_subsettings")
game:DefineFastString("VoiceSettingsDeepLinkPattern", "roblox.*://navigation/voice_subsettings")
game:DefineFastString(
	"TradingInventorySettingsDeepLinkPattern",
	"roblox.*://navigation/trading_inventory_subsettings"
)
game:DefineFastString(
	"PrivateServerSettingsDeepLinkPattern",
	"roblox.*://navigation/private_server_subsettings"
)
game:DefineFastString(
	"FriendsContactsSettingsDeepLinkPattern",
	"roblox.*://navigation/friends_contacts_subsettings"
)
game:DefineFastString("VisibilitySettingsDeepLinkPattern", "roblox.*://navigation/visibility_subsettings")
game:DefineFastString("ParentalControlsDeepLinkPattern", "roblox.*://navigation/parental_controls")
game:DefineFastString("AccountInfoDeepLinkPattern", "roblox.*://navigation/account_info")
game:DefineFastString("SpendingSettingsDeepLinkPattern", "roblox.*://navigation/spending_settings")
game:DefineFastString("RobuxSettingsDeepLinkPattern", "roblox.*://navigation/robux_settings")
game:DefineFastString("SecuritySettingsDeepLinkPattern", "roblox.*://navigation/security_settings")
game:DefineFastString(
	"SubscriptionsSettingsDeepLinkPattern",
	"roblox.*://navigation/subscriptions_settings"
)
game:DefineFastString("ExternalWebUrlDeepLinkPattern", "roblox.*://navigation/external_web_link.*")
game:DefineFastString("SecurityAlertDeepLinkPattern", "roblox.*://navigation/security_alert.*")
game:DefineFastString("ExperienceSortDeepLinkPattern", "roblox.*://navigation/experience_sort.*")
game:DefineFastString("SquadLobbyDeepLinkPattern", "roblox.*://navigation/party.*")
game:DefineFastString("EnterAppFromWidget", "roblox.*://open/widget.*")
game:DefineFastString("EnterAppFromLockScreenWidget", "roblox.*://open/lock_screen_widget")
game:DefineFastString("DevicePreferencesDeepLinkPattern", "roblox.*://navigation/device_preferences")
game:DefineFastString("LaunchDestinationDeepLinkPattern", "roblox.*://navigation/launch_destination")
game:DefineFastString("FAEDeepLinkPattern", "roblox.*://navigation/fae.*")
game:DefineFastString("FAEUpsellOverlayDeepLinkPattern", "roblox.*://navigation/fae_upsell_overlay.*")
game:DefineFastString("AmpWizardDeepLinkPattern", "roblox.*://navigation/amp_wizard.*")
game:DefineFastString("AccountUnlockDeepLinkPattern", "roblox.*://navigation/account_unlock.*")
game:DefineFastString("SystemMessageDeepLinkPattern", "roblox.*://navigation/messages.*")
game:DefineFastString("MomentsDeepLinkPattern", "roblox.*://navigation/moments.*")

game:DefineFastString("LuaExtraHttpLinkBases", "")

game:DefineFastFlag("EnableExternalWebDeeplink", false)
game:DefineFastFlag("EnableJoinLinkWebDeepLink", false)

local v5 = string.split(game:GetFastString("LuaExtraHttpLinkBases"), ",")

local result = {}

local v6 = {
	notifstream = upsellEntrySurfaceType.NotifStream,
	notifpush = upsellEntrySurfaceType.NotifPush
}

local v7 = {
	androidpinnedshortcut = "AndroidPinnedShortcut",
	iospinnedshortcut = "IosPinnedShortcut",
	windowspinnedshortcut = "WindowsPinnedShortcut",
	androidsearch = "AndroidSearch",
	iossearch = "iOSSearch",
	iossearchappintents = "iOSSearchAppIntents",
	iosrecommendedwidgetmedium = "IosRecommendedWidgetMedium",
	iosrecommendedwidgetlarge = "IosRecommendedWidgetLarge"
}

local function acceptedNavigationCallback(p2)
	if not fFlagNavigationCallbackParam or p2 == nil then
		return nil
	end

	if require("@luauforge/bundled/fXm")(result, p2) then
		return p2
	end

	return nil
end

local function addMapping(value, p2, p3)
	table.insert(result, { value, p2 })
	default:registerURL(value:gsub("%%", "\\"), p3)
end

local function addHttpMapping(p2, fn, p3)
	for k, v8 in pairs({ "www", "web", "" }) do
		local v9 = UrlBuilder.new(v8)
		local v10 = UrlBuilder.new(v8, { secure = false })

		local v11 = v9 .. "(/[A-Za-z][A-Za-z](%-[A-Za-z0-9][A-Za-z0-9][A-Za-z0-9]?)?)?" .. p2
		table.insert(result, { v11, fn })
		default:registerURL(v11:gsub("%%", "\\"), p3)

		local v13 = v10 .. "(/[A-Za-z][A-Za-z](%-[A-Za-z0-9][A-Za-z0-9][A-Za-z0-9]?)?)?" .. p2
		table.insert(result, { v13, fn })
		default:registerURL(v13:gsub("%%", "\\"), p3)
	end

	for i, v8 in ipairs(v5) do
		local v9 = v8 .. p2
		table.insert(result, { v9, fn })
		default:registerURL(v9:gsub("%%", "\\"), p3)
	end
end

local function addConnectionsHttpMapping(fastString, fn)
	local connections = UrlBuilder.new("connections")
	local connections2 = UrlBuilder.new("connections", { secure = false })
	local v8 = connections .. fastString
	table.insert(result, { v8, fn })
	default:registerURL(v8:gsub("%%", "\\"), nil)

	local v10 = connections2 .. fastString
	table.insert(result, { v10, fn })
	default:registerURL(v10:gsub("%%", "\\"), nil)
end

local function buildHistoryFromRoute(list)
	local historyFromRoute = {}

	for i = 1, #list do
		local v8 = {}

		for j = 1, i do
			table.insert(v8, list[j])
		end

		table.insert(historyFromRoute, v8)
	end

	return historyFromRoute
end

local v8 = {
	games = searchTypes.Games,
	players = searchTypes.Players,
	topresults = searchTypes.TopResults
}

addMapping(game:GetFastString("SearchDeepLinkPattern"), function(p2)
	local v9 = searchUuid()
	local v10 = searchUuid()
	local keyword = p2.keyword or ""
	local v11 = v8[string.lower(p2.type or "")] or searchTypes.Games

	return {
		{
			{ name = module2.Home }
		},
		{
			{ name = module2.Home },
			{
				name = module2.SearchPage,
				detail = v9,
				extraProps = {
					searchKeyword = keyword,
					searchType = v11,
					omniSearchInfo = { omniSearchUuid = v10, searchKeyword = keyword }
				}
			}
		}
	}
end)

addMapping(game:GetFastString("GamesPageDeepLinkPattern"), function()
	return {
		{
			{ name = module2.Games }
		}
	}
end)

addMapping(game:GetFastString("HomePageDeepLinkPattern"), function()
	return {
		{
			{ name = module2.Home }
		}
	}
end)

if fFlagAppIaHomeCampaignDeepLink then
	local campaignEligibility = require("@luauforge/bundled/fYT").CampaignEligibility
	local flyoutSidePanelIXP = require("@luauforge/bundled/eaj").FlyoutSidePanelIXP

	if fFlagCampaignDeepLinkRefreshEligibility then
		local function fn(p2, p3)
			if fFlagAppIaHomeSubTab and flyoutSidePanelIXP.isHomeSubTabEnabled() then
				local v9 = string.lower(p2.refresh or "") == "true"
				return campaignEligibility.awaitIsEligible(p3.network, v9):andThen(function(p4)
					if p4 then
						return {
							{
								{ name = module2.Campaign }
							}
						}
					end

					return {
						{
							{ name = module2.Home }
						}
					}
				end)
			end

			return {
				{
					{ name = module2.Home }
				}
			}
		end

		addMapping(game:GetFastString("CampaignPageDeepLinkPattern"), fn)
		addMapping(game:GetFastString("CampaignPageWithQueryDeepLinkPattern"), fn)
	else
		addMapping(game:GetFastString("CampaignPageDeepLinkPattern"), function(p2, p3)
			if fFlagAppIaHomeSubTab and flyoutSidePanelIXP.isHomeSubTabEnabled() then
				return campaignEligibility.awaitIsEligible(p3.network):andThen(function(p4)
					if p4 then
						return {
							{
								{ name = module2.Campaign }
							}
						}
					end

					return {
						{
							{ name = module2.Home }
						}
					}
				end)
			end

			return {
				{
					{ name = module2.Home }
				}
			}
		end)
	end
end

if fFlagAppNavMyStatsTab then
	local function isOnBuildChat(universeid, sessionid, history): boolean
		local v9 = if type(history) == "table" then history[#history] else nil
		local v10 = if type(v9) == "table" then v9[#v9] else nil

		if universeid == nil or v10 == nil or v10.name ~= module2.Build then
			return false
		end

		local activeTarget = require("@luauforge/bundled/fZE").GetCreatorAgentResumeStore().getActiveTarget(false)

		if activeTarget == nil or activeTarget.universeId ~= universeid then
			return false
		end

		return sessionid == nil
			or activeTarget.sessionId == nil
			or string.lower(activeTarget.sessionId) == sessionid
	end

	addMapping(game:GetFastString("BuildPageDeepLinkPattern"), function(data, p2)
		local universeid = tonumber(data.universeid)
		local sessionid = if data.sessionid ~= "" then data.sessionid else nil
		local v9 = fFlagBuildAdsNotificationRouting

		if v9 then
			v9 = data.type == "ads" and universeid ~= nil and universeid > 0 and universeid % 1 == 0
		end

		if v9 then
			local module47 = require("@luauforge/bundled/fZE")

			if module47.GetAdsCampaignDeepLinkStore(false).hasVisibleChat(universeid) then
				module47.requestAdsCampaign(universeid)
				return nil
			end
		end

		if
			fFlagBuildExperienceLibrary
			and isOnBuildChat(universeid, sessionid, p2 and p2.history)
			and not v9
		then
			return nil
		end

		local v10 = (universeid ~= nil or sessionid ~= nil)
			and {
				universeId = universeid,
				sessionId = sessionid,
				resumeRequestId = HttpService:GenerateGUID(false)
			}
			or nil

		if
			fFlagBuildAdUpsell
			and data.type == "ads"
			and universeid ~= nil
			and universeid > 0
			and universeid % 1 == 0
			and v10 ~= nil
		then
			v10.adsCampaignIntent = true
		end

		return {
			{
				{ name = module2.Build, extraProps = v10 }
			}
		}
	end)
end

if defineFastFlag13 and fFlagEnableArgus then
	local module47 = require("@luauforge/bundled/gtH")
	local getMomentsCapabilities = require("@luauforge/bundled/fYm").Stores.GetMomentsCapabilities
	local shareLinkTargetIdType = require("@luauforge/bundled/fYn").Enums.ShareLinkTargetIdType

	addMapping(game:GetFastString("MomentsDeepLinkPattern"), function(data, p2)
		if fFlagMomentsPostFeedbackM2 and data.copysharelink == "1" then
			local showToast = if p2 then p2.showToast else nil

			if showToast == nil then
				return nil
			end

			local module48 = require("@luauforge/bundled/gtI")
			local new = require("@game/CorePackages/Workspace/Packages/RobloxAppLocales").Localization.new
			local LocalizationService = game:GetService("LocalizationService")
			local v9 = new(LocalizationService.RobloxLocaleId)
			module48({
				feedItemId = data.feeditemid,
				localize = function(p3)
					return v9:Format(p3)
				end,
				showAppToast = function(p3, p4)
					showToast({ toastMessage = p3, isLocalized = true }, p4)
				end
			})

			return nil
		else
			if not module47((getMomentsCapabilities(false).getHasMomentsAccess(false))) then
				return nil
			end

			local v9 = { source = "deeplink" }
			local feeditemid = data.feeditemid

			if feeditemid ~= nil and feeditemid ~= "" then
				v9.postId = feeditemid
				v9.targetIdType = shareLinkTargetIdType.FeedItemId

				if fFlagMomentsCommentDeepLinks then
					local commentid = data.commentid

					if commentid == nil or commentid == "" then
						if data.opencomments == "1" or data.opencomments == "true" then
							v9.openComments = true
						end
					else
						v9.commentId = commentid
						v9.openComments = true
					end
				end
			end

			return {
				{
					{ name = module2.Moments, extraProps = v9 }
				}
			}
		end
	end)
end

if fFlagLuaAppSduiLandingPageEnabled then
	game:DefineFastString("SduiLandingPageDeepLinkPattern", "roblox.*://navigation/landing.*")

	addMapping(game:GetFastString("SduiLandingPageDeepLinkPattern"), function(p2)
		local page = p2.page

		if page == nil or page == "" then
			return
		end

		return {
			{
				{ name = module2.Home },
				{
					name = module2.SduiLandingPage,
					detail = page,
					extraProps = { pageIdentifier = page }
				}
			}
		}
	end)
end

if fFlagLuaAppSduiLandingPageEnabled and fFlagLuaEnableGenreLandingDeeplink then
	game:DefineFastString("GenreLandingDeepLinkPattern", "roblox.*://navigation/genre.*")

	addMapping(game:GetFastString("GenreLandingDeepLinkPattern"), function(data)
		if data.sortid then
			local v9, v10 = module27(data.sortid)

			local v13 = { name = module2.Home }

			local v15 = if fFlagLuaAppSortDeeplinkFix then module2.DeeplinkGamesList else module2.GamesList
			return {
				{
					v13,
					{
						name = v15,
						detail = v9,
						extraProps = {
							sortName = v9,
							pageContext = not fFlagLuaAppSortDeeplinkFix and "Deeplink" or nil,
							isOmni = v10,
							sortIndex = not fFlagLuaAppSortDeeplinkFix and v10 and 1 or nil
						}
					}
				}
			}
		else
			local page = data.page

			if page == nil or page == "" then
				return {
					{
						{ name = module2.Home }
					}
				}
			end

			return {
				{
					{ name = module2.Home },
					{
						name = module2.SduiLandingPage,
						detail = page,
						extraProps = { pageIdentifier = page, genre = data.genre }
					}
				}
			}
		end
	end)
end

addMapping(game:GetFastString("AvatarClothingSortingView"), function()
	return {
		{
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.Catalog },
			{ name = avatarScreen.LayeredClothingSort }
		}
	}
end)

if module41 then
	addMapping(game:GetFastString("AvatarProfilePictureEditor"), function()
		return {
			{
				{ name = avatarScreen.AvatarExperienceLandingPage },
				{ name = avatarScreen.Catalog },
				{ name = avatarScreen.ProfilePictureEditorEmotes }
			}
		}
	end)
end

if module41 and fFlagEditProfileImageV2Enabled and fFlagEditProfileFramesEnabled then
	addMapping(game:GetFastString("AvatarProfileFramesEditor"), function(p2)
		local v11 = { name = avatarScreen.AvatarExperienceLandingPage }
		local v12 = { name = avatarScreen.Catalog }
		local v13 = { name = avatarScreen.EditProfileImage, extraProps = 0 }

		local v15 = if module43 then p2.frameassetid else nil
		local callback = p2.callback

		if fFlagNavigationCallbackParam and callback ~= nil then
			if not require("@luauforge/bundled/fXm")(result, callback) then
				callback = nil
			end
		else
			callback = nil
		end

		v13.extraProps = {
			mode = "framesOnly",
			initialFrameAssetId = v15,
			callback = callback
		}
		return {
			{ v11, v12, v13 }
		}
	end)
end

if fFlagAXBackgroundGenerationDeepLink then
	addMapping(game:GetFastString("AvatarBackgroundGeneration"), function()
		return {
			{
				{ name = avatarScreen.AvatarExperienceLandingPage },
				{ name = avatarScreen.AvatarEditor },
				{ name = avatarScreen.BackgroundGeneration }
			}
		}
	end)
end

local function getCustomizeTabCategoryIndex(customizetab)
	if customizetab == nil then
		return nil
	end

	for k, v9 in module23() do
		if string.lower(v9.Id) == customizetab then
			return k
		end
	end

	return nil
end

addMapping(game:GetFastString("AvatarDeepLinkPattern"), function(data)
	local v9

	if fFlagAXCustomizeTabDeepLink then
		v9 = getCustomizeTabCategoryIndex(data.customizetab)
	end

	local v10 = { name = avatarScreen.AvatarEditor }

	local v11 = fFlagAXCustomizeTabDeepLink and v9 and {
		name = avatarScreen.AvatarEditor,
		extraProps = { category = v9, customizeTab = data.customizetab }
	} or v10

	local v12 = {
		{ name = avatarScreen.AvatarExperienceLandingPage },
		not fFlagAXCustomizeTabDeepLink and { name = avatarScreen.AvatarEditor } or v11
	}

	if data.itemtype == "character" then
		local avatarEditorCategory, v13 = module24.findAvatarEditorCategory(
			module22.CharacterKey,
			module22.PurchasedCharacterKey
		)

		local v14 = {
			itemId = data.itemid,
			category = avatarEditorCategory,
			subcategory = v13
		}

		table.insert(v12, { name = avatarScreen.OutfitDetails, extraProps = v14 })
	elseif
		data.itemtype == "asset"
		and (not fFlagAXCustomizeTabDeepLink or not v9 or data.itemid ~= nil and data.itemid ~= "")
	then
		local v13, v14 = module24.getCategoryIndicesFromAssetType(data.itemsubtype)

		if fFlagAXCustomizeTabDeepLink and v9 then
			v13 = v9
			v14 = nil
		end

		local customizetabsByCustomizeTab = {
			itemId = data.itemid,
			itemType = module5.ItemType.Asset,
			mountAsFullView = true,
			category = v13,
			subcategory = v14,
			opaquePage = avatarScreen.AvatarEditor
		}

		if fFlagAXCustomizeTabDeepLink and v9 then
			customizetabsByCustomizeTab[navigationParams.customizeTab] = data.customizetab
		end

		table.insert(v12, {
			name = avatarScreen.ItemDetails,
			extraProps = customizetabsByCustomizeTab
		})
	end

	return buildHistoryFromRoute(v12)
end)

addHttpMapping(game:GetFastString("AvatarHttpPattern"), function(p2, p3)
	return Cryo.List.join(p3.history, {
		{
			{ name = avatarScreen.AvatarExperienceLandingPage }
		},
		{
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.AvatarEditor }
		}
	})
end)

addMapping(game:GetFastString("MorePageDeepLinkPattern"), function()
	local v12 = if module45 then module2.Home else module2.More
	return {
		{
			{ name = v12 }
		}
	}
end)

local function subSettingsMapping(p2, p3, p4)
	local v12 = if module45 then module2.Home else module2.More

	local v15 = if module45 then module2.Home else module2.More
	local v13 = {
		{ name = v15 },
		{ name = module2.Settings }
	}

	local v18 = if module45 then module2.Home else module2.More
	return {
		{
			{ name = v12 }
		},
		v13,
		{
			{ name = v18 },
			{ name = module2.Settings },
			{
				name = p4 or module2.SettingsSubPage,
				detail = p2,
				extraProps = { titleKey = p3, transitionAnimation = module19.None }
			}
		}
	}
end

addMapping(game:GetFastString("NotificationSettingsDeepLinkPattern"), function(p2)
	local v9 = module21.static.settings.notifications()

	if defineFastFlag8 and p2 then
		local category = if p2.category ~= "" then p2.category else nil
		local kind = if p2.type ~= "" then p2.type else nil

		if category and kind then
			v9 ..= "/" .. category .. "/" .. kind
		elseif category then
			v9 ..= "/" .. category
		end
	end

	return subSettingsMapping(v9, "Feature.AccountSettings.Heading.Tab.Notifications")
end)

if fFlagEnableNotificationsDeeplink then
	addMapping(game:GetFastString("NotificationsDeepLinkPattern"), function()
		if fFlagStreamNotificationDropdownSingleOwner then
			streamNotificationStore.setActiveBellId(streamNotificationStore.PrimaryBellId)
		end

		streamNotificationStore.setStreamPresented(true)

		if fFlagStreamNotificationDropdownSingleOwner and defineFastFlag9 then
			return {
				{
					{ name = module2.Home }
				}
			}
		end

		return nil
	end)
end

local function getChatEntryPointEnum(entrypoint)
	if type(entrypoint) ~= "string" then
		return chatEntryPointNames.Unknown
	end

	for k, chatEntryPointName in pairs(chatEntryPointNames) do
		if string.lower(k) == string.lower(entrypoint) then
			return chatEntryPointName
		end
	end

	return chatEntryPointNames.Unknown
end

addMapping(game:GetFastString("RoactChatDeepLinkPattern"), function(data, p2)
	local v9 = {
		entryPoint = getChatEntryPointEnum(data.entrypoint)
	}

	if data.chatid == nil and data.userid ~= nil then
		return createConversation(p2.network, "one_to_one", { data.userid }):andThen(function(p3)
			local id = tostring(p3.responseBody.conversations[1].id)
			return {
				{
					{ name = module2.Chat, detail = id, extraProps = v9 }
				}
			}
		end):catch(function()
			return {
				{
					{ name = module2.Chat, extraProps = v9 }
				}
			}
		end)
	end

	return {
		{
			{ name = module2.Chat, detail = data.chatid, extraProps = v9 }
		}
	}
end)

addMapping(game:GetFastString("GameDetailsDeepLinkPattern"), function(data)
	local gameDetail = module2.GameDetail

	local v9 = if defineFastFlag14 and data.context then v7[data.context] else nil

	if fFlagEnableShareLinksInGameDetailEvent then
		module6(data.gameid, defineFastFlag14 and v9 or "GameDetailsDeeplink", {})
	else
		module6(data.gameid, defineFastFlag14 and v9 or "GameDetailsDeeplink")
	end

	if not data.homeroot then
		return {
			{
				{ name = module2.Games }
			},
			{
				{ name = module2.Games },
				{
					name = gameDetail,
					detail = module4.isNotNil(data.gameid, "gameId"),
					extraProps = { mountAsFullView = true, mountAnimation = false }
				}
			}
		}
	end

	local v10

	if fFlagLuaAppSupportDeviceSafeInsets then
		v10 = hardwareSafeAreaInsets.fullscreenGui().AbsoluteSize
	else
		v10 = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.zero
	end

	local v11

	if v10.Y > v10.X and useGameDetailsPeekView() then
		v11 = module2.GameDetail

		if defineFastFlag16 then
			module9("defaultGameDetail")
		end
	elseif defineFastFlag15 then
		v11 = module2.GameDetail

		if defineFastFlag16 then
			module9("overrideExperienceDetailToGameDetail")
		end
	else
		v11 = module2.ExperienceDetail

		if defineFastFlag16 then
			module9("defaultExperienceDetail")
		end
	end

	return {
		{
			{ name = module2.Home }
		},
		{
			{ name = module2.Home },
			{
				name = v11,
				detail = module4.isNotNil(data.gameid, "gameId"),
				extraProps = {
					mountAsFullView = data.fullview == "true",
					mountAnimation = true
				}
			}
		}
	}
end)

addHttpMapping(game:GetFastString("GameDetailsHttpPattern"), function(placeId, p2, data)
	if p2.privateserverlinkcode == nil then
		local gameDetail = module2.GameDetail
		local v9 = placeId
		return gamesMultigetPlaceDetails(data.network, placeId):andThen(function(p3)
			local universeId = tostring(p3.responseBody[1].universeId)

			if fFlagEnableShareLinksInGameDetailEvent then
				module6(universeId, "GameDetailsHTTPDeepLink", {})
			else
				module6(universeId, "GameDetailsHTTPDeepLink")
			end

			local v10 = {
				name = gameDetail,
				detail = universeId,
				extraProps = { mountAsFullView = true, mountAnimation = false }
			}

			if module15 then
				local launchdata = (if data and data.rawQuery then data.rawQuery else p2).launchdata

				if launchdata ~= nil and launchdata ~= "" then
					v10.extraProps.experienceJoinData = { launchData = launchdata }
				end

				local placeidoverride = tonumber(p2.placeidoverride)

				if placeidoverride ~= nil and placeidoverride == tonumber(v9) then
					v10.extraProps.placeIdOverride = tostring(placeidoverride)
				end
			end

			if module14 then
				return module10(data, { v10 }, module2.Games)
			end

			return {
				{
					{ name = module2.Games }
				},
				{
					{ name = module2.Games },
					v10
				}
			}
		end)
	end

	data.analyticsImpls.shareLinksAnalytics.openAppViaShareLink({
		placeId = placeId,
		linkCode = p2.privateserverlinkcode,
		linkType = module18.LongPrivateServerLink
	})

	if type(placeId) ~= "number" then
		placeId = tonumber(placeId)
	end

	experienceService:LaunchExperience({
		placeId = placeId,
		linkCode = p2.privateserverlinkcode
	})

	return nil
end)

addHttpMapping(game:GetFastString("GameDetailsReferralHttpPattern"), function(p2, p3)
	local notNil = module4.isNotNil(p2.placeid, "placeid")
	local gameDetail = module2.GameDetail

	return gamesMultigetPlaceDetails(p3.network, notNil):andThen(function(p4)
		local universeId = tostring(p4.responseBody[1].universeId)

		if fFlagEnableShareLinksInGameDetailEvent then
			module6(universeId, "GameDetailsHTTPReferralDeepLink", {})
		else
			module6(universeId, "GameDetailsHTTPReferralDeepLink")
		end

		return {
			{
				{ name = module2.Games }
			},
			{
				{ name = module2.Games },
				{
					name = gameDetail,
					detail = universeId,
					extraProps = { mountAsFullView = true, mountAnimation = false }
				}
			}
		}
	end)
end)

addMapping(game:GetFastString("ProfileCardDeepLinkPattern"), function(p2)
	local userid = p2.userid or ""

	return {
		{
			{ name = module2.Home },
			{
				name = module2.ProfilePlatform,
				detail = userid,
				extraProps = {
					source = module17.Sources.ProfileDeepLink,
					mountAsFullView = module16 and string.find(p2.entrypoint or "", "^notification") and true or nil
				}
			}
		}
	}
end)

if module42 then
	local module47 = require("@luauforge/bundled/ekv")
	local presenceType = module47.Presence.PresenceEnums.PresenceType
	local usersGetPresence = require("@luauforge/bundled/cpV").Requests.UsersGetPresence
	local module48 = require("@luauforge/bundled/eyT")

	local fFlagFriendSortedByPresenceSignalsImplementation = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagFriendSortedByPresenceSignalsImplementation

	local function overHome(p2)
		return {
			{
				{ name = module2.Home },
				p2
			}
		}
	end

	addMapping(module46, function(p2, p3)
		local v9 = module11(p2)

		if not v9 then
			return {
				{
					{ name = module2.Home }
				}
			}
		end

		local userId = v9.userId

		local v10 = overHome({
			name = module2.ProfilePlatform,
			detail = userId,
			extraProps = { source = module17.Sources.FriendsWidget }
		})

		local function logOutcome(p4, p5, p6, p7)
			if module13 then
				pcall(module12, {
					tapId = v9.tapId,
					shownPresenceType = v9.presenceType,
					shownUniverseId = v9.universeId,
					live = p6,
					refreshResult = p4,
					refreshLatencyMs = p7,
					routedTo = p5
				})
			end
		end

		if not (p3 and p3.network) then
			return v10
		end

		if fFlagFriendSortedByPresenceSignalsImplementation then
			local v11 = module47.Presence.PresenceStore.get()
			local data = v11.GetPresenceByUserId(userId, { skipFetch = true }).data(false)

			local lastTime = os.clock()
			local function elapsedMs()
				return (math.floor((os.clock() - lastTime) * 1000))
			end

			local v12, v13 = usersGetPresence(p3.network, { userId })

			return v12:timeout(defineFastInt / 1000):andThen(function(p4)
				local v14 = math.floor((os.clock() - lastTime) * 1000)
				local v15 = nil

				for k, v17 in p4 and p4.responseBody and p4.responseBody.userPresences or {} do
					if tostring(v17.userId) == userId then
						v15 = module47.Presence.normalizePresenceRawData(v17)
						break
					end
				end

				if p3.isCurrentNavigation and not p3.isCurrentNavigation() then
					local v17 = v15 and "Success" or "MissingRow"

					if module13 then
						pcall(module12, {
							tapId = v9.tapId,
							shownPresenceType = v9.presenceType,
							shownUniverseId = v9.universeId,
							live = v15,
							refreshResult = v17,
							refreshLatencyMs = v14,
							routedTo = "None"
						})
					end

					return {}
				elseif v15 then
					local v17 = v11.GetPresenceByUserId(userId, { skipFetch = true }).data(false)

					if v17 == data then
						v11.UpdateUserPresence(userId, v15, {
							isUpdatedRealtime = false,
							isRealtimeUnknown = true
						})
						v17 = v15
					end

					if v17 then
						local v18

						if v17.userPresenceType == presenceType.InGame and v17.universeId ~= "" then
							v18 = v17.universeId ~= "0"
						else
							v18 = false
						end

						if v18 then
							if module13 then
								pcall(module12, {
									tapId = v9.tapId,
									shownPresenceType = v9.presenceType,
									shownUniverseId = v9.universeId,
									live = v15,
									refreshResult = "Success",
									refreshLatencyMs = v14,
									routedTo = "GameJoinCard"
								})
							end

							return overHome({
								name = module2.GameJoinCard,
								userId = userId,
								joinSource = {
									surface = module17.Sources.FriendsWidget
								}
							})
						end
					end

					if module13 then
						pcall(module12, {
							tapId = v9.tapId,
							shownPresenceType = v9.presenceType,
							shownUniverseId = v9.universeId,
							live = v15,
							refreshResult = "Success",
							refreshLatencyMs = v14,
							routedTo = "Profile"
						})
					end

					return v10
				else
					if module13 then
						pcall(module12, {
							tapId = v9.tapId,
							shownPresenceType = v9.presenceType,
							shownUniverseId = v9.universeId,
							live = nil,
							refreshResult = "MissingRow",
							refreshLatencyMs = v14,
							routedTo = "Profile"
						})
					end

					return v10
				end
			end):catch(function(p4)
				if v13 then
					v13()
				end

				local v14 = module48.Error.isKind(p4, module48.Error.Kind.TimedOut) and "Timeout"
					or "Failure"

				if p3.isCurrentNavigation and not p3.isCurrentNavigation() then
					local v15 = math.floor((os.clock() - lastTime) * 1000)

					if module13 then
						pcall(module12, {
							tapId = v9.tapId,
							shownPresenceType = v9.presenceType,
							shownUniverseId = v9.universeId,
							live = nil,
							refreshResult = v14,
							refreshLatencyMs = v15,
							routedTo = "None"
						})
					end

					return {}
				else
					local v15 = math.floor((os.clock() - lastTime) * 1000)

					if module13 then
						pcall(module12, {
							tapId = v9.tapId,
							shownPresenceType = v9.presenceType,
							shownUniverseId = v9.universeId,
							live = nil,
							refreshResult = v14,
							refreshLatencyMs = v15,
							routedTo = "Profile"
						})
					end

					return v10
				end
			end)
		end

		if module13 then
			pcall(module12, {
				tapId = v9.tapId,
				shownPresenceType = v9.presenceType,
				shownUniverseId = v9.universeId,
				live = nil,
				refreshResult = "NotFetched",
				refreshLatencyMs = nil,
				routedTo = "Profile"
			})
		end

		return v10
	end)
end

if fFlagTCParentChildAutoUpgrade then
	addMapping(game:GetFastString("ProfileTrustedFriendsDeepLinkPattern"), function(p2, p3)
		local userid = p2.userid or ""

		return {
			{
				{ name = module2.Home },
				{
					name = module2.ProfilePlatform,
					detail = userid,
					extraProps = { source = module17.Sources.ProfileDeepLink }
				},
				{
					name = module2.TrustedContactsModal,
					props = {
						userId = userid,
						source = "Deeplink_Profile_TrustedFriends"
					}
				}
			}
		}
	end)
end

addMapping(game:GetFastString("ProfileDeepLinkPattern"), function(p2, p3)
	local notNil = module4.isNotNil(p2.userid, "userId")
	local friendshipsourcetype = p2.friendshipsourcetype
	local profile = module21.user.profile({
		userId = notNil,
		sourceType = friendshipsourcetype
	})

	if friendshipsourcetype == "profileshare" then
		p3.analyticsImpls.socialProfileShareAnalytics.inviteePageLoad(notNil, "playerProfile")
	end

	return {
		{
			{ name = module2.Home }
		},
		{
			{ name = module2.Home },
			{
				name = module2.GenericWebPage,
				detail = profile,
				extraProps = {
					titleKey = "CommonUI.Features.Label.Profile",
					transitionAnimation = module19.None
				}
			}
		}
	}
end)

local function shouldOpenInCommunities(p2)
	local communityListRouting = require("@luauforge/bundled/dQH").CommunityListRouting
	return communityListRouting.isValidGroupId(p2) and communityListRouting.getShouldUseLuaCommunityList()
end

local function communityPostsPage(p2)
	return {
		name = module2.Groups,
		extraProps = { groupId = p2, expandedBranch = "posts", enterFrom = "direct" }
	}
end

local function communityPage(p2, p3, onClose)
	return {
		name = module2.Groups,
		extraProps = {
			groupId = p2,
			source = p3,
			enterFrom = "direct",
			onClose = onClose
		}
	}
end

local function communityWebPage(p2)
	return {
		name = module2.GenericWebPage,
		detail = p2,
		extraProps = {
			titleKey = getFFlagUseCommunitiesTranslation() and "CommonUI.Features.Label.Groups" or "CommonUI.Features.Label.sGroups",
			transitionAnimation = module19.None
		}
	}
end

local function isWebViewPage(p2): boolean
	if p2.name == module2.GenericOpaqueWebPage then
		return true
	end

	local v9 = require("@luauforge/bundled/dQB")[p2.name]
	return type(v9) == "table" and v9.webView == true
end

local function getWebViewUrl(p2)
	local detail = p2.detail

	if type(detail) == "string" and string.match(string.lower(detail), "^https?://") then
		return detail
	end

	return nil
end

local function getWebViewCommunity(detail)
	if detail == nil then
		return nil, nil
	end

	local v9 = string.lower(detail)
	local v10 = string.match(v9, "^[^#?]*")
	return
		string.match(v10, "/communities/(%d+)") or string.match(v10, "/groups/(%d+)"),
		string.match(v9, "#.*")
end

local function replaceWebView(list, value)
	local detail = list[#list].detail

	if type(detail) ~= "string" or not string.match(string.lower(detail), "^https?://") then
		detail = nil
	end

	if detail and string.lower(detail) == string.lower(value) then
		return {}
	end

	return module10({
		history = { (table.move(list, 1, #list - 1, 1, {})) }
	}, { communityWebPage(value) }, module2.Home)
end

local function openCommunityFromWebView(p2, value, items, list)
	local v9 = if list then list[#list] else nil
	local v10 = if v9 then v9[#v9] else nil

	if v9 == nil or v10 == nil then
		return nil
	end

	local v11

	if v10.name == module2.GenericOpaqueWebPage then
		v11 = true
	else
		local v12 = require("@luauforge/bundled/dQB")[v10.name]
		v11 = type(v12) == "table" and v12.webView == true
	end

	if not (v11 and next(items) == nil) then
		return nil
	end

	local detail = v10.detail

	if type(detail) ~= "string" or not string.match(string.lower(detail), "^https?://") then
		detail = nil
	end

	local webViewCommunity, v12 = getWebViewCommunity(detail)
	local v13 = webViewCommunity == p2
	local formatted = `{module20.new("www")}/communities/{p2}{value}`

	if v13 and v12 and v12 ~= "#!/about" and not string.find(value, "#", 1, true) then
		return replaceWebView(v9, formatted .. v12)
	end

	local communityListRouting = require("@luauforge/bundled/dQH").CommunityListRouting

	if not (communityListRouting.isValidGroupId(p2) and communityListRouting.getShouldUseLuaCommunityList()) then
		return replaceWebView(v9, `{string.match(formatted, "^[^#]*")}#!/`)
	end

	local v14 = v9[#v9 - 1]
	local v15

	if v13 then
		if v14 then
			local v16

			if v14.name == module2.GenericOpaqueWebPage then
				v16 = true
			else
				local v17 = require("@luauforge/bundled/dQB")[v14.name]
				v16 = type(v17) == "table" and v17.webView == true
			end

			if v16 then
				v15 = v14.detail

				if type(v15) ~= "string" or not string.match(string.lower(v15), "^https?://") then
					v15 = nil
				end
			end
		end
	else
		v15 = detail or formatted
	end

	if v14 and v14.name == module2.Groups then
		local v16 = table.move(v9, 1, #v9 - 2, 1, {})

		if #v16 == 0 then
			table.insert(v16, { name = module2.Home })
		end

		local v17 = if v14.extraProps then v14.extraProps.onClose else nil
		table.insert(v16, {
			name = module2.Groups,
			extraProps = {
				groupId = p2,
				source = v15,
				enterFrom = "direct",
				onClose = v17
			}
		})
		return { v16 }
	else
		if v13 then
			v9 = table.move(v9, 1, #v9 - 1, 1, {})
		end

		return module10({
			history = { v9 }
		}, {
			{
				name = module2.Groups,
				extraProps = {
					groupId = p2,
					source = v15,
					enterFrom = "direct",
					onClose = nil
				}
			}
		}, module2.Home)
	end

	return nil
end

addMapping(game:GetFastString("GroupsDeepLinkPattern"), function(data)
	local flag = false
	local v9

	if
		data.forumcategoryid
		and data.forumcategoryid ~= ""
		and data.forumpostid
		and data.forumpostid ~= ""
		and data.forumcommentid
		and data.forumcommentid ~= ""
	then
		flag = true
		local forumComment = module21.user.forumComment
		local v10 = {
			groupId = module4.isNotNil(data.groupid, "groupId"),
			categoryId = 0,
			postId = 0,
			commentId = 0
		}

		local v11 = if fFlagLuaAppForumsDeeplinkFix then "category-" .. module4.isNotNil(data.forumcategoryid, "categoryId") else module4.isNotNil(data.forumcategoryid, "categoryId")
		v10.categoryId = v11

		local v12 = if fFlagLuaAppForumsDeeplinkFix then "post-" .. module4.isNotNil(data.forumpostid, "postId") else module4.isNotNil(data.forumpostid, "postId")
		v10.postId = v12

		v10.commentId = module4.isNotNil(data.forumcommentid, "commentId")
		v9 = forumComment(v10)
	else
		v9 = module21.user.group({
			groupId = module4.isNotNil(data.groupid, "groupId")
		})
	end

	if fFlagEnableGroupOverviewPane and fFlagEnableGroupSidebarSdui then
		local groupid = data.groupid
		local communityListRouting = require("@luauforge/bundled/dQH").CommunityListRouting

		if
			communityListRouting.isValidGroupId(groupid)
			and communityListRouting.getShouldUseLuaCommunityList()
		then
			if flag then
				local v10 = {
					{ name = module2.Home }
				}

				local v11 = { name = module2.Home }
				local groupid2 = data.groupid
				return {
					v10,
					{
						v11,
						{
							name = module2.Groups,
							extraProps = {
								groupId = groupid2,
								expandedBranch = "posts",
								enterFrom = "direct"
							}
						},
						communityWebPage(v9)
					}
				}
			else
				local sourceurl = if data.sourceurl and data.sourceurl ~= "" then data.sourceurl else nil

				local v10 = {
					{ name = module2.Home }
				}

				local v11 = { name = module2.Home }
				local groupid2 = data.groupid
				return {
					v10,
					{
						v11,
						{
							name = module2.Groups,
							extraProps = {
								groupId = groupid2,
								source = sourceurl,
								enterFrom = "direct",
								onClose = nil
							}
						}
					}
				}
			end
		end
	end

	return {
		{
			{ name = module2.Home }
		},
		{
			{ name = module2.Home },
			{
				name = module2.GenericWebPage,
				detail = v9,
				extraProps = {
					titleKey = getFFlagUseCommunitiesTranslation() and "CommonUI.Features.Label.Groups" or "CommonUI.Features.Label.sGroups",
					transitionAnimation = module19.None
				}
			}
		}
	}
end)

if fFlagEnableCommunitiesHttpDeepLink then
	local function fn(p2, value, p3, p4)
		if defineFastFlag17 then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(defineFastString)
		end

		local v9 = string.find(value, "#!")
		local flag = true
		local v10

		if v9 then
			local v11 = string.sub(value, v9 + 2)

			if v11 ~= "/about" and v11 ~= "" then
				flag = false
			end

			local v12 = string.match(string.lower(v11), "^/([^/?#]*)")
			v10 = v12 == "forums" or v12 == "announcements"
		else
			v10 = false
		end

		if flag then
			return {
				{
					{ name = module2.Home },
					{
						name = module2.ProfilePlatform,
						detail = p2,
						extraProps = {
							profileType = module17.ProfileTypes.Community,
							source = module17.Sources.ProfileDeepLink
						}
					}
				}
			}
		end

		local formatted = `{module20.new("www")}/communities/{p2}{value}`

		if not (fFlagEnableGroupOverviewPane and fFlagEnableGroupSidebarSdui and v10) then
			return {
				{
					{ name = module2.Home },
					{
						name = module2.GenericWebPage,
						detail = formatted,
						extraProps = {
							titleKey = getFFlagUseCommunitiesTranslation() and "CommonUI.Features.Label.Groups" or "CommonUI.Features.Label.sGroups",
							transitionAnimation = module19.None
						}
					}
				}
			}
		end

		local communityListRouting = require("@luauforge/bundled/dQH").CommunityListRouting

		if
			communityListRouting.isValidGroupId(p2)
			and communityListRouting.getShouldUseLuaCommunityList()
		then
			return {
				{
					{ name = module2.Home },
					{
						name = module2.Groups,
						extraProps = {
							groupId = p2,
							expandedBranch = "posts",
							enterFrom = "direct"
						}
					},
					communityWebPage(formatted)
				}
			}
		end

		return {
			{
				{ name = module2.Home },
				{
					name = module2.GenericWebPage,
					detail = formatted,
					extraProps = {
						titleKey = getFFlagUseCommunitiesTranslation() and "CommonUI.Features.Label.Groups" or "CommonUI.Features.Label.sGroups",
						transitionAnimation = module19.None
					}
				}
			}
		}
	end

	if require("@luauforge/bundled/gtL") then
		local function fn2(p2, p3, p4, p5)
			local v9 = if type(p5) == "table" then p5.history else nil
			return openCommunityFromWebView(p2, p3, p4, v9) or fn(p2, p3, p4, p5)
		end

		local function registerEngineOnlyHttpPattern(p2, p3)
			local function register(value)
				default:registerURL(value:gsub("%%", "\\"), p3)
			end

			for k, v9 in pairs({ "www", "web", "" }) do
				default:registerURL(
					(UrlBuilder.new(v9) .. "(/[A-Za-z][A-Za-z](%-[A-Za-z0-9][A-Za-z0-9][A-Za-z0-9]?)?)?" .. p2):gsub(
						"%%",
						"\\"
					),
					p3
				)
				default:registerURL(
					(UrlBuilder.new(v9, { secure = false }) .. "(/[A-Za-z][A-Za-z](%-[A-Za-z0-9][A-Za-z0-9][A-Za-z0-9]?)?)?" .. p2):gsub(
						"%%",
						"\\"
					),
					p3
				)
			end

			for i, v9 in ipairs(v5) do
				default:registerURL((v9 .. p2):gsub("%%", "\\"), p3)
			end
		end

		addHttpMapping("/communities/([1-9]%d*)(/[^/#?]+)$", fn2, {
			engineHandlingPolicy = "Any"
		})

		addHttpMapping("/communities/([1-9]%d*)(/[^/#?]+#!/about)$", fn2, {
			engineHandlingPolicy = "Any"
		})

		registerEngineOnlyHttpPattern("/communities/(?![1-9]%d*/[^/#?]+(#!/about)?$)%d+.*", {
			engineHandlingPolicy = "ExternalOriginOnly"
		})

		table.insert(result, { game:GetFastString("CommunitiesHttpPattern"), fn })
		addHttpMapping(game:GetFastString("GroupsHttpPattern"), fn, {
			engineHandlingPolicy = "ExternalOriginOnly"
		})
	else
		addHttpMapping(game:GetFastString("CommunitiesHttpPattern"), fn, {
			engineHandlingPolicy = "ExternalOriginOnly"
		})

		addHttpMapping(game:GetFastString("GroupsHttpPattern"), fn, {
			engineHandlingPolicy = "ExternalOriginOnly"
		})
	end
end

addMapping(game:GetFastString("ContactsDeepLinkPattern"), function(p2, p3)
	local v9

	if p2.contactid and p2.contactid ~= "" then
		v9 = {
			name = module2.ProfilePlatform,
			detail = p2.contactid,
			extraProps = { profileType = constants.CONTACT }
		}
	else
		v9 = { name = 0, detail = "", extraProps = 0 }
		local v10

		if fFlagCiDeprecateFindFriendsModal then
			v10 = module2.ContactImporter
		elseif contactImporterModalInfo:isUserOptedInLocalStorage(
			AppStorageService,
			not (localPlayer and localPlayer.UserId) and "" or tostring(localPlayer.UserId)
		) then
			v10 = module2.ContactsList
		else
			v10 = module2.ContactImporter
		end

		v9.name = v10

		local v12 = if fFlagCiDeprecateFindFriendsModal then p2.entryPoint else nil
		v9.extraProps = { isPhoneVerified = true, entryPoint = v12 }
	end

	return { if fFlagCiDeprecateFindFriendsModal then {
			{ name = module2.Home },
			v9
		} else {
			{ name = module2.Home },
			{ name = module2.AddFriendsPage },
			v9
		} }
end)

addHttpMapping(game:GetFastString("StaticShareLinkHttpPattern"), function(p2, p3, p4, p5)
	return module30(p2, p3, Cryo.Dictionary.join(p4, { isViaAppsFlyer = false }), p5)
end)

local function fn(p2, p3)
	return module29(Cryo.Dictionary.join(p2, { isViaAppsFlyer = false }), p3, true)
end

addConnectionsHttpMapping(game:GetFastString("ShareLinkHttpPattern"), fn)
addConnectionsHttpMapping(game:GetFastString("ShortShareLinkHttpPattern"), fn)

addMapping(game:GetFastString("StaticShareLinkDeepLinkPattern"), function(p2, p3, p4, p5)
	return module30(p2, p3, Cryo.Dictionary.join(p4, { isViaAppsFlyer = true }), p5)
end)

addMapping(game:GetFastString("ShareLinkDeepLinkPattern"), function(p2, p3)
	return module29(Cryo.Dictionary.join(p2, { isViaAppsFlyer = true }), p3)
end)

local function fn2(p2, p3)
	return module29(Cryo.Dictionary.join(p2, { isViaAppsFlyer = false }), p3)
end

addHttpMapping(game:GetFastString("ShareLinkHttpPattern"), fn2)
addHttpMapping(game:GetFastString("ShortShareLinkHttpPattern"), fn2)

if game:GetFastFlag("EnableJoinLinkWebDeepLink") then
	addHttpMapping(game:GetFastString("JoinLinkHttpPattern"), function(p2, p3, p4)
		return module31(p2, p3, p4)
	end)
end

addMapping(game:GetFastString("CatalogEquipDeepLinkPattern"), function(p2)
	local v9 = {
		itemId = p2.itemid,
		itemType = p2.itemtype,
		wasItemEquipped = false,
		fetchItemFailed = false
	}

	return {
		{
			{ name = avatarScreen.AvatarExperienceLandingPage }
		},
		{
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.Catalog, extraProps = v9 }
		}
	}
end)

addMapping(game:GetFastString("CatalogSearchDeepLinkPattern"), function(data)
	local v10 = {
		{
			{ name = avatarScreen.AvatarExperienceLandingPage }
		}
	}
	local v9 = {
		["creatorName"] = data.creatorname,
		minPrice = data.minprice,
		maxPrice = data.maxprice,
		salesTypeFilter = data.salestypefilter,
		includeNotForSale = data.includenotforsale,
		sortType = data.sorttype,
		sortAggregation = data.sortaggregation,
		category = data.category,
		subcategory = data.subcategory,
		taxonomy = data.taxonomy,
		keyword = data.keyword,
		topics = data.topics,
		wearTimeFilter = data.wearTimeFilter
	}

	if v9.keyword then
		table.insert(v10, {
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.CatalogSearch, extraProps = v9 }
		})
		return v10
	end

	table.insert(v10, {
		{ name = avatarScreen.AvatarExperienceLandingPage },
		{ name = avatarScreen.Catalog, extraProps = v9 }
	})

	return v10
end)

addMapping(game:GetFastString("ExperienceSortDeepLinkPattern"), function(p2, ...)
	if not p2.sortId then
		return
	end

	local v9, v10 = module27(p2.sortId)

	local v13 = { name = module2.Home }

	local v15 = if fFlagLuaAppSortDeeplinkFix then module2.DeeplinkGamesList else module2.GamesList
	return {
		{
			v13,
			{
				name = v15,
				detail = v9,
				extraProps = {
					sortName = v9,
					pageContext = not fFlagLuaAppSortDeeplinkFix and "Deeplink" or nil,
					isOmni = v10,
					sortIndex = not fFlagLuaAppSortDeeplinkFix and v10 and 1 or nil
				}
			}
		}
	}
end)

addMapping(game:GetFastString("CatalogDeepLinkPattern"), function()
	return {
		{
			{ name = avatarScreen.AvatarExperienceLandingPage }
		},
		{
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.Catalog }
		}
	}
end)

addMapping(game:GetFastString("ItemDetailsDeepLinkPattern"), function(p2)
	local notNil = module4.isNotNil(p2.itemid, "itemId")

	local notNil2 = module4.isNotNil(p2.itemtype, "itemType")
	local v9 = nil

	for k, v11 in pairs(module5.ItemType) do
		if string.lower(notNil2) == string.lower(v11) then
			v9 = v11
			break
		end
	end

	local v11 = {
		{
			{ name = avatarScreen.AvatarExperienceLandingPage }
		},
		{
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.Catalog }
		}
	}

	local v12 = tostring(v9) .. tostring(notNil)
	local v13 = avatarScreen.ItemDetails

	if module40 and v9 == module5.ItemType.Look then
		v13 = avatarScreen.LookDetails
	end

	local v14 = {
		name = v13,
		detail = v12,
		extraProps = {
			itemId = notNil,
			itemType = v9,
			mountAsFullView = true,
			mountAnimation = false
		}
	}

	if v9 ~= nil then
		table.insert(v11, {
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.Catalog },
			v14
		})
	end

	return v11
end)

addHttpMapping(game:GetFastString("ItemDetailsHttpPattern"), function(p2, p3, p4)
	local asset = module5.ItemType.Asset
	local v9 = asset .. p2

	return Cryo.List.join(p4.history, {
		{
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.Catalog }
		}
	}, {
		{
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.Catalog },
			{
				name = avatarScreen.ItemDetails,
				detail = v9,
				extraProps = {
					itemId = p2,
					itemType = asset,
					mountAsFullView = true,
					mountAnimation = false
				}
			}
		}
	})
end)

if defineFastFlag11 then
	addHttpMapping(game:GetFastString("BundleItemDetailsHttpPattern"), function(p2, p3, p4)
		local bundle = module5.ItemType.Bundle
		local v9 = bundle .. p2
		local history = p4.history
		return Cryo.List.join(history, {
			{
				{ name = avatarScreen.AvatarExperienceLandingPage },
				{ name = avatarScreen.Catalog },
				{
					name = avatarScreen.ItemDetails,
					detail = v9,
					extraProps = {
						itemId = p2,
						itemType = bundle,
						mountAsFullView = true,
						mountAnimation = false
					}
				}
			}
		})
	end)
end

if module40 then
	addHttpMapping(game:GetFastString("LookItemDetailsHttpPattern"), function(p2, p3, p4)
		local v9 = module5.ItemType.Look .. p2
		local history = p4.history

		return Cryo.List.join(history, {
			{
				{ name = avatarScreen.AvatarExperienceLandingPage },
				{ name = avatarScreen.Catalog },
				{
					name = avatarScreen.LookDetails,
					detail = v9,
					extraProps = { itemId = p2, mountAsFullView = true }
				}
			}
		})
	end)
end

if module34 then
	addMapping(game:GetFastString("ItemRedemptionDeepLinkPattern"), function(p2)
		local notNil = module4.isNotNil(p2.itemid, "itemId")

		local notNil2 = module4.isNotNil(p2.itemtype, "itemType")
		local v9 = nil

		for k, v11 in pairs(module5.ItemType) do
			if string.lower(notNil2) == string.lower(v11) then
				v9 = v11
				break
			end
		end

		local v11 = {
			{
				{ name = avatarScreen.AvatarExperienceLandingPage }
			},
			{
				{ name = avatarScreen.AvatarExperienceLandingPage },
				{ name = avatarScreen.Catalog }
			}
		}

		local v12 = tostring(v9) .. tostring(notNil)
		local v13 = {
			name = avatarScreen.ItemDetails,
			detail = v12,
			extraProps = {
				itemId = notNil,
				itemType = v9,
				mountAsFullView = true,
				mountAnimation = false,
				redeemQRCodeItem = true
			}
		}

		if v9 ~= nil then
			table.insert(v11, {
				{ name = avatarScreen.AvatarExperienceLandingPage },
				{ name = avatarScreen.Catalog },
				v13
			})
		end

		return v11
	end)
end

addHttpMapping(game:GetFastString("CatalogHttpPattern"), function(p2, p3)
	if module44 then
		return Cryo.List.join(p3.history, {
			{
				{ name = avatarScreen.AvatarExperienceLandingPage },
				{
					name = avatarScreen.Catalog,
					extraProps = module25.convertCatalogSearchParamsV1ToV2(p2)
				}
			}
		})
	end

	return Cryo.List.join(p3.history, {
		{
			{ name = avatarScreen.AvatarExperienceLandingPage },
			{ name = avatarScreen.Catalog }
		}
	})
end)

local function fn3(p2)
	local filter = if p2.filter and p2.filter ~= "" then p2.filter else nil
	local section

	if fFlagFriendsDeepLinkScrollToCandidates and p2.section and p2.section ~= "" then
		section = p2.section
	end

	local v10 = {
		{ name = module2.Home }
	}

	local v12 = { name = module2.Home }

	local v14 = if fFlagFriendsDeepLinkUseConnectionsHub then module2.CoHubMyConnections else module2.ViewFriends
	local v15

	if fFlagFriendsDeepLinkInitialFilter and filter then
		v15 = { initialFilter = filter, initialSection = 0 }

		if not fFlagFriendsDeepLinkScrollToCandidates then
			section = nil
		end

		v15.initialSection = section
	end

	return {
		v10,
		{
			v12,
			{ name = v14, extraProps = v15 }
		}
	}
end

addMapping(game:GetFastString("FriendsPageDeepLinkPattern"), fn3)

if fFlagFriendsDeepLinkInitialFilter then
	addMapping(game:GetFastString("FriendsPageWithQueryDeepLinkPattern"), fn3)
end

if fFlagEnablePlusUpsellDeepLink then
	addMapping(game:GetFastString("PlusUpsellDeepLinkPattern"), function(): nil
		module28.initiateRobloxSubscriptionPurchase(
			nil,
			nil,
			nil,
			surfaceName.DeepLinkUpsell,
			surfaceContext.InApp
		)

		return nil
	end)
end

if fFlagEnablePlusReferralDashboardDeepLink then
	addMapping(game:GetFastString("PlusReferralDashboardDeepLinkPattern"), function()
		return {
			{
				{ name = module2.Home }
			},
			{
				{ name = module2.Home },
				{ name = module2.PlusReferralDashboard }
			}
		}
	end)
end

if fFlagEnableTimespentAuditPage then
	game:DefineFastString("TimespentAuditPageDeepLinkPattern", "roblox.*://navigation/timespent_audit")

	addMapping(game:GetFastString("TimespentAuditPageDeepLinkPattern"), function()
		return {
			{
				{ name = module2.Home }
			},
			{
				{ name = module2.Home },
				{ name = module2.TimespentAuditPage }
			}
		}
	end)
end

local module47 = require("@luauforge/bundled/gtM")

if fFlagEnablePlusReferralLandingSheet then
	addMapping(game:GetFastString("PlusSubscribeDeepLinkPattern"), function(data, p2): nil
		local referrer_id = if data.referrer_id then tonumber(data.referrer_id) or nil else nil
		local surface = data.surface or "DeepLinkUpsell"
		local entrypoint

		if fFlagEnablePlusReferralEntrypointTelemetry then
			entrypoint = data.entrypoint or module28.Entrypoint.DeepLink
		else
			entrypoint = nil
		end

		local v9 = fFlagPlusSubscribeDeepLinkIncludeUpgrades and {
			includeUpgrades = string.lower(data.includeUpgrades or data.includeupgrades or "") == "true"
		} or nil

		if not module38 then
			module28.initiateRobloxSubscriptionPurchase(
				nil,
				nil,
				nil,
				surface,
				surfaceContext.InApp,
				v9,
				entrypoint and { entrypoint = entrypoint } or nil,
				referrer_id
			)

			return nil
		end

		local surface_context = string.lower(data.surface_context or "")
		local v10

		if surface_context == "ingame" then
			v10 = surfaceContext.InGame
		elseif surface_context == "web" then
			v10 = surfaceContext.Web
		elseif surface_context == "unspecified" then
			v10 = surfaceContext.Unspecified
		else
			v10 = surfaceContext.InApp
		end

		local openTTSheet = module28.openTTSheet
		local resetRobloxSubscriptionPurchaseConfiguration = module28.resetRobloxSubscriptionPurchaseConfiguration
		module47.routePlusSubscribe(data, {
			openClaimSheet = openTTSheet and function(p3)
				resetRobloxSubscriptionPurchaseConfiguration()

				local v11 = nil

				if data.surface and data.surface ~= "" then
					local surface2 = string.lower(data.surface)

					for k, v13 in pairs(surfaceName) do
						if string.lower(v13) == surface2 then
							v11 = v13
							break
						end
					end
				end

				openTTSheet(p3, v11, v10)
			end or nil,
			acceptCallback = acceptedNavigationCallback,
			followCallback = function(p3)
				local module48 = require("@luauforge/bundled/gtN")

				local v11 = if module33 and type(p2) == "table" and type(p2.history) == "table" then p2.history else nil

				module48(result, p3, v11)
			end,
			startPaidPurchase = function(data2)
				resetRobloxSubscriptionPurchaseConfiguration()

				local v11 = data2
					and {
						title = data2.title,
						description = data2.description,
						ctaText = data2.ctaText
					}
					or nil

				module28.initiateRobloxSubscriptionPurchase(
					v11,
					nil,
					nil,
					surface,
					v10,
					v9,
					entrypoint and { entrypoint = entrypoint } or nil,
					referrer_id
				)
			end
		})

		return nil
	end)
end

if defineFastFlag10 then
	addMapping(game:GetFastString("BuyRobuxDeepLinkPattern"), function(p2)
		local v9 = {}

		if p2.analyticid and p2.analyticid ~= "" then
			v9.analyticId = p2.analyticid
		end

		if p2.product_id and p2.product_id ~= "" then
			v9.productId = p2.product_id
		end

		local v11 = {
			{ name = module2.Home }
		}

		local v13 = { name = module2.Home }
		local v14 = { name = module2.PurchaseRobux, extraProps = 0 }

		if not next(v9) then
			v9 = nil
		end

		v14.extraProps = v9
		return {
			v11,
			{ v13, v14 }
		}
	end)
end

if fFlagEnableSchoolEntry then
	addMapping(game:GetFastString("AddSchoolDeepLinkPattern"), function(p2)
		local v9 = {}

		if p2.source and p2.source ~= "" then
			v9.source = p2.source
		end

		local v10

		if fFlagSchoolDeepLinkUseConnectionsHub then
			v10 = module2.ConnectionsHub
		else
			v10 = module2.AddFriendsPage
		end

		local v13 = { name = module2.Home }

		local v15 = { name = module2.Schools, extraProps = 0 }

		if not next(v9) then
			v9 = nil
		end

		v15.extraProps = v9
		return {
			{
				v13,
				{ name = v10 },
				v15
			}
		}
	end)
end

if module36() then
	addMapping(game:GetFastString("GiftCardsPageDeepLinkPattern"), function()
		return {
			{
				{ name = module2.Home }
			},
			{
				{ name = module2.Home },
				{
					name = module2.GenericWebPage,
					detail = module21.static.giftCards(),
					extraProps = {
						titleKey = "CommonUI.Features.Label.GiftCards",
						transitionAnimation = module19.None
					}
				}
			}
		}
	end)
end

local function handleCurrencyTransferLink(data, p2)
	local direction = data.direction

	if not direction or direction ~= "send" and direction ~= "receive" then
		return nil
	end

	if direction == "send" then
		if not data.userid or data.userid == "" then
			return nil
		end

		if fFlagCurrencyTransferDeepLinkValidateSender and data.senderid and data.senderid ~= "" then
			local userId

			if localPlayer and localPlayer.UserId and localPlayer.UserId ~= 0 then
				userId = tostring(localPlayer.UserId)
			end

			if userId == nil or userId ~= data.senderid then
				return nil
			end
		end
	elseif not data.transferrequestid or data.transferrequestid == "" then
		return nil
	end

	local v9 = { direction = direction }

	if direction == "send" then
		v9.recipientUserId = data.userid

		if data.transferorigination then
			v9.transferOrigination = data.transferorigination
		end
	else
		v9.transferId = data.transferrequestid

		if fFlagSduiOpenIncomingTransferUpsellAction then
			local promptid = data.promptid

			if promptid ~= nil and promptid ~= "" then
				v9.homepagePromptId = promptid
			end
		end
	end

	return {
		{
			{ name = module2.Home }
		},
		{
			{ name = module2.Home },
			{ name = module2.TransferRobuxFlow, extraProps = v9 }
		}
	}
end

if fFlagEnableCurrencyTransferDeepLink then
	addMapping(game:GetFastString("CurrencyTransferDeepLinkPattern"), handleCurrencyTransferLink)
end

if module39() then
	addMapping(game:GetFastString("SystemMessageDeepLinkPattern"), function()
		return {
			{
				{ name = module2.Home }
			},
			{
				{ name = module2.Home },
				{
					name = module2.GenericWebPage,
					detail = module21.static.messages(),
					extraProps = {
						titleKey = "CommonUI.Features.Label.Messages",
						transitionAnimation = module19.None
					}
				}
			}
		}
	end)
end

if game:GetFastFlag("EnableExternalWebDeeplink") then
	addMapping(game:GetFastString("ExternalWebUrlDeepLinkPattern"), function(p2)
		local v9, v10

		if p2.domain == module26.ExternalWebDomainEnum.Zendesk then
			v9 = module26.getZendeskUrl(p2)
			v10 = module26.getZendeskWebViewTitleKey(p2.type)
		end

		if v9 then
			return {
				{
					{ name = module2.Home }
				},
				{
					{ name = module2.Home },
					{
						name = module2.GenericWebPage,
						detail = v9,
						extraProps = {
							titleKey = v10,
							transitionAnimation = module19.None
						}
					}
				}
			}
		end

		return nil
	end)
end

if module35() then
	addMapping(game:GetFastString("CrossDeviceLoginDeepLinkPattern"), function(p2)
		local notNil = module4.isNotNil(p2.code, "code")
		local source = p2.source

		local v12 = if module45 then module2.Home else module2.More
		return {
			{
				{ name = v12 },
				{
					name = module2.CrossDeviceLogin,
					extraProps = { code = notNil, source = source }
				}
			}
		}
	end)
end

addMapping(game:GetFastString("EventDetailsPageDeepLinkPattern"), function(p2)
	return {
		{
			{ name = module2.Home }
		},
		{
			{ name = module2.Home },
			{
				name = module2.EventDetails,
				detail = module4.isNotNil(p2.eventid, "eventid")
			}
		}
	}
end)

addMapping(game:GetFastString("AppealsPortalDeepLinkPattern"), function(p2)
	local v12 = if module45 then module2.Home else module2.More
	local v13 = { name = module2.GenericWebPage, detail = 0, extraProps = 0 }
	local v14 = if p2.vid then module21.static.appealsPortal.violation({
		id = p2.vid,
		source = "deeplink"
	}) else module21.static.appealsPortal.main({ source = "deeplink" })
	v13.detail = v14

	v13.extraProps = { titleKey = "Feature.AppealsPortal.Label.ReportAndAppeals" }
	return {
		{
			{ name = v12 },
			v13
		}
	}
end)

if getFFlagEnableSupportCenter() then
	addMapping(game:GetFastString("SupportCenterDeepLinkPattern"), function(data)
		local ticketid = data.ticketid or data.ticketId
		local universeid = data.universeid or data.universeId
		local v9 = if universeid and universeid ~= "" then tonumber(universeid) else nil
		local v10

		if ticketid and ticketid ~= "" and v9 then
			v10 = module21.static.supportCenter.ticket({
				universeId = v9,
				ticketId = ticketid
			})
		else
			v10 = module21.static.supportCenter.main()
		end

		local v14 = if module45 then module2.Home else module2.More
		return {
			{
				{ name = v14 },
				{
					name = module2.GenericWebPage,
					detail = v10,
					extraProps = { titleKey = "CommonUI.Features.Label.SupportCenter" }
				}
			}
		}
	end)
end

if defineFastFlag then
	addMapping(game:GetFastString("PrivacySettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.privacy(),
			"Feature.AccountSettings.Heading.Tab.Privacy"
		)
	end)
end

if defineFastFlag7 then
	addMapping(game:GetFastString("AppPermissionsSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.appPermissions(),
			"Feature.AccountSettings.Heading.Tab.AppPermissions"
		)
	end)

	addMapping(game:GetFastString("ScreentimeSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.screentimeSettings(),
			"Feature.AccountSettings.Heading.ScreenTime"
		)
	end)

	addMapping(game:GetFastString("CommunicationSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.communicationSettings(),
			"Feature.AccountSettings.Heading.Communications"
		)
	end)

	addMapping(game:GetFastString("BlockedUsersSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.blockedUsersSettings(),
			"Feature.AccountSettings.Heading.BlockedUsersV2"
		)
	end)

	addMapping(game:GetFastString("BlockedExpSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.blockedExperiencesSettings(),
			"Feature.AccountSettings.Heading.BlockedExperiences"
		)
	end)

	addMapping(game:GetFastString("ExperienceChatSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.experienceChatSettings(),
			"Feature.AccountSettings.Heading.ExperienceChat"
		)
	end)

	addMapping(game:GetFastString("PartySettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.partySettings(),
			"Feature.AccountSettings.Label.Party"
		)
	end)

	addMapping(game:GetFastString("VoiceSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.voiceSettings(),
			"Feature.AccountSettings.Heading.VoiceChat"
		)
	end)

	addMapping(game:GetFastString("TradingInventorySettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.tradingInventorySettings(),
			"Feature.AccountSettings.Heading.TradingAndInventory"
		)
	end)

	addMapping(game:GetFastString("FriendsContactsSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.friendsContactsSettings(),
			"Feature.AccountSettings.Heading.FriendsAndContacts"
		)
	end)

	addMapping(game:GetFastString("PrivateServerSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.privateServerSettings(),
			"Feature.AccountSettings.Heading.PrivateServers"
		)
	end)

	addMapping(game:GetFastString("VisibilitySettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.visibilitySettings(),
			"Feature.AccountSettings.Heading.Visibility"
		)
	end)
end

if defineFastFlag2 then
	addMapping(game:GetFastString("ParentalControlsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.parentalControls(),
			"Feature.AccountSettings.Heading.Tab.ParentalControls"
		)
	end)
end

if defineFastFlag3 then
	addMapping(game:GetFastString("AccountInfoDeepLinkPattern"), function()
		local account = module21.static.settings.account()
		local v9 = if module37 then module2.AccountInfo else nil
		return subSettingsMapping(account, "Feature.AccountSettings.Heading.Tab.AccountInfo", v9)
	end)
end

addMapping(game:GetFastString("SpendingSettingsDeepLinkPattern"), function()
	return subSettingsMapping(
		module21.static.settings.billing(),
		"Feature.AccountSettings.Heading.Tab.Billing"
	)
end)

if defineFastFlag4 then
	addMapping(game:GetFastString("RobuxSettingsDeepLinkPattern"), function()
		return subSettingsMapping(
			module21.static.settings.robux(),
			"Feature.AccountSettings.Heading.Tab.Robux"
		)
	end)
end

addMapping(game:GetFastString("SecuritySettingsDeepLinkPattern"), function()
	return subSettingsMapping(
		module21.static.settings.security(),
		"Feature.AccountSettings.Heading.Tab.Security"
	)
end)

addMapping(game:GetFastString("SubscriptionsSettingsDeepLinkPattern"), function()
	return subSettingsMapping(
		module21.static.settings.subscriptions(),
		"Feature.AccountSettings.Heading.Tab.Subscriptions"
	)
end)

if defineFastFlag5 then
	addMapping(
		game:GetFastString("DevicePreferencesDeepLinkPattern") .. ((module32 or fFlagUIScaleDiscoveryEducation) and ".*" or ""),
		function(p2)
			local callback = p2.callback

			if fFlagNavigationCallbackParam and callback ~= nil then
				if not require("@luauforge/bundled/fXm")(result, callback) then
					callback = nil
				end
			else
				callback = nil
			end

			local v9 = callback ~= nil and { callback = callback } or nil

			if fFlagUIScaleDiscoveryEducation and p2.focus == "ui_scale" then
				v9 = v9 or {}
				v9.focusUIScaleMode = true
			end

			local v13 = if module45 then module2.Home else module2.More
			return {
				{
					{ name = v13 },
					{ name = module2.Settings },
					{ name = module2.Accessibility, extraProps = v9 }
				}
			}
		end
	)
end

local function copyHistory(history)
	local result2 = {}

	for k, item in history do
		local clones = {}

		for k2, v9 in item do
			local clone = table.clone(v9)

			if type(clone.extraProps) == "table" then
				clone.extraProps = table.clone(clone.extraProps)
			end

			clones[k2] = clone
		end

		result2[k] = clones
	end

	return result2
end

local function topPageShowsWebView(list): boolean
	local item = list[#list]
	local v9 = if item then item[#item] else nil

	if v9 == nil then
		return false
	end

	local v10 = require("@luauforge/bundled/dQB")[v9.name]
	return type(v10) == "table" and v10.webView == true
end

local function homeHistory()
	return {
		{
			{ name = module2.Home }
		}
	}
end

if module32 then
	addMapping(game:GetFastString("RobloxSubscriptionOnboardingSheetDeepLinkPattern"), function(p2, p3)
		require("@luauforge/bundled/gtO").request()

		if not module33 then
			return {
				{
					{ name = module2.Home }
				}
			}
		end

		local module48 = require("@luauforge/bundled/gtP")

		local history = if type(p3) == "table" and type(p3.history) == "table" then p3.history else nil

		if history == nil then
			if p2.source == module48.rowReturnSource then
				local history2 = module48.getHistory()

				if history2 ~= nil then
					return copyHistory(history2)
				end
			end

			module48.forgetHistory()
			return homeHistory()
		else
			local v9 = history[#history]
			local v10 = if v9 then v9[#v9] else nil
			local v11

			if v10 == nil then
				v11 = false
			else
				local v12 = require("@luauforge/bundled/dQB")[v10.name]
				v11 = type(v12) == "table" and v12.webView == true
			end

			if v11 then
				module48.forgetHistory()
				return homeHistory()
			end

			module48.rememberHistory(copyHistory(history))
			return nil
		end
	end)
end

if defineFastFlag6 then
	addMapping(game:GetFastString("LaunchDestinationDeepLinkPattern"), function()
		local v12 = if module45 then module2.Home else module2.More
		return {
			{
				{ name = v12 },
				{ name = module2.Settings },
				{ name = module2.Accessibility }
			}
		}
	end)
end

if getFFlagEnableSecurityAlertDeeplink() then
	addMapping(game:GetFastString("SecurityAlertDeepLinkPattern"), function(data, p2)
		if not data.payload or data.payload == "" or not data.username or data.username == "" then
			return {
				{
					{ name = module2.Home }
				}
			}
		end

		local v9 = if getFFlagGenerateLinkWithChannel() then module21.static.securityAlertWithChannel({
			payload = data.payload,
			username = data.username,
			channel = data.channel or ""
		}) else module21.static.securityAlert({
			payload = data.payload,
			username = data.username
		})

		return {
			{
				{ name = module2.Home }
			},
			{
				{ name = module2.Home },
				{
					name = module2.SecurityAlertInfo,
					detail = v9,
					extraProps = { transitionAnimation = module19.None }
				}
			}
		}
	end)
end

addMapping(game:GetFastString("SquadLobbyDeepLinkPattern"), function(p2, p3)
	local notNil = module4.isNotNil(p2.partyid, "partyId")
	return {
		{
			{
				name = module2.SquadLobby,
				detail = notNil,
				extraProps = fFlagEnableSquadDeeplinkWithChatId and {
					conversationId = p2.chatid
				} or nil
			}
		}
	}
end)

addMapping(game:GetFastString("FAEUpsellOverlayDeepLinkPattern"), function(p2)
	local v9 = v6[module4.isNotNil(p2.source, "source")] or ""
	local v10 = p2.is_phase2 == "true"

	return {
		{
			{
				name = module2.FAEUpsellOverlay,
				extraProps = { source = v9, isPhase2 = v10 }
			}
		}
	}
end)

if fFlagEnableAmpV2Wizard then
	addMapping("roblox.*://navigation/odp_checkpoint_resume.*", module.getOdpCheckpointDeepLinkRoute)
end

addMapping(game:GetFastString("FAEDeepLinkPattern"), function(p2)
	local v9 = v6[module4.isNotNil(p2.source, "source")] or ""

	return {
		{
			{
				name = module2.FAE,
				extraProps = { source = v9 }
			}
		}
	}
end)

if fFlagEnableAmpWizardDeepLink then
	addMapping(game:GetFastString("AmpWizardDeepLinkPattern"), function(data)
		local notNil = module4.isNotNil(data.feature_name, "feature_name")

		local v11 = { name = module2.AmpWizardContainer, extraProps = 0 }
		local v12 = {
			featureName = notNil,
			nameSpace = data.namespace,
			entryPointEventCtx = data.entry_point,
			returnPage = data.returnpage,
			targetUserId = 0
		}
		local v13 = if fFlagEnableAmpWizardDeepLinkValidateUserId then data.user_id else nil
		v12.targetUserId = v13
		v11.extraProps = v12
		return {
			{ v11 }
		}
	end)
end

if fFlagEnableAccountUnlockDeepLink then
	addMapping(game:GetFastString("AccountUnlockDeepLinkPattern"), function(p2)
		local v9 = if fFlagAccountUnlockAllowMissingUserId then p2.user_id else module4.isNotNil(p2.user_id, "user_id")

		return {
			{
				{ name = module2.Home },
				{
					name = module2.AccountUnlock,
					extraProps = { targetUserId = v9 }
				}
			}
		}
	end)
end

if defineFastFlag12 then
	addMapping(game:GetFastString("EnterAppFromWidget"), function(p2): nil
		module7("Default", p2.entry_point)
		return nil
	end)
end

addMapping(game:GetFastString("EnterAppFromLockScreenWidget"), function(p2, p3): nil
	module8("Default")
	return nil
end)

if not fFlagEnablePlusWebviewDeepLink then
	return result
end

local v9 = UrlBuilder.new("www") .. "/plus"

if fFlagCampaignDeepLinkRefreshEligibility then
	v9 ..= "?plusDays=true"
end

local function plusWebviewHandler(p2, p3)
	return {
		{
			{ name = module2.Home }
		},
		{
			{ name = module2.Home },
			{ name = module2.GenericWebPage, rnKey = "", detail = v9, extraProps = {} }
		}
	}
end

addMapping(game:GetFastString("PlusWebviewDeepLinkPattern"), plusWebviewHandler)

return result
