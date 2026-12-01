local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactUtils = require(parent.ReactUtils)

local FFlagBuildExperienceFoundationTabs = require(BuildExperience.Flags.FFlagBuildExperienceFoundationTabs)
local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local SharedFlags = require(parent.SharedFlags)
local FFlagSubTabSizeSmall = SharedFlags.FFlagSubTabSizeSmall

local BuildTabStrip = require(BuildExperience.Components.BuildTabStrip.BuildTabStrip)
local createBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
require(script.Parent.useBuildHomeTabsViewModel)

local View = Foundation.View

local createNextOrder = ReactUtils.createNextOrder

local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB

local function isPageShown(p: number, p2: number, flag: boolean) -- 3 equivalent calls inferred from this helper
	return flag or math.abs(p - p2) < 1
end

local function renderInspirationPage(props, inspirationContent)
	local inspiration = BUILD_HOME_TAB.Inspiration
	local v = props.tabOrder[inspiration]
	return React.createElement(View, {
		Position = props.pageOffset:map(function(p: number)
			return UDim2.fromScale(v - p, 0)
		end),
		tag = "size-full",
		testId = `BuildHomeTabs.{inspiration}Page`
	}, {
		Content = React.createElement(View, {
			Visible = props.pageOffset:map(function(p: number)
				return isPageShown(v, p, props.activeTab == inspiration) -- inferred equivalent call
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
	local v = {
		LayoutOrder = props.LayoutOrder,
		tag = "col fill size-full",
		testId = "BuildHomeTabs"
	}
	local tabsLayout

	if FFlagBuildUpdatedSearchUXForGA or props.showTabs then
		local createElement2 = React.createElement
		local v2 = {
			LayoutOrder = nextOrder(),
			tag = "composition-layout-detail size-full-0 auto-y"
		}

		local createElement3 = React.createElement
		local tabs2

		if FFlagBuildExperienceFoundationTabs then
			local createElement4 = React.createElement
			local tabs = Foundation.Tabs
			local v3 = {
				activeTabId = props.activeTab,
				onActivated = props.onTabActivated,
				tabs = props.tabs,
				size = 0,
				fillBehavior = 0,
				testId = "BuildHomeTabs.Tabs"
			}
			local size

			if FFlagSubTabSizeSmall then
				size = Foundation.Enums.InputSize.Small
			else
				size = Foundation.Enums.InputSize.Medium
			end

			v3.size = size

			v3.fillBehavior = props.tabsFillBehavior
			tabs2 = createElement4(tabs, v3)
		else
			tabs2 = React.createElement(BuildTabStrip, {
				activeTabId = props.activeTab,
				activeOffset = pageOffset,
				onActivated = props.onTabActivated,
				tabs = props.tabs,
				testId = "BuildHomeTabs.Tabs"
			})
		end

		tabsLayout = createElement2(View, v2, {
			TabsBody = createElement3(View, {
				tag = "composition-content-body col size-full-0 auto-y"
			}, {
				Tabs = tabs2
			})
		})
	end

	local createElement2 = React.createElement
	local v2 = {
		LayoutOrder = nextOrder(),
		tag = "fill size-full clip",
		testId = "BuildHomeTabs.Panes"
	}

	local v3 = {
		GamesPage = React.createElement(View, {
			Position = pageOffset:map(function(p: number)
				return UDim2.fromScale(tabOrder[BUILD_HOME_TAB.Games] - p, 0)
			end),
			tag = "size-full",
			testId = "BuildHomeTabs.GamesPage"
		}, {
			Content = React.createElement(View, {
				Visible = pageOffset:map(function(p: number)
					return isPageShown(tabOrder[BUILD_HOME_TAB.Games], p, props.activeTab == BUILD_HOME_TAB.Games) -- inferred equivalent call
				end),
				tag = "size-full",
				testId = "BuildHomeTabs.GamesContent"
			}, { Content = props.gamesContent })
		}),
		PreviewsPage = React.createElement(View, {
			Position = pageOffset:map(function(p: number)
				return UDim2.fromScale(tabOrder[BUILD_HOME_TAB.Previews] - p, 0)
			end),
			tag = "size-full",
			testId = "BuildHomeTabs.PreviewsPage"
		}, {
			Content = React.createElement(View, {
				Visible = pageOffset:map(function(p: number)
					return isPageShown(tabOrder[BUILD_HOME_TAB.Previews], p, props.activeTab == BUILD_HOME_TAB.Previews) -- inferred equivalent call
				end),
				tag = "size-full",
				testId = "BuildHomeTabs.PreviewsContent"
			}, { Content = props.previewsContent })
		}),
		InspirationPage = 0
	}
	local inspirationPage

	if FFlagBuildInspirationTab and props.inspirationContent and tabOrder[BUILD_HOME_TAB.Inspiration] ~= nil then
		inspirationPage = renderInspirationPage(props, props.inspirationContent)
	end

	v3.InspirationPage = inspirationPage
	return createElement(View, v, { TabsLayout = tabsLayout, Panes = createElement2(View, v2, v3) })
end

return BuildHomeTabsView
