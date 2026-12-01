local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/RobloxAppEnums").AppPage
local sduiLoadTimer = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiSharedUtilities").SduiLoadTimer

local fetchSearchResultsPageIfNeeded = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/fetchSearchResultsPageIfNeeded")

local function navigateToSearchResults(p2, p3, p4, callback)
	if p2 ~= nil and p2 ~= "" then
		local loadTimer = sduiLoadTimer.createLoadTimer(appPage.SearchPage)
		loadTimer.start("navigate")
		fetchSearchResultsPageIfNeeded(p2, p3, p4, loadTimer)
	end

	callback()
end

return navigateToSearchResults
