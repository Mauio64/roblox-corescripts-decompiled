local CorePackages = game:GetService("CorePackages")
local module = require("@luauforge/bundled/ciY")
local Rodux = require(CorePackages.Packages.Rodux)

local module2 = require("@luauforge/bundled/cpF")
local module3 = require("@luauforge/bundled/cpU")
local module4 = require("@luauforge/bundled/cpW")
local module5 = require("@luauforge/bundled/cyt")
local module6 = require("@luauforge/bundled/cEE")
local module7 = require("@luauforge/bundled/cEG")
local module8 = require("@luauforge/bundled/cFC")
local module9 = require("@luauforge/bundled/cIi")
local module10 = require("@luauforge/bundled/cIj")
local module11 = require("@luauforge/bundled/cIk")
local module12 = require("@luauforge/bundled/cIl")
local squadLocation = require("@luauforge/bundled/cIu").SquadLocation
local module13 = require("@luauforge/bundled/cIv")
local gamesProductInfoReducer = require("@luauforge/bundled/cIx").GamesProductInfoReducer
local launchContext = require("@luauforge/bundled/cIy").Reducers.LaunchContext
local AuthCommon = require("@game/CorePackages/Workspace/Packages/AuthCommon")
local module15 = require("@luauforge/bundled/cIA")
local omniFeedTypes = module15.OmniFeedTypes
local module16 = require("@luauforge/bundled/cIB")
local module17 = require("@luauforge/bundled/cKY")
local module18 = require("@luauforge/bundled/cLL")
local module19 = require("@luauforge/bundled/cMx")
local module20 = require("@luauforge/bundled/dDe")
local modules = require("@luauforge/bundled/dDf").Modules
local getFFlagEnableHomePageUpsellCard = modules.LuaApp.Flags.GetFFlagEnableHomePageUpsellCard
local module21 = require("@luauforge/bundled/dJl")

local getFFlagIsSquadEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagIsSquadEnabled
local module22 = require("@luauforge/bundled/dJm")
local fFlagUseSignalsForSearchBar = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForSearchBar

local fFlagUseSignalsForAccountSecurityPrompt = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForAccountSecurityPrompt

local fFlagUseSignalsForGlobalContextMenuInset = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForGlobalContextMenuInset
local fFlagUseSignalsForCountryCode = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForCountryCode
local fFlagUseSignalsForSiteMessage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForSiteMessage

local fFlagUseSignalsForScreenGuiBlur = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForScreenGuiBlur

local fFlagUseSignalsForIsLocalUserUnder13 = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForIsLocalUserUnder13
local fFlagUseSignalsForPlatform = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForPlatform
local fFlagUseSignalsForStartup = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForStartup

local fFlagUseSignalsForAppTopBanner = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForAppTopBanner

local fFlagRemoveUnusedConnectionStateRoduxSlice = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagRemoveUnusedConnectionStateRoduxSlice

local fFlagRemoveUnusedFriendCountRoduxSlice = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagRemoveUnusedFriendCountRoduxSlice

local fFlagRemoveUnusedSignUpInfoRoduxSlice = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagRemoveUnusedSignUpInfoRoduxSlice

local fFlagRemoveUnusedUsersAsyncRoduxSlice = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagRemoveUnusedUsersAsyncRoduxSlice
local getFFlagLuaAppEnableTopBanner = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagLuaAppEnableTopBanner

local fFlagEnableUserAccessServiceIntegration = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableUserAccessServiceIntegration
local module23 = require("@luauforge/bundled/dJn")

local fFlagEnableSocialProofUserList = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSocialProofUserList

local fFlagEnablePlayWithRewardComponent = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnablePlayWithRewardComponent
local fFlagEnableUserListModule = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableUserListModule
local fFlagEnableSocialTabsPage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSocialTabsPage
local fFlagUseSignalsRoduxStore = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsRoduxStore

local fFlagUseSignalsForCountryCodeList = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForCountryCodeList

local fFlagUseSignalsForIsLocalUserSoothsayer = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForIsLocalUserSoothsayer
local fFlagUseSignalsForModeration = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForModeration
local fFlagUseSignalsForUserAccess = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForUserAccess

local fFlagUseSignalsForGameInvitesStatus = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForGameInvitesStatus

local fFlagUseSignalsForRobuxVirtualItem = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForRobuxVirtualItem
local combineReducers

if fFlagUseSignalsRoduxStore then
	combineReducers = require("@luauforge/bundled/dJo").combineReducers
