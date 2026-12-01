local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/RobloxAppEnums").AppPage
local compositionTags = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/AppComposition").CompositionTags
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiSharedUtilities")

local BuildInspirationConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationConstants")
local createBuildInspirationPageTimer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/createBuildInspirationPageTimer")
local fetchBuildInspirationSeeMorePage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/fetchBuildInspirationSeeMorePage")
local getBuildInspirationSeeMorePageKey = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/getBuildInspirationSeeMorePageKey")
local useBuildInspirationPageScope = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/useBuildInspirationPageScope")

local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint

local function BuildInspirationSeeMorePage(props)
	local sort = props.sort
	local v5 = getBuildInspirationSeeMorePageKey(sort)

	useBuildInspirationPageScope(v5, { onOpenChat = props.onOpenChat })

	local v6 = React.useMemo(function()
		return createBuildInspirationPageTimer(v5, BuildInspirationConstants.SeeMoreSurfaceLoadTimeEventName, "mount")
	end, { v5 })

	React.useEffect(function()
		fetchBuildInspirationSeeMorePage(sort, v6)
	end, { sort, v6 })

	local v7 = React.useCallback(function()
		local v8 = createBuildInspirationPageTimer(v5, BuildInspirationConstants.SeeMoreSurfaceLoadTimeEventName, "refresh")

		return fetchBuildInspirationSeeMorePage(sort, v8, true):finally(v8.logRefreshComplete)
	end, { v5, sort })

	return React.createElement(sduiPageEntryPoint, {
		appPage = appPage.Build,
		routeName = BuildInspirationConstants.SeeMoreScreen,
		configKey = v5,
		pageTimer = v6,
		refresh = v7,
		includeNavigationHeaderBar = true,
		onCloseActivated = props.onClose,
		layoutTag = compositionTags.Layout.Detail,
		contentTag = compositionTags.ContentRegion.Body,
		scrollPerformanceIntervalName = BuildInspirationConstants.SeeMoreScrollPerformanceIntervalName
	})
end

return React.memo(BuildInspirationSeeMorePage)
