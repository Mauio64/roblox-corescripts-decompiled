local module = require("@luauforge/bundled/eaQ")
require("@luauforge/bundled/egQ")
require("@luauforge/bundled/eaM")

local headShapeProperties = module.Enums.HeadShapeProperties

local module2 = require("@luauforge/bundled/hbX")

local function selectLastTryOnClassicHeadShapeAssetId(p2)
	local v5 = module2(p2)
	return v5 and headShapeProperties[v5] and headShapeProperties[v5].assetId
end

return selectLastTryOnClassicHeadShapeAssetId