else
	combineReducers = Rodux.combineReducers
end

local function globalActionReducer(data, p2)
	return p2.type == module3.name and {
		ScreenSize = data.ScreenSize,
		DeviceOrientation = data.DeviceOrientation,
		FormFactor = data.FormFactor,
		GlobalGuiInset = data.GlobalGuiInset,
		TopBar = data.TopBar,
		AuthenticationStatus = data.AuthenticationStatus
	} or data
end

local v5 = {}
v5.DeviceOrientation = require("@luauforge/bundled/dJv")
v5.TopBar = require("@luauforge/bundled/dJC")
local v6 = if not fFlagUseSignalsForSiteMessage then require("@luauforge/bundled/dJN") else nil
v5.SiteMessage = v6
v5.TabBarVisible = require("@luauforge/bundled/dJU").Reducers.TabBarVisible
v5.GamepadBottomBar = require("@luauforge/bundled/dJV")
v5.FetchingStatus = require("@game/CoreGui/RobloxGui/Modules/Feedback/Reducers")
v5.LaunchContext = launchContext

local v7 = if not (fFlagUseSignalsForAppTopBanner or not getFFlagLuaAppEnableTopBanner()) then require("@luauforge/bundled/dKa").Reducers.AppTopBannerReducer else nil
v5.AppTopBanner = v7

v5.Users = require("@luauforge/bundled/dKz")
local v8 = if not fFlagRemoveUnusedUsersAsyncRoduxSlice then require("@luauforge/bundled/dKA") else nil
v5.UsersAsync = v8
v5.LocalUserId = require("@luauforge/bundled/cpV").Reducers.LocalUserIdReducer
v5.InGameUsersByGame = require("@luauforge/bundled/dKE")

local v9 = if not fFlagUseSignalsForIsLocalUserSoothsayer then require("@luauforge/bundled/dKG") else nil
v5.IsLocalUserSoothsayer = v9

local v10 = if not fFlagRemoveUnusedSignUpInfoRoduxSlice then require("@luauforge/bundled/dKI") else nil
v5.SignUpInfo = v10

local v11 = if not fFlagUseSignalsForCountryCodeList then AuthCommon.Reducers.CountryCodeList else nil
v5.CountryCodeList = v11

local v12 = if not fFlagUseSignalsForCountryCode then require("@luauforge/bundled/dKW").CountryCodeReducer else nil
v5.CountryCode = v12

v5.GameSortGroups = modules.LuaApp.Reducers.Games.GameSortGroups
v5.GameDetails = require("@luauforge/bundled/dLf").GameDetails.GameDetailReducer
v5.GameDetailsV2 = require("@luauforge/bundled/dLf").GameDetails.GameDetailsV2Reducer
v5.GameDetailErrors = require("@luauforge/bundled/dLf").GameDetails.GameDetailErrorReducer
v5.GameSocialLinks = require("@luauforge/bundled/dLg")
v5.GameFollowings = require("@luauforge/bundled/dLi")
v5.ExperienceNotificationsEnabled = require("@luauforge/bundled/dLl")
v5.GamePasses = require("@luauforge/bundled/dLo")
v5.PassesThumbnails = require("@luauforge/bundled/dLq")
v5.GameSubscriptionProducts = require("@luauforge/bundled/dLs")
v5.SubscriptionProductsThumbnails = require("@luauforge/bundled/dLu")
v5.SubscriptionStatuses = require("@luauforge/bundled/dLw")
v5.GameDeveloperProducts = require("@luauforge/bundled/dLz")
v5.DeveloperProductsThumbnails = require("@luauforge/bundled/dLB")
v5.DeveloperProductStatuses = require("@luauforge/bundled/dLD")
v5.GameBadges = require("@luauforge/bundled/dLF")
v5.ShowAgeVerificationOverlay = require("@luauforge/bundled/dLH").AgeVerificationOverlay.ShowAgeVerificationOverlay
v5.VoiceChatOptInStatus = require("@luauforge/bundled/dLH").OptInStatus.VoiceChatOptInStatus
v5.UserRobux = require("@luauforge/bundled/dLI")
v5.GameCoPlay = require("@luauforge/bundled/dLK")
v5.GameVotes = require("@luauforge/bundled/dLL").GameVotes.GameVotes
v5.UserGameVotes = require("@luauforge/bundled/dLL").UserGameVotes.UserGameVotes
local v13 = if module21() then require("@luauforge/bundled/dLM").Reducers.LocalUserGameVoteCounter else nil
v5.LocalUserGameVoteCounter = v13

