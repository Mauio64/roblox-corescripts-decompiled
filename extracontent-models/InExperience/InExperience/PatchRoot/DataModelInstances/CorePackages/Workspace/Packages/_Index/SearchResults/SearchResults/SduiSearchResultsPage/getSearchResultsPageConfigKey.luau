local parent = script:FindFirstAncestor("SearchResults").Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage

local function getSearchResultsPageConfigKey(p: string)
	return AppPage.SearchPage .. "-" .. p
end

return getSearchResultsPageConfigKey
