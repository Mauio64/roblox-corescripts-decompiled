local module = require("@luauforge/bundled/ekn")
local friends = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/reducer/friends")
local module3 = require("@luauforge/bundled/ekr")
local module4 = require("@luauforge/bundled/enj")
local module5 = require("@luauforge/bundled/enk")
local module6 = require("@luauforge/bundled/enn")
local module7 = require("@luauforge/bundled/enw")
local module8 = require("@luauforge/bundled/eny")
local module9 = require("@luauforge/bundled/enz")
local module10 = require("@luauforge/bundled/enD")
local module11 = require("@luauforge/bundled/enF")
local module12 = require("@luauforge/bundled/enZ")
local gameInfo = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/reducer/gameInfo")
local module14 = require("@luauforge/bundled/eod")
local module15 = require("@luauforge/bundled/eoj")

local fFlagAXUseSignalsForAvatarsTabSearchInfo = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXUseSignalsForAvatarsTabSearchInfo

return function(options, p2)
	local v5 = options or {}
	local v6 = {
		AssetFavorites = friends(v5.AssetFavorites, p2),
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
		Metadata = gameInfo(v5.Metadata, p2),
		ResultsList = module14(v5.ResultsList, p2),
		AvatarsTabSearchInfo = 0
	}

	local v7 = if not fFlagAXUseSignalsForAvatarsTabSearchInfo then module15(v5.AvatarsTabSearchInfo, p2) else nil
	v6.AvatarsTabSearchInfo = v7
	return v6
end