v5.GameFavorites = require("@luauforge/bundled/dMv")
v5.GamePrivateServersEnabled = require("@luauforge/bundled/dMx")
v5[gamesProductInfoReducer.key] = gamesProductInfoReducer.reducer
v5.OmniRecommendationsRefreshTime = modules.LuaApp.Reducers.Games.OmniRecommendationsRefreshTime
v5.RecommendedGameEntries = require("@luauforge/bundled/dMz")
v5.GameMedia = modules.LuaApp.Reducers.Games.GameMedia
v5.GameDetailsPeekView = require("@luauforge/bundled/dMB")
local v14 = if not fFlagUseSignalsForSearchBar then require("@luauforge/bundled/dMF") else nil
v5.SearchBar = v14
v5.OmniRecommendations = modules.LuaApp.Reducers.Games.OmniRecommendations
v5.Personalization = require("@luauforge/bundled/dMH")
v5.AgeRecommendations = require("@luauforge/bundled/dLf").AgeRecommendations.AgeRecommendationsReducer
v5.AgeRecommendationHeaders = require("@luauforge/bundled/dLf").AgeRecommendations.AgeRecommendationHeaders
v5.AssetTextFilterSettings = require("@luauforge/bundled/dOb")
v5.CommunityLinks = require("@luauforge/bundled/dOd").installReducer()

v5.CatalogAssets = require("@luauforge/bundled/dOR")
v5.CatalogBundles = require("@luauforge/bundled/dOS")

v5.PlayabilityStatus = require("@luauforge/bundled/dOT").PlayabilityStatus.PlayabilityStatusReducer
v5.UniversePlaceInfos = require("@luauforge/bundled/dOU").Reducers.UniversePlaceInfos
v5.AutocompleteSuggestions = require("@luauforge/bundled/dOV")
v5.UsersSearchResults = require("@luauforge/bundled/dOZ")

v5.CurrentToastMessages = require("@luauforge/bundled/dPd")
v5.CentralOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/CentralOverlay").Reducers.CentralOverlayReducer

v5.RequestsStatus = modules.LuaApp.Reducers.RequestsStatus

v5.Navigation = require("@luauforge/bundled/dPi")

v5.Search = require("@luauforge/bundled/inZ")
v5.SearchesParameters = require("@luauforge/bundled/iod")
v5.SearchTimes = require("@luauforge/bundled/ioe")
v5.SearchesTypes = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/reducer/invites")

local v15 = if not fFlagRemoveUnusedFriendCountRoduxSlice then require("@luauforge/bundled/iog").Reducers.FriendCount else nil
v5.FriendCount = v15

v5.FriendPresenceCounts = require("@luauforge/bundled/iog").Reducers.FriendPresenceCounts

local v16 = if not fFlagRemoveUnusedConnectionStateRoduxSlice then require("@luauforge/bundled/ioh") else nil
v5.ConnectionState = v16

v5.HomePageUpsellCardVariation = getFFlagEnableHomePageUpsellCard()
	and modules.LuaApp.Reducers.HomePageUpsellCardVariation
	or nil

local v17 = if not fFlagUseSignalsForGameInvitesStatus then require("@luauforge/bundled/ioj").GameInvitesStatusReducer else nil
v5.GameInvitesStatus = v17

v5.GlobalGuiInset = require("@game/CorePackages/Packages/_Index/UIBlox/UIBlox/Core/Layout/LayerCollector/LayerCollectorContext")

local v18 = if not fFlagUseSignalsForGlobalContextMenuInset then require("@luauforge/bundled/iom") else nil
v5.GlobalContextMenuInset = v18

v5.ScreenSize = require("@luauforge/bundled/ioo")
v5.FormFactor = require("@luauforge/bundled/dQF").FormFactorReducer
local v19 = if not fFlagUseSignalsForScreenGuiBlur then require("@luauforge/bundled/ioq") else nil
v5.ScreenGuiBlur = v19
local v20 = if not fFlagUseSignalsForPlatform then require("@luauforge/bundled/ios") else nil
v5.Platform = v20

v5.ChatAppReducer = module()
v5.AvatarExperience = require("@luauforge/bundled/eaO")
v5.Luobu = require("@luauforge/bundled/iou")

