local module = require("@luauforge/deferred/hET")

local module2 = require("@luauforge/deferred/hEU")
local logger = module2.Logger.new(nil, "SocialTab")

local LocalizationService = game:GetService("LocalizationService")

local getFFlagHideConnectPageWebViewItemsForVR = require("@luauforge/deferred/hEV").GetFFlagHideConnectPageWebViewItemsForVR

local module3 = require("@luauforge/deferred/hEW")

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

local getFFlagSocialTabReplaceRefreshConversations = require("@luauforge/deferred/hEV").getFFlagSocialTabReplaceRefreshConversations

local config2 = module.RoduxNetworking.config({
	keyPath = "SocialTab.NetworkStatus",
	networkImpl = config
})

local validatePropsWithForwardRef = require("@luauforge/deferred/hEX").validatePropsWithForwardRef

local roduxPresence = module.RoduxPresence

local module4 = require("@luauforge/deferred/hEY")
local roduxGames = module.RoduxGames
local roduxUsers = module.RoduxUsers
local networkingGames = module.NetworkingGames

local v6 = {
	LocalizationService = LocalizationService,
	Promise = require("@luauforge/deferred/hEZ"),
	llama = module.llama,
	FitFrame = require("@luauforge/deferred/hFa"),
	Otter = require("@luauforge/deferred/hFb"),
	Roact = require("@luauforge/deferred/hFc"),
	React = require("@luauforge/deferred/hFd"),
	Rodux = require("@luauforge/deferred/hFe"),
	Cryo = require("@luauforge/deferred/hFf"),
	RetrievalStatus = require("@luauforge/deferred/hFg").Enum.RetrievalStatus,
	RoactNavigation = require("@luauforge/deferred/hFh"),
	RoactAppExperiment = require("@luauforge/deferred/hFi"),
	RoactRodux = require("@luauforge/deferred/hFj"),
	ExternalEventConnection = require("@luauforge/deferred/hEX").ExternalEventConnection,
	Logger = logger,
	t = require("@luauforge/deferred/hFk"),
	Text = require("@luauforge/deferred/hFl").Text,
	UIBlox = require("@luauforge/deferred/hFm"),
	withLocalization = require("@luauforge/deferred/hFn").withLocalization,
	useDispatch = require("@luauforge/deferred/hEX").Hooks.RoactRodux.useDispatch,
	useLocalization = require("@luauforge/deferred/hFn").Hooks.useLocalization,
	useSelector = require("@luauforge/deferred/hEX").Hooks.RoactRodux.useSelector,
	memoize = require("@luauforge/deferred/hFl").memoize,
	PromiseUtilities = require("@luauforge/deferred/hFl").Utils.PromiseUtilities,
	enumerate = require("@luauforge/deferred/hFo"),
	LocalizationProvider = require("@luauforge/deferred/hFn").LocalizationProvider,
	Url = require("@luauforge/deferred/hFg").Url,
	VerifiedBadges = require("@luauforge/deferred/hFp"),
	DiscoverabilityModal = require("@luauforge/deferred/hFq"),
	ShowContactImporterParams = require("@luauforge/deferred/hFr").ShowContactImporterParams,
	SocialCommon = require("@luauforge/deferred/hFs"),
	UniversalAppPolicy = require("@luauforge/deferred/hFt").UniversalAppPolicy,
	UiModeStyleProvider = require("@luauforge/deferred/hFu").UiModeStyleProvider,
	Mock = module.Mock,
	tutils = require("@luauforge/deferred/hFv"),
	AnalyticsService = require("@luauforge/deferred/hFw").Analytics.new(game:GetService("RbxAnalyticsService")),
	NetworkingPresence = module.NetworkingPresence.config({ roduxNetworking = config2 }),
	NetworkingFriends = require("@luauforge/deferred/hFx").config({ roduxNetworking = config2 }),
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

v6.UserLib = require("@luauforge/deferred/hFy")
v6.getStandardSizeAvatarHeadShotRbxthumb = require("@luauforge/deferred/hFy").Utils.getStandardSizeAvatarHeadShotRbxthumb

v6.StreamNotifications = module3

v6.AppPage = require("@luauforge/deferred/hFz").AppPage

v6.BuilderIcons = require("@luauforge/deferred/hFA")
v6.Foundation = require("@luauforge/deferred/hFB")
return v6
