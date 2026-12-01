local module = require("@luauforge/bundled/eag")
local module2 = require("@luauforge/bundled/eai")
local module3 = require("@luauforge/bundled/eak")
local module4 = require("@luauforge/bundled/edb")
local module5 = require("@luauforge/bundled/edc")
local module6 = require("@luauforge/bundled/edf")
local module7 = require("@luauforge/bundled/edo")
local module8 = require("@luauforge/bundled/edq")
local module9 = require("@luauforge/bundled/edr")
local module10 = require("@luauforge/bundled/edv")
local module11 = require("@luauforge/bundled/edx")
local module12 = require("@luauforge/bundled/edR")
local module13 = require("@luauforge/bundled/edT")
local module14 = require("@luauforge/bundled/edV")
local module15 = require("@luauforge/bundled/eeb")

local fFlagAXUseSignalsForAvatarsTabSearchInfo = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXUseSignalsForAvatarsTabSearchInfo

return function(options, p2)
	local v5 = options or {}
	local v6 = {
		AssetFavorites = module2(v5.AssetFavorites, p2),
		BundleFavorites = module(v5.BundleFavorites, p2),
		Categories = module3(v5.Categories, p2),
		SearchCategories = module4(v5.SearchCategories, p2),
		Topics = module7(v5.Topics, p2),
		TopicsFetchTimes = module8(v5.TopicsFetchTimes, p2),
		MarketplaceFee = module5(v5.MarketplaceFee, p2),
		Sell = module6(v5.Sell, p2),
		ResellerCursor = module10(v5.ResellerCursor, p2),
		UserAssets = module9(v5.UserAssets, p2),
		SortAndFilters = module11(v5.SortAndFilters, p2),
		SponsoredItems = module12(v5.SponsoredItems, p2),
		Metadata = module13(v5.Metadata, p2),
		ResultsList = module14(v5.ResultsList, p2),
		AvatarsTabSearchInfo = 0
	}

	local v7 = if not fFlagAXUseSignalsForAvatarsTabSearchInfo then module15(v5.AvatarsTabSearchInfo, p2) else nil
	v6.AvatarsTabSearchInfo = v7
	return v6
end
