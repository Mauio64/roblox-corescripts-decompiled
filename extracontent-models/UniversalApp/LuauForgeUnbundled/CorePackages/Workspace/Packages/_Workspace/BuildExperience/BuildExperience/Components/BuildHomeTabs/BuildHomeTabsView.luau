local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local ReactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/ReactUtils")

local FFlagBuildExperienceFoundationTabs = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFoundationTabs")
local FFlagBuildInspirationTab = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildInspirationTab")
local FFlagBuildUpdatedSearchUXForGA = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildUpdatedSearchUXForGA")
local fFlagSubTabSizeSmall = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagSubTabSizeSmall

local BuildTabStrip = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildTabStrip/BuildTabStrip")
local createBuildHomeTabStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildHomeTabStore/createBuildHomeTabStore")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildHomeTabs/useBuildHomeTabsViewModel")

local view = Foundation.View

local createNextOrder = ReactUtils.createNextOrder

local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB

local function isPageShown(p2, p3, p4)
	return p4 or math.abs(p2 - p3) < 1
end

local function renderInspirationPage(props, inspirationContent)
	local inspiration = BUILD_HOME_TAB.Inspiration
	local v5 = props.tabOrder[inspiration]
	return React.createElement(view, {
		Position = props.pageOffset:map(function(p2)
			return UDim2.fromScale(v5 - p2, 0)
		end),
		tag = "size-full",
		testId = `BuildHomeTabs.{inspiration}Page`
	}, {
		Content = React.createElement(view, {
			Visible = props.pageOffset:map(function(p2): boolean
				return props.activeTab == inspiration or math.abs(v5 - p2) < 1
			end),
			tag = "size-full",
			testId = `BuildHomeTabs.{inspiration}Content`
		}, { Content = inspirationContent })
	})
end

local function BuildHomeTabsView(props)
	local tabOrder = props.tabOrder
	local pageOffset = props.pageOffset

	local nextOrder = createNextOrder()

	local createElement = React.createElement
	local v6 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col fill size-full",
		testId = "BuildHomeTabs"
	}
	local v8

	if FFlagBuildUpdatedSearchUXForGA or props.showTabs then
		local createElement2 = React.createElement
		local v10 = {
			LayoutOrder = nextOrder(),
			tag = "composition-layout-detail size-full-0 auto-y"
		}

		local createElement3 = React.createElement
		local v15

		if FFlagBuildExperienceFoundationTabs then
			local createElement4 = React.createElement
			local tabs = Foundation.Tabs
			local v16 = {
				activeTabId = props.activeTab,
				onActivated = props.onTabActivated,
				tabs = props.tabs,
				size = 0,
				fillBehavior = 0,
				testId = "BuildHomeTabs.Tabs"
			}

			local v17 = if fFlagSubTabSizeSmall then Foundation.Enums.InputSize.Small else Foundation.Enums.InputSize.Medium
			v16.size = v17

			v16.fillBehavior = props.tabsFillBehavior
			v15 = createElement4(tabs, v16)
		else
			v15 = React.createElement(BuildTabStrip, {
				activeTabId = props.activeTab,
				activeOffset = pageOffset,
				onActivated = props.onTabActivated,
				tabs = props.tabs,
				testId = "BuildHomeTabs.Tabs"
			})
		end

		v8 = createElement2(view, v10, {
			TabsBody = createElement3(view, {
				tag = "composition-content-body col size-full-0 auto-y"
			}, {
				Tabs = v15
			})
		})
	end

	local createElement2 = React.createElement
	local v10 = {
		LayoutOrder = nextOrder(),
		tag = "fill size-full clip",
		testId = "BuildHomeTabs.Panes"
	}

	local v11 = {
		GamesPage = React.createElement(view, {
			Position = pageOffset:map(function(p2)
				return UDim2.fromScale(tabOrder[BUILD_HOME_TAB.Games] - p2, 0)
			end),
			tag = "size-full",
			testId = "BuildHomeTabs.GamesPage"
		}, {
			Content = React.createElement(view, {
				Visible = pageOffset:map(function(p2): boolean
					local v12 = tabOrder[BUILD_HOME_TAB.Games]
					return props.activeTab == BUILD_HOME_TAB.Games or math.abs(v12 - p2) < 1
				end),
				tag = "size-full",
				testId = "BuildHomeTabs.GamesContent"
			}, { Content = props.gamesContent })
		}),
		PreviewsPage = React.createElement(view, {
			Position = pageOffset:map(function(p2)
				return UDim2.fromScale(tabOrder[BUILD_HOME_TAB.Previews] - p2, 0)
			end),
			tag = "size-full",
			testId = "BuildHomeTabs.PreviewsPage"
		}, {
			Content = React.createElement(view, {
				Visible = pageOffset:map(function(p2): boolean
					local v12 = tabOrder[BUILD_HOME_TAB.Previews]
					return props.activeTab == BUILD_HOME_TAB.Previews or math.abs(v12 - p2) < 1
				end),
				tag = "size-full",
				testId = "BuildHomeTabs.PreviewsContent"
			}, { Content = props.previewsContent })
		}),
		InspirationPage = 0
	}

	local v12 = if FFlagBuildInspirationTab and props.inspirationContent and tabOrder[BUILD_HOME_TAB.Inspiration] ~= nil then renderInspirationPage(props, props.inspirationContent) else nil
	v11.InspirationPage = v12
	return createElement(view, v6, {
		TabsLayout = v8,
		Panes = createElement2(view, v10, v11)
	})
end

return BuildHomeTabsView
