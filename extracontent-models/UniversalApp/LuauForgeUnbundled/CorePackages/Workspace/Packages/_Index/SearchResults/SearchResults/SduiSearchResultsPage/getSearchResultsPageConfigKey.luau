local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/RobloxAppEnums").AppPage

local function getSearchResultsPageConfigKey(p2)
	return appPage.SearchPage .. "-" .. p2
end

return getSearchResultsPageConfigKey
