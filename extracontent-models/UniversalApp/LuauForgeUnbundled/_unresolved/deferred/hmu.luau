local fFlagAXBackgroundGenerationCreateTileTooltip = require("@luauforge/deferred/hmv").FFlagAXBackgroundGenerationCreateTileTooltip

local module = require("@luauforge/deferred/hmw")

local v5 = if fFlagAXBackgroundGenerationCreateTileTooltip then require("@luauforge/deferred/hmz") else nil

local module2 = require("@luauforge/deferred/hmD")
local module3 = require("@luauforge/deferred/hmU")
local module4 = require("@luauforge/deferred/hnj")
local module5 = require("@luauforge/deferred/hnl")
local module6 = require("@luauforge/deferred/hnm")
local module7 = require("@luauforge/deferred/hnn")
local module8 = require("@luauforge/deferred/hny")
local module9 = require("@luauforge/deferred/hnz")
local module10 = require("@luauforge/deferred/hnA")
local module11 = require("@luauforge/deferred/hng")
local module12 = require("@luauforge/deferred/hni")
local module13 = require("@luauforge/deferred/hnB")
local module14 = require("@luauforge/deferred/hnC")
local module15 = require("@luauforge/deferred/hmM")
local module16 = require("@luauforge/deferred/hnD")
local module17 = require("@luauforge/deferred/hnE")

return {
	PlusCreateTile = module,
	PlusCreateTileContainer = v5,
	BackgroundGenerationPage = module2,
	useBackgroundGenerationController = module3,
	BackgroundsPlusSubscribeBanner = module4,
	BackgroundsPlusSectionHeader = module5,
	BackgroundsPlusSubscribeLink = module6,
	BackgroundsPlusLocalizationKeys = require("@luauforge/deferred/hnM"),
	BackgroundsPlusAnalytics = require("@luauforge/deferred/hnr"),
	BackgroundGenerationAnalytics = require("@luauforge/deferred/hnN"),
	SpawnEffectsPlusAnalytics = module10,
	useBackgroundsPlusAccess = module7,
	usePrefetchAiBackgroundEntitlement = module8,
	useSpawnEffectsPlusAccess = module9,
	usePollUntilTerminal = module11,
	Constants = module12,
	promptUtils = module13,
	PublishBackgroundSheet = module14,
	GenerationResultMenu = module15,
	PublishConfirmDialog = module16,
	usePublishController = module17
}
