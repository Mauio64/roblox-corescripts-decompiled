require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local createBuildHomeTabStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildHomeTabStore/createBuildHomeTabStore")
local GetBuildHomeTabStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildHomeTabStore")
local GetSearchQueryStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore/createSearchQueryStore")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local useBuildHomeTabsPageLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildHomeTabs/useBuildHomeTabsPageLayout")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")
local FFlagBuildExperienceHomeTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceHomeTelemetry")
local FFlagBuildUpdatedSearchUXForGA = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildUpdatedSearchUXForGA")

local FFlagBuildInspirationTab = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildInspirationTab")

local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local useLocalization = Localization.Hooks.useLocalization

local function useBuildHomeTabsViewModel(data)
	local tabStore = data.tabStore or GetBuildHomeTabStore()
	local v5 = tabStore.useTab()

	local v6 = if not FFlagBuildUpdatedSearchUXForGA then (data.searchQueryStore or GetSearchQueryStore()).useIsSearchActive() else nil

	local v8 = {
		games = LocalizationStrings.BUILD_HOME_TAB_GAMES,
		previews = LocalizationStrings.BUILD_HOME_TAB_PREVIEWS,
		inspiration = 0
	}
	local v9 = if FFlagBuildInspirationTab then LocalizationStrings.BUILD_HOME_TAB_INSPIRATION else nil
	v8.inspiration = v9
	local v10 = useLocalization(v8)

	local v11 = React.useMemo(function()
		local v12 = {
			{ id = BUILD_HOME_TAB.Games, text = v10.games },
			{ id = BUILD_HOME_TAB.Previews, text = v10.previews }
		}

		if FFlagBuildInspirationTab then
			table.insert(v12, {
				id = BUILD_HOME_TAB.Inspiration,
				text = v10.inspiration
			})
		end

		return v12
	end, { v10.games, v10.previews, v10.inspiration })

	local v12 = React.useCallback(function(p2)
		if
			p2 ~= BUILD_HOME_TAB.Games
			and p2 ~= BUILD_HOME_TAB.Previews
			and p2 ~= BUILD_HOME_TAB.Inspiration
			or p2 == BUILD_HOME_TAB.Inspiration and not FFlagBuildInspirationTab
		then
			return
		end

		if FFlagBuildExperienceHomeTelemetry then
			sendBuildExperienceEvent("TAB_CLICK", {}, { tab = tostring(p2), context = "build_home" })
		end

		tabStore.setTab(p2)
	end, { tabStore })
	local v13 = if not FFlagBuildUpdatedSearchUXForGA then not v6 else nil

	if not (FFlagBuildUpdatedSearchUXForGA or v13) then
		v5 = BUILD_HOME_TAB.Games
	end

	local v17 = useBuildHomeTabsPageLayout({
		tabs = v11,
		activeTab = v5,
		showTabs = if not FFlagBuildUpdatedSearchUXForGA then v13 else nil
	})

	if FFlagBuildExperienceHomeTelemetry then
		local v18 = if FFlagBuildUpdatedSearchUXForGA then data.isFocused ~= false else v13 and data.isFocused ~= false
		React.useEffect(function()
			if not v18 then
				return
			end

			sendBuildExperienceEvent("TAB_IMPRESSION", {}, { tab = v5, context = "build_home" })
		end, { v5, v18 })
	end

	if FFlagBuildUpdatedSearchUXForGA then
		v13 = nil
	end

	return {
		showTabs = v13,
		activeTab = v5,
		tabs = v11,
		onTabActivated = v12,
		pageOffset = v17.pageOffset,
		tabOrder = v17.tabOrder
	}
end

return useBuildHomeTabsViewModel
