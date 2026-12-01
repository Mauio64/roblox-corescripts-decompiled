local module = require("@luauforge/bundled/dSp")
local module2 = require("@luauforge/bundled/dSv")

return {
	Actions = {
		SetLastSelectedHeadShape = require("@luauforge/bundled/dSu"),
		SetAvailableHeadShapes = require("@luauforge/bundled/dSt"),
		SetEquippedDynamicHeadShape = require("@luauforge/bundled/dVH"),
		SetEquippedStaticFacialAnimation = require("@luauforge/bundled/dVI")
	},
	Components = {
		HeadRefinementEntryButton = require("@luauforge/bundled/dVJ"),
		HeadShapeList = require("@luauforge/bundled/dVM"),
		HeadShapeTile = require("@luauforge/bundled/dVQ")
	},
	Enums = {
		HeadShapeProperties = module2,
		HeadShapePropertiesByAssetId = require("@luauforge/bundled/dVU")
	},
	Reducers = { HeadRefinementReducer = module },
	Features = { HeadShapePicker = require("@luauforge/bundled/dVV") },
	Thunks = {
		GetUserOwnedClassicHeads = require("@luauforge/bundled/dVY"),
		SetDynamicHeadShape = require("@luauforge/bundled/dWd"),
		SetStaticFacialAnimation = require("@luauforge/bundled/dWh")
	},
	Utils = {
		getMappedStyleTokens = require("@luauforge/bundled/dVS"),
		getFoundationMappedStyleTokens = require("@luauforge/bundled/dVT"),
		getEquippedHeadShapeName = require("@luauforge/bundled/dWi"),
		getDefaultSelectedHeadShapeName = require("@luauforge/bundled/dWk"),
		getShouldShowAdjustmentTooltipFromTime = require("@luauforge/bundled/dWl"),
		getHeadShapeListHeight = require("@luauforge/bundled/dWm")
	},
	Counters = require("@luauforge/bundled/dWb")
}
