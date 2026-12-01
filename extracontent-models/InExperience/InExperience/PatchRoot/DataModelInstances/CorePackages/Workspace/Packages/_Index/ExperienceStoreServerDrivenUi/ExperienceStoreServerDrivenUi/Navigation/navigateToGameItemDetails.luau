local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local fetchGameItemDetailsPageIfNeeded = require(ExperienceStoreServerDrivenUi.Api.fetchGameItemDetailsPageIfNeeded)

local function navigateToGameItemDetails(p, data)
	local loadTimer = SduiLoadTimer.createLoadTimer(AppPage.GameItemDetails)
	loadTimer.start("navigate")

	fetchGameItemDetailsPageIfNeeded(data, loadTimer, true)

	p.push(AppPage.GameItemDetails, {
		itemType = data.itemType,
		itemId = data.itemId,
		universeId = data.universeId,
		pageTimer = loadTimer
	})
end

return navigateToGameItemDetails
