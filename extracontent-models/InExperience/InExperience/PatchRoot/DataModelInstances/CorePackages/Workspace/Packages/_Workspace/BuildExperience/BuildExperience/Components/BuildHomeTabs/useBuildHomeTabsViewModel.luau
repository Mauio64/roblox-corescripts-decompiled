local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
require(parent.DataHydration.CreatorAgentChat)

local createBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
local GetBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore)
local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)
require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useBuildHomeTabsPageLayout = require(script.Parent.useBuildHomeTabsPageLayout)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceHomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)

local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)

local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local useLocalization = Localization.Hooks.useLocalization
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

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
	local inspiration2

	if FFlagBuildInspirationTab then
		inspiration2 = LocalizationStrings.BUILD_HOME_TAB_INSPIRATION
	end

	v3.inspiration = inspiration2
	local v4 = useLocalization(v3)

	local games = v4.games
	local previews = v4.previews
	local inspiration = v4.inspiration or false
	local v5

	if FFlagBuildExperienceUnreadService then
		v5 = data.unreadSummary or false
	end

	local tabs = React.useMemo(function()
		local v6 = {
			{ id = BUILD_HOME_TAB.Games, text = v4.games },
			{ id = BUILD_HOME_TAB.Previews, text = v4.previews }
		}

		if FFlagBuildExperienceUnreadService and data.unreadSummary ~= nil then
			if data.unreadSummary.hasUnreadGames then
				v6[1].indicator = { variant = StatusIndicatorVariant.Emphasis }
			end

			if data.unreadSummary.hasUnreadPlaytests then
				v6[2].indicator = { variant = StatusIndicatorVariant.Emphasis }
			end
		end

		if FFlagBuildInspirationTab then
			table.insert(v6, { id = BUILD_HOME_TAB.Inspiration, text = v4.inspiration })
		end

		return v6
	end, { games, previews, inspiration, v5 })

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

	local v6 = { tabs = tabs, activeTab = v, showTabs = nil }
	local showTabs2

	if not FFlagBuildUpdatedSearchUXForGA then
		showTabs2 = showTabs
	end

	v6.showTabs = showTabs2
	local v7 = useBuildHomeTabsPageLayout(v6)

	if FFlagBuildExperienceHomeTelemetry then
		local v8

		if FFlagBuildUpdatedSearchUXForGA then
			v8 = data.isFocused ~= false
		else
			v8 = showTabs and data.isFocused ~= false
		end

		React.useEffect(function()
			if not v8 then
				return
			end

			sendBuildExperienceEvent("TAB_IMPRESSION", {}, { tab = v, context = "build_home" })
		end, { v, v8 })
	end

	if FFlagBuildUpdatedSearchUXForGA then
		showTabs = nil
	end

	return {
		showTabs = showTabs,
		activeTab = v,
		tabs = tabs,
		onTabActivated = onTabActivated,
		pageOffset = v7.pageOffset,
		tabOrder = v7.tabOrder
	}
end

return useBuildHomeTabsViewModel
