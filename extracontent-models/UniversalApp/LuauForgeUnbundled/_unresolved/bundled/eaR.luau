local module = require("@luauforge/bundled/eaS")
local module2 = require("@luauforge/bundled/eaY")

return {
	Actions = {
		SetLastSelectedHeadShape = require("@luauforge/bundled/eaX"),
		SetAvailableHeadShapes = require("@luauforge/bundled/eaW"),
		SetEquippedDynamicHeadShape = require("@luauforge/bundled/efO"),
		SetEquippedStaticFacialAnimation = require("@luauforge/bundled/efP")
	},
	Components = {
		HeadRefinementEntryButton = require("@luauforge/bundled/efQ"),
		HeadShapeList = require("@luauforge/bundled/efT"),
		HeadShapeTile = require("@luauforge/bundled/efX")
	},
	Enums = {
		HeadShapeProperties = module2,
		HeadShapePropertiesByAssetId = require("@luauforge/bundled/egb")
	},
	Reducers = { HeadRefinementReducer = module },
	Features = { HeadShapePicker = require("@luauforge/bundled/egc") },
	Thunks = {
		GetUserOwnedClassicHeads = require("@luauforge/bundled/egf"),
		SetDynamicHeadShape = require("@luauforge/bundled/egk"),
		SetStaticFacialAnimation = require("@luauforge/bundled/ego")
	},
	Utils = {
		getMappedStyleTokens = require("@luauforge/bundled/efZ"),
		getFoundationMappedStyleTokens = require("@luauforge/bundled/ega"),
		getEquippedHeadShapeName = require("@luauforge/bundled/egp"),
		getDefaultSelectedHeadShapeName = require("@luauforge/bundled/egr"),
		getShouldShowAdjustmentTooltipFromTime = require("@luauforge/bundled/egs"),
		getHeadShapeListHeight = require("@luauforge/bundled/egt")
	},
	Counters = require("@luauforge/bundled/egi")
}