local v21 = if not fFlagUseSignalsForStartup then require("@luauforge/bundled/ioD") else nil
v5.Startup = v21
v5.NotificationBadgeCounts = require("@luauforge/bundled/ioF")

v5.DevSubs = require("@luauforge/bundled/ioH")

v5.IAPProducts = require("@luauforge/bundled/ioJ")
v5.NativePurchase = require("@luauforge/bundled/ioK")
local v22 = if module22() then require("@luauforge/bundled/ioL") else nil
v5.NativeRobuxProducts = v22

v5.AuthenticationStatus = require("@luauforge/bundled/gvy").Reducers.AuthenticationStatusReducer

local v23 = if not fFlagUseSignalsForIsLocalUserUnder13 then require("@luauforge/bundled/cpV").Reducers.IsLocalUserUnder13Reducer else nil
v5.IsLocalUserUnder13 = v23

v5.SocialTab = require("@luauforge/bundled/iak").installReducer()
v5.FriendsLanding = require("@luauforge/bundled/ioM")()
v5.AddFriends = require("@luauforge/bundled/ioR").installReducer()
v5.ProfilePlatform = require("@luauforge/bundled/ioS")()
v5[module9.RoduxKey] = module9.installReducer()
local v24 = if fFlagEnableSocialProofUserList then module18.installReducer() else nil
v5.SocialProof = v24
local roduxKey = module19.RoduxKey
local v25 = if fFlagEnableSocialTabsPage then module19.installReducer() else nil
v5[roduxKey] = v25
local v26 = if fFlagEnableUserListModule then module20.installReducer() else nil
v5.UserList = v26
v5.ProfileShareLinks = module10.Rodux.installReducer()
v5[module5.RoduxKey] = module5.installReducer()
v5.InviteLinkExpiredModal = require("@luauforge/bundled/gWB").installReducer()

local v27 = if not fFlagUseSignalsForModeration then require("@luauforge/bundled/ioT") else nil
v5.Moderation = v27

local v28 = if not fFlagUseSignalsForAccountSecurityPrompt then require("@luauforge/bundled/ioU") else nil
v5.AccountSecurityPrompt = v28

v5.FriendsCarousel = require("@luauforge/bundled/ioW").installReducer()
v5.VerifiedBadges = require("@game/CorePackages/Workspace/Packages/_Workspace/ItemDetails/VerifiedBadges").installReducer()
v5.VirtualEvents = require("@luauforge/bundled/ioY").installReducer()
v5[module2.RoduxKey] = module2.installReducer()
v5[module4.RoduxKey] = module4.installReducer({
	contentType = module15.OmniRecommendationsContentType.RecommendedFriend,
	treatmentType = omniFeedTypes.FriendRecommendationCarousel
})

v5[module6.RoduxKey] = module6.installReducer()
v5[module7.RoduxKey] = module7.installReducer()
v5[module8.RoduxKey] = module8.installReducer()
v5[module13.RODUX_KEY] = require("@luauforge/bundled/ioZ")()
local RODUX_KEY = module11.RODUX_KEY
local v29 = if getFFlagIsSquadEnabled() then module12(squadLocation.InApp) else nil
v5[RODUX_KEY] = v29

v5.CrossPlaySettings = require("@luauforge/bundled/imL").Reducers.CrossPlaySettings
v5.PlayerContextualMenu = require("@luauforge/bundled/eAA").installReducer()
v5[module16.RoduxKey] = module16.installReducer()

local v30 = if fFlagEnableUserAccessServiceIntegration and not fFlagUseSignalsForUserAccess then require("@luauforge/bundled/ipa") else nil
v5.UserAccess = v30

local v31 = if not (fFlagUseSignalsForRobuxVirtualItem or not module23) then require("@luauforge/bundled/ipb") else nil
v5.RobuxVirtualItem = v31

v5[module17.RoduxKey] = module17.installReducer()

local v32 = if fFlagEnablePlayWithRewardComponent then require("@luauforge/bundled/gTi").PlayWithRewardState else nil
v5.PlayWithRewardState = v32

v5.TextSearchResults = require("@luauforge/bundled/ipc")
local v33 = combineReducers(v5)

return function(data, p2, p3)
	return v33(p2.type == module3.name and {
		ScreenSize = data.ScreenSize,
		DeviceOrientation = data.DeviceOrientation,
		FormFactor = data.FormFactor,
		GlobalGuiInset = data.GlobalGuiInset,
		TopBar = data.TopBar,
		AuthenticationStatus = data.AuthenticationStatus
	} or data, p2, p3)
end
