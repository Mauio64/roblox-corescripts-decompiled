return {
	DevStoreSeeAllPage = function()
		return require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Components/DevStoreSeeAllPage")
	end,
	GameItemDetailsPage = function()
		return require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Components/GameItemDetailsPage")
	end,
	SduiVirtualGameItemText = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Components/SduiVirtualGameItemText"),
	navigateToDevStoreSeeAll = function(...)
		return require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Navigation/navigateToDevStoreSeeAll")(...)
	end,
	registerExperienceStoreActions = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Actions/registerExperienceStoreActions"),
	registerExperienceStoreComponents = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/System/registerExperienceStoreComponents")
}
