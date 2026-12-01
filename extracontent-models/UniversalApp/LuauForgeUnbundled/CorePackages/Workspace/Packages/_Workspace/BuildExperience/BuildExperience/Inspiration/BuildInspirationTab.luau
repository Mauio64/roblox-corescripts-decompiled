local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/RobloxAppEnums").AppPage
local compositionTags = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/AppComposition").CompositionTags
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiSharedUtilities")

local BuildNavigationParams = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/BuildNavigationParams")
local BuildInspirationConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationConstants")
local fetchBuildInspirationPage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/fetchBuildInspirationPage")
local createBuildInspirationPageTimer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/createBuildInspirationPageTimer")
local useBuildInspirationPageScope = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/useBuildInspirationPageScope")

local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local useTokens = Foundation.Hooks.useTokens

local function BuildInspirationTab(props)
	local configKey = BuildInspirationConstants.ConfigKey
	local v5 = useTokens()
	local state, setState = React.useState(props.isActive)

	useBuildInspirationPageScope(configKey, {
		onOpenChat = props.onOpenChat,
		onOpenSeeMore = props.onOpenSeeMore
	})

	React.useEffect(function()
		if props.isActive and not state then
			setState(true)
		end
	end, { props.isActive, state })

	local v6 = React.useMemo(function()
		if state then
			return createBuildInspirationPageTimer(configKey, BuildInspirationConstants.SurfaceLoadTimeEventName, "mount")
		end

		return nil
	end, { configKey, state })

	React.useEffect(function()
		if v6 then
			fetchBuildInspirationPage(v6)
		end
	end, { v6 })

	local v7 = React.useCallback(function()
		local v8 = createBuildInspirationPageTimer(configKey, BuildInspirationConstants.SurfaceLoadTimeEventName, "refresh")
		return fetchBuildInspirationPage(v8, true):finally(v8.logRefreshComplete)
	end, { configKey })

	if v6 == nil then
		return nil
	end

	return React.createElement(sduiPageEntryPoint, {
		appPage = appPage.Build,
		routeName = BuildNavigationParams.BUILD_HOME_SCREEN,
		configKey = configKey,
		pageTimer = v6,
		refresh = v7,
		includeNavigationHeaderBar = false,
		feedTopMargin = v5.Gap.XLarge,
		layoutTag = compositionTags.Layout.Detail,
		contentTag = compositionTags.ContentRegion.Body,
		scrollPerformanceIntervalName = BuildInspirationConstants.ScrollPerformanceIntervalName
	})
end

return React.memo(BuildInspirationTab)
