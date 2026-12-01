local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/RobloxAppEnums").AppPage
local sduiLoadTimer = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiSharedUtilities").SduiLoadTimer
require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/GameItemType")
local fetchGameItemDetailsPageIfNeeded = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Api/fetchGameItemDetailsPageIfNeeded")

local function navigateToGameItemDetails(p2, data)
	local loadTimer = sduiLoadTimer.createLoadTimer(appPage.GameItemDetails)
	loadTimer.start("navigate")

	fetchGameItemDetailsPageIfNeeded(data, loadTimer, true)

	p2.push(appPage.GameItemDetails, {
		itemType = data.itemType,
		itemId = data.itemId,
		universeId = data.universeId,
		pageTimer = loadTimer
	})
end

return navigateToGameItemDetails
