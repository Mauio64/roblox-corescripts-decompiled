require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Navigation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/React")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiSharedUtilities")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Localization").Hooks.useLocalization

local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local fFlagSduiErrorPaths = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagSduiErrorPaths
local compositionTags = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/AppComposition").CompositionTags

local fFlagSplitPaneDevStoreSeeAllSupportRegion = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagSplitPaneDevStoreSeeAllSupportRegion
local paneHostContext

if fFlagSplitPaneDevStoreSeeAllSupportRegion then
	paneHostContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SplitPane").PaneHostContext
else
	paneHostContext = nil
end

local fetchDevStoreSeeAllPageIfNeeded = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Api/fetchDevStoreSeeAllPageIfNeeded")

local FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Flags/FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint")

local useAppPolicy = if FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint then require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/UniversalAppPolicy").useAppPolicy else nil

local v5 = if FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint then require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Components/PersonalizedRecommendationsHeaderMenu") else nil

local getDevStoreSeeAllPageKey = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/getDevStoreSeeAllPageKey")

local function getFromPropsOrNavigationParams(p2, p3)
	return p2[p3] or p2.navigation and p2.navigation.getParam(p3)
end

local function DevStoreSeeAllPage(props)
	local universeId = props.universeId or props.navigation and props.navigation.getParam("universeId")

	local v6 = getDevStoreSeeAllPageKey(universeId)
	local v7 = useLocalization({ pageTitle = "Feature.GameDetails.Label.Store" })
	local v8

	if FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint then
		v8 = useAppPolicy(function(p2)
			return p2.getShowInContextPersonalizedRecommendationsExperienceDetailsStore()
		end)
	else
		v8 = false
	end

	local v9

	if fFlagSplitPaneDevStoreSeeAllSupportRegion then
		v9 = React.useContext(paneHostContext)
	end

	local pageTimer = props.pageTimer or props.navigation and props.navigation.getParam("pageTimer")

	local v10 = React.useMemo(function()
		return pageTimer or sduiLoadTimer.createLoadTimer("DevStoreSeeAll")
	end, { v6, pageTimer })

	if fFlagSduiErrorPaths then
		React.useMemo(function()
			if not universeId then
				return nil
			end

			local sduiClientPageScope = getSduiClientPageScope(v6)
			sduiClientPageScope.set("devStoreSectionsFired", {})
			return sduiClientPageScope
		end, { v6, v10, universeId })
	end

	React.useEffect(function()
		if universeId then
			fetchDevStoreSeeAllPageIfNeeded(universeId, v10)
		end
	end, { universeId, v10 })

	local v11 = React.useCallback(function()
		if universeId then
			local loadTimer = sduiLoadTimer.createLoadTimer("DevStoreSeeAll")
			loadTimer.start("refresh")
			fetchDevStoreSeeAllPageIfNeeded(universeId, loadTimer, true)
		end
	end, { universeId })

	if universeId == nil then
		return nil
	end

	return React.createElement(sduiPageEntryPoint, {
		appPage = "DevStoreSeeAll",
		configKey = v6,
		pageTimer = v10,
		includeNavigationHeaderBar = true,
		navButtonType = fFlagSplitPaneDevStoreSeeAllSupportRegion and v9 ~= nil and v9.isHostCloseVisible and "none" or nil,
		pageTitle = v7.pageTitle,
		refresh = v11,
		renderUtilities = FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint and v8 and function()
			return React.createElement(v5)
		end or nil,
		contentTag = compositionTags.ContentRegion.Body,
		layoutTag = compositionTags.Layout.Detail
	})
end

return React.memo(DevStoreSeeAllPage)
