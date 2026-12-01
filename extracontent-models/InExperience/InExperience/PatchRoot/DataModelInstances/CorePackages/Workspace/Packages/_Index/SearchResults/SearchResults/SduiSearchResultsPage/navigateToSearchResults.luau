local parent = script:FindFirstAncestor("SearchResults").Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer

local fetchSearchResultsPageIfNeeded = require(script.Parent.fetchSearchResultsPageIfNeeded)

local function navigateToSearchResults(p: string, p2: string, p3: string, callback)
	if p ~= nil and p ~= "" then
		local loadTimer = SduiLoadTimer.createLoadTimer(AppPage.SearchPage)
		loadTimer.start("navigate")
		fetchSearchResultsPageIfNeeded(p, p2, p3, loadTimer)
	end

	callback()
end

return navigateToSearchResults
