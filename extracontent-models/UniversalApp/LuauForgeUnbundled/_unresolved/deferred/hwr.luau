local module = require("@luauforge/deferred/hws")

local module2 = require("@luauforge/deferred/hwt")
local logger = module2.Logger.new(nil, "SocialTab")

local LocalizationService = game:GetService("LocalizationService")

local getFFlagHideConnectPageWebViewItemsForVR = require("@luauforge/deferred/hwu").GetFFlagHideConnectPageWebViewItemsForVR

local module3 = require("@luauforge/deferred/hwv")

local defineFastInt = game:DefineFastInt("SocialTabHttpRetryCount", 3)

local httpRequest = module.httpRequest
local v5 = logger:new("SocialTab Networking")
local config = httpRequest.config({
	requestFunction = function(p2, p3, p4)
		v5:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p3, p2))
		return httpRequest.requestFunctions.HttpRbxApi(p2, p3, p4)
	end,
	postRequestFunction = function(p2, p3)
		v5:debug(
			"Returned: {}",
			string.format(
				"[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]",
				p3.requestMethod,
				p3.url,
				p2.StatusCode,
				p2.Body
			)
		)
	end,
	maxRetryCount = defineFastInt
})

local getFFlagSocialTabReplaceRefreshConversations = require("@luauforge/deferred/hwu").getFFlagSocialTabReplaceRefreshConversations

local config2 = module.RoduxNetworking.config({
	keyPath = "SocialTab.NetworkStatus",
	networkImpl = config
})

local validatePropsWithForwardRef = require("@luauforge/deferred/hww").validatePropsWithForwardRef

local roduxPresence = module.RoduxPresence

local module4 = require("@luauforge/deferred/hwx")
local roduxGames = module.RoduxGames
local roduxUsers = module.RoduxUsers
local networkingGames = module.NetworkingGames

local v6 = {
	LocalizationService = LocalizationService,
	Promise = require("@luauforge/deferred/hwy"),
	llama = module.llama,
	FitFrame = require("@luauforge/deferred/hwz"),
	Otter = require("@luauforge/deferred/hwA"),
	Roact = require("@luauforge/deferred/hwB"),
	React = require("@luauforge/deferred/hwC"),
	Rodux = require("@luauforge/deferred/hwD"),
	Cryo = require("@luauforge/deferred/hwE"),
	RetrievalStatus = require("@luauforge/deferred/hwF").Enum.RetrievalStatus,
	RoactNavigation = require("@luauforge/deferred/hwG"),
	RoactAppExperiment = require("@luauforge/deferred/hwH"),
	RoactRodux = require("@luauforge/deferred/hwI"),
	ExternalEventConnection = require("@luauforge/deferred/hww").ExternalEventConnection,
	Logger = logger,
	t = require("@luauforge/deferred/hwJ"),
	Text = require("@luauforge/deferred/hwK").Text,
	UIBlox = require("@luauforge/deferred/hwL"),
	withLocalization = require("@luauforge/deferred/hwM").withLocalization,
	useDispatch = require("@luauforge/deferred/hww").Hooks.RoactRodux.useDispatch,
	useLocalization = require("@luauforge/deferred/hwM").Hooks.useLocalization,
	useSelector = require("@luauforge/deferred/hww").Hooks.RoactRodux.useSelector,
	memoize = require("@luauforge/deferred/hwK").memoize,
	PromiseUtilities = require("@luauforge/deferred/hwK").Utils.PromiseUtilities,
	enumerate = require("@luauforge/deferred/hwN"),
	LocalizationProvider = require("@luauforge/deferred/hwM").LocalizationProvider,
	Url = require("@luauforge/deferred/hwF").Url,
	VerifiedBadges = require("@luauforge/deferred/hwO"),
	DiscoverabilityModal = require("@luauforge/deferred/hwP"),
	ShowContactImporterParams = require("@luauforge/deferred/hwQ").ShowContactImporterParams,
	SocialCommon = require("@luauforge/deferred/hwR"),
	UniversalAppPolicy = require("@luauforge/deferred/hwS").UniversalAppPolicy,
	UiModeStyleProvider = require("@luauforge/deferred/hwT").UiModeStyleProvider,
	Mock = module.Mock,
	tutils = require("@luauforge/deferred/hwU"),
	AnalyticsService = require("@luauforge/deferred/hwV").Analytics.new(game:GetService("RbxAnalyticsService")),
	NetworkingPresence = module.NetworkingPresence.config({ roduxNetworking = config2 }),
	NetworkingFriends = require("@luauforge/deferred/hwW").config({ roduxNetworking = config2 }),
	NetworkingUsers = module.NetworkingUsers.config({ roduxNetworking = config2 }),
	NetworkingGames = networkingGames.config({ roduxNetworking = config2 }) or nil,
	Players = game:GetService("Players"),
	RoduxNetworking = config2,
	RoduxUsers = roduxUsers.config({ keyPath = "SocialTab.Users" }),
	RoduxFriends = module4.config({ keyPath = "SocialTab.Friends" }),
	RoduxPresence = roduxPresence.config({ keyPath = "SocialTab.Presence" }),
	RoduxGames = roduxGames.config({ keyPath = "SocialTab.Games" })
}

local v7 = if getFFlagSocialTabReplaceRefreshConversations() then module.NetworkingChat.config({
	roduxNetworking = config2
}) or nil else nil
v6.NetworkingChat = v7

v6.CollisionMatchers = module.CollisionMatchers
v6.Lumberyak = module2
v6.RunService = game:GetService("RunService")

v6.validatePropsWithForwardRef = validatePropsWithForwardRef

v6.SocialLibraries = module.SocialLibraries.config({})
v6.GetFFlagHideConnectPageWebViewItemsForVR = getFFlagHideConnectPageWebViewItemsForVR

v6.UserLib = require("@luauforge/deferred/hwX")
v6.getStandardSizeAvatarHeadShotRbxthumb = require("@luauforge/deferred/hwX").Utils.getStandardSizeAvatarHeadShotRbxthumb

v6.StreamNotifications = module3

v6.AppPage = require("@luauforge/deferred/hwY").AppPage

v6.BuilderIcons = require("@luauforge/deferred/hwZ")
v6.Foundation = require("@luauforge/deferred/hxa")
return v6
