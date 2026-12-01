local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)

local createBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
local GetBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore)
local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)
require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useBuildHomeTabsPageLayout = require(script.Parent.useBuildHomeTabsPageLayout)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceHomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)

local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)

local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local useLocalization = Localization.Hooks.useLocalization

local function useBuildHomeTabsViewModel(data)
	local tabStore = data.tabStore or GetBuildHomeTabStore()
	local v = tabStore.useTab()
	local v2

	if not FFlagBuildUpdatedSearchUXForGA then
		v2 = (data.searchQueryStore or GetSearchQueryStore()).useIsSearchActive()
	end

	local v3 = {
		games = LocalizationStrings.BUILD_HOME_TAB_GAMES,
		previews = LocalizationStrings.BUILD_HOME_TAB_PREVIEWS,
		inspiration = 0
	}
	local inspiration

	if FFlagBuildInspirationTab then
		inspiration = LocalizationStrings.BUILD_HOME_TAB_INSPIRATION
	end

	v3.inspiration = inspiration
	local v4 = useLocalization(v3)

	local tabs = React.useMemo(function()
		local v5 = {
			{ id = BUILD_HOME_TAB.Games, text = v4.games },
			{ id = BUILD_HOME_TAB.Previews, text = v4.previews }
		}

		if FFlagBuildInspirationTab then
			table.insert(v5, { id = BUILD_HOME_TAB.Inspiration, text = v4.inspiration })
		end

		return v5
	end, { v4.games, v4.previews, v4.inspiration })

	local onTabActivated = React.useCallback(function(p)
		if
			p ~= BUILD_HOME_TAB.Games and p ~= BUILD_HOME_TAB.Previews and p ~= BUILD_HOME_TAB.Inspiration
			or p == BUILD_HOME_TAB.Inspiration and not FFlagBuildInspirationTab
		then
			return
		end

		if FFlagBuildExperienceHomeTelemetry then
			sendBuildExperienceEvent("TAB_CLICK", {}, { tab = tostring(p), context = "build_home" })
		end

		tabStore.setTab(p)
	end, { tabStore })
	local showTabs

	if not FFlagBuildUpdatedSearchUXForGA then
		showTabs = not v2
	end

	if not (FFlagBuildUpdatedSearchUXForGA or showTabs) then
		v = BUILD_HOME_TAB.Games
	end

	local v5 = { tabs = tabs, activeTab = v, showTabs = nil }
	local showTabs2

	if not FFlagBuildUpdatedSearchUXForGA then
		showTabs2 = showTabs
	end

	v5.showTabs = showTabs2
	local v6 = useBuildHomeTabsPageLayout(v5)

	if FFlagBuildExperienceHomeTelemetry then
		local v7

		if FFlagBuildUpdatedSearchUXForGA then
			v7 = data.isFocused ~= false
		else
			v7 = showTabs and data.isFocused ~= false
		end

		React.useEffect(function()
			if not v7 then
				return
			end

			sendBuildExperienceEvent("TAB_IMPRESSION", {}, { tab = v, context = "build_home" })
		end, { v, v7 })
	end

	if FFlagBuildUpdatedSearchUXForGA then
		showTabs = nil
	end

	return {
		showTabs = showTabs,
		activeTab = v,
		tabs = tabs,
		onTabActivated = onTabActivated,
		pageOffset = v6.pageOffset,
		tabOrder = v6.tabOrder
	}
end

return useBuildHomeTabsViewModel
