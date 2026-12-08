local fFlagAXBackgroundGenerationCreateTileTooltip = require("@luauforge/bundled/huJ").FFlagAXBackgroundGenerationCreateTileTooltip

local module = require("@luauforge/bundled/huK")

local v5 = if fFlagAXBackgroundGenerationCreateTileTooltip then require("@luauforge/bundled/huN") else nil

local module2 = require("@luauforge/bundled/huR")
local module3 = require("@luauforge/bundled/hvi")
local module4 = require("@luauforge/bundled/hvx")
local module5 = require("@luauforge/bundled/hvz")
local module6 = require("@luauforge/bundled/hvA")
local module7 = require("@luauforge/bundled/hvB")
local module8 = require("@luauforge/bundled/hvM")
local module9 = require("@luauforge/bundled/hvN")
local module10 = require("@luauforge/bundled/hvO")
local module11 = require("@luauforge/bundled/hvu")
local module12 = require("@luauforge/bundled/hvw")
local module13 = require("@luauforge/bundled/hvP")
local module14 = require("@luauforge/bundled/hvQ")
local module15 = require("@luauforge/bundled/hva")
local module16 = require("@luauforge/bundled/hvR")
local module17 = require("@luauforge/bundled/hvS")

return {
	PlusCreateTile = module,
	PlusCreateTileContainer = v5,
	BackgroundGenerationPage = module2,
	useBackgroundGenerationController = module3,
	BackgroundsPlusSubscribeBanner = module4,
	BackgroundsPlusSectionHeader = module5,
	BackgroundsPlusSubscribeLink = module6,
	BackgroundsPlusLocalizationKeys = require("@luauforge/bundled/hwa"),
	BackgroundsPlusAnalytics = require("@luauforge/bundled/hvF"),
	BackgroundGenerationAnalytics = require("@luauforge/bundled/hwb"),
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
