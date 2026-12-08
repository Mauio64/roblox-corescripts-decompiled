require("@luauforge/bundled/hrS")
local avatarScreen = require("@luauforge/bundled/hrJ").Enums.AvatarScreen

local fFlagAXMoveCatalogFilterToL1Navigation = require("@luauforge/bundled/hrT").FFlagAXMoveCatalogFilterToL1Navigation

local module = require("@luauforge/bundled/hrK")
local module2 = require("@luauforge/bundled/hrM")

local function useShowFilterButtonForPersonalizedRecommendations(p2, p3, p4)
	local v5 = p2 == avatarScreen.CatalogSearch
	local v6 = module2(module(p2))
	local v7 = v5 and fFlagAXMoveCatalogFilterToL1Navigation

	if v6 then
		v6 = not (p3 == nil or p3.DisableFilters ~= true) and (v7 or not p4)
	end

	return v6
end

return useShowFilterButtonForPersonalizedRecommendations
