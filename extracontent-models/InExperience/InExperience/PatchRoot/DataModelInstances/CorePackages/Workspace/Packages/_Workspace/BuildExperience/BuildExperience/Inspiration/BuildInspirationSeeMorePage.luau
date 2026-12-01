local parent = script:FindFirstAncestor("BuildExperience").Parent

local React = require(parent.React)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local AppComposition = require(parent.AppComposition)
local CompositionTags = AppComposition.CompositionTags
local SduiSharedUtilities = require(parent.SduiSharedUtilities)

local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local createBuildInspirationPageTimer = require(script.Parent.createBuildInspirationPageTimer)
local fetchBuildInspirationSeeMorePage = require(script.Parent.fetchBuildInspirationSeeMorePage)
local getBuildInspirationSeeMorePageKey = require(script.Parent.getBuildInspirationSeeMorePageKey)
local useBuildInspirationPageScope = require(script.Parent.useBuildInspirationPageScope)

local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint

local function BuildInspirationSeeMorePage(props)
	local sort = props.sort
	local buildInspirationSeeMorePageKey = getBuildInspirationSeeMorePageKey(sort)

	useBuildInspirationPageScope(buildInspirationSeeMorePageKey, { onOpenChat = props.onOpenChat })

	local pageTimer = React.useMemo(function()
		return createBuildInspirationPageTimer(
			buildInspirationSeeMorePageKey,
			BuildInspirationConstants.SeeMoreSurfaceLoadTimeEventName,
			"mount"
		)
	end, { buildInspirationSeeMorePageKey })

	React.useEffect(function()
		fetchBuildInspirationSeeMorePage(sort, pageTimer)
	end, { sort, pageTimer })

	local refresh = React.useCallback(function()
		local buildInspirationPageTimer = createBuildInspirationPageTimer(
			buildInspirationSeeMorePageKey,
			BuildInspirationConstants.SeeMoreSurfaceLoadTimeEventName,
			"refresh"
		)

		return fetchBuildInspirationSeeMorePage(sort, buildInspirationPageTimer, true):finally(buildInspirationPageTimer.logRefreshComplete)
	end, { buildInspirationSeeMorePageKey, sort })

	return React.createElement(SduiPageEntryPoint, {
		appPage = AppPage.Build,
		routeName = BuildInspirationConstants.SeeMoreScreen,
		configKey = buildInspirationSeeMorePageKey,
		pageTimer = pageTimer,
		refresh = refresh,
		includeNavigationHeaderBar = true,
		onCloseActivated = props.onClose,
		layoutTag = CompositionTags.Layout.Detail,
		contentTag = CompositionTags.ContentRegion.Body,
		scrollPerformanceIntervalName = BuildInspirationConstants.SeeMoreScrollPerformanceIntervalName
	})
end

return React.memo(BuildInspirationSeeMorePage)
