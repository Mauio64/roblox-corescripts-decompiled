local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local useEffectOnce = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/RoactUtils").Hooks.useEffectOnce

local fFlagEnableGroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupOverviewPane
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupSidebarSdui

local v5 = nil
local v6 = if fFlagEnableGroupOverviewPane then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useIsCompactTouch") else nil

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Foundation")
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local fullscreenPageWithSafeArea = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppBlox").FullscreenPageWithSafeArea

local v7 = if fFlagEnableGroupOverviewPane then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupOverviewPane") else nil

local module3 = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupsList")
local useGroupsWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/useGroupsWrapperContext")
local useGroupsListData = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks").useGroupsListData

local useGroupsAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useGroupsAnalytics")
local EventNames = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/EventNames")

local function GroupsPage(p2)
	if fFlagEnableGroupSidebarSdui then
		v5 = v5 or require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage")
		return React.createElement(v5)
	end

	local v8 = useGroupsWrapperContext()
	local v9 = useTokens()
	local v10 = useGroupsListData(v8.userId)
	local v11 = useGroupsAnalytics()

	local v12 = if fFlagEnableGroupOverviewPane then v6() else false

	useEffectOnce(function()
		v11.fireAnalyticsEvent(EventNames.GroupsListPageExposure)
	end, not (v10.isLoading or v10.loadFailure))

	local element = React.createElement(module3, {
		layoutOrder = 1,
		groupsList = v10.groupsList,
		canCreateGroup = v10.canCreateGroup,
		isLoading = v10.isLoading,
		loadFailure = v10.loadFailure
	})
	local v13

	if fFlagEnableGroupOverviewPane and not v12 then
		v13 = React.createElement(
			view,
			{ testId = "GroupsPage.DesktopLayout", tag = "row size-full-full" },
			{
				Sidebar = React.createElement(
					view,
					{
						LayoutOrder = 1,
						Size = UDim2.new(0, 327, 1, 0),
						tag = "col padding-xlarge",
						testId = "GroupsPage.Sidebar"
					},
					{ GroupsList = element }
				),
				Divider = React.createElement(view, {
					LayoutOrder = 2,
					Size = UDim2.new(0, 1, 1, 0),
					backgroundStyle = v9.Color.Surface.Surface_300,
					testId = "GroupsPage.Divider"
				}),
				MainPage = React.createElement(
					view,
					{
						LayoutOrder = 3,
						tag = "fill size-0-full clip",
						testId = "GroupsPage.Overview"
					},
					{
						GroupOverviewPane = React.createElement(v7, {
							groupId = v8.groupId,
							source = v8.groupOverviewPaneSource
						})
					}
				)
			}
		)
	else
		v13 = React.createElement(
			view,
			{
				tag = "col size-full-full padding-x-xlarge padding-y-xxlarge",
				testId = "GroupsPage.SinglePane"
			},
			{ Content = element }
		)
	end

	return React.createElement(
		fullscreenPageWithSafeArea,
		{
			includeStatusBar = true,
			BackgroundColor3 = v9.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = v9.Color.Surface.Surface_0.Transparency
		},
		{ GroupsPageContent = v13 }
	)
end

return GroupsPage
