local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")

local createBuildHomeTabStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildHomeTabStore/createBuildHomeTabStore")
local GetBuildHomeTabStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildHomeTabStore")
local GetSearchQueryStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore/createSearchQueryStore")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local useBuildHomeTabsPageLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildHomeTabs/useBuildHomeTabsPageLayout")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")
local FFlagBuildExperienceHomeTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceHomeTelemetry")
local FFlagBuildUpdatedSearchUXForGA = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildUpdatedSearchUXForGA")
local FFlagBuildExperienceUnreadService = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceUnreadService")

local FFlagBuildInspirationTab = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildInspirationTab")

local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local useLocalization = Localization.Hooks.useLocalization
local statusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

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

	local games = v10.games
	local previews = v10.previews
	local inspiration = v10.inspiration or false
	local v12 = if FFlagBuildExperienceUnreadService then data.unreadSummary or false else nil
	local v13 = React.useMemo(function()
		local v14 = {
			{ id = BUILD_HOME_TAB.Games, text = v10.games },
			{ id = BUILD_HOME_TAB.Previews, text = v10.previews }
		}

		if FFlagBuildExperienceUnreadService and data.unreadSummary ~= nil then
			if data.unreadSummary.hasUnreadGames then
				v14[1].indicator = { variant = statusIndicatorVariant.Emphasis }
			end

			if data.unreadSummary.hasUnreadPlaytests then
				v14[2].indicator = { variant = statusIndicatorVariant.Emphasis }
			end
		end

		if FFlagBuildInspirationTab then
			table.insert(v14, {
				id = BUILD_HOME_TAB.Inspiration,
				text = v10.inspiration
			})
		end

		return v14
	end, { games, previews, inspiration, v12 })

	local v14 = React.useCallback(function(p2)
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
	local v15 = if not FFlagBuildUpdatedSearchUXForGA then not v6 else nil

	if not (FFlagBuildUpdatedSearchUXForGA or v15) then
		v5 = BUILD_HOME_TAB.Games
	end

	local v19 = useBuildHomeTabsPageLayout({
		tabs = v13,
		activeTab = v5,
		showTabs = if not FFlagBuildUpdatedSearchUXForGA then v15 else nil
	})

	if FFlagBuildExperienceHomeTelemetry then
		local v20 = if FFlagBuildUpdatedSearchUXForGA then data.isFocused ~= false else v15 and data.isFocused ~= false
		React.useEffect(function()
			if not v20 then
				return
			end

			sendBuildExperienceEvent("TAB_IMPRESSION", {}, { tab = v5, context = "build_home" })
		end, { v5, v20 })
	end

	if FFlagBuildUpdatedSearchUXForGA then
		v15 = nil
	end

	return {
		showTabs = v15,
		activeTab = v5,
		tabs = v13,
		onTabActivated = v14,
		pageOffset = v19.pageOffset,
		tabOrder = v19.tabOrder
	}
end

return useBuildHomeTabsViewModel
