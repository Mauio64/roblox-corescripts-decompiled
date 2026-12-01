local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useEffectOnce = RoactUtils.Hooks.useEffectOnce

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags2.FFlagEnableGroupSidebarSdui

local v = nil
local useIsCompactTouch

if FFlagEnableGroupOverviewPane then
	useIsCompactTouch = require(Groups.Hooks.useIsCompactTouch)
else
	useIsCompactTouch = nil
end

local Foundation = require(parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local AppBlox = require(parent.AppBlox)
local FullscreenPageWithSafeArea = AppBlox.FullscreenPageWithSafeArea
local GroupOverviewPane

if FFlagEnableGroupOverviewPane then
	GroupOverviewPane = require(Groups.Components.GroupOverviewPane)
else
	GroupOverviewPane = nil
end

local GroupsList = require(Groups.Components.GroupsList)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local Hooks = require(Groups.Hooks)
local useGroupsListData = Hooks.useGroupsListData

local useGroupsAnalytics = require(Groups.Hooks.useGroupsAnalytics)
local EventNames = require(Groups.Analytics.EventNames)

local function GroupsPage(_)
	if FFlagEnableGroupSidebarSdui then
		v = v or require(Groups.Components.GroupSidebarPage)
		return React.createElement(v)
	end

	local v2 = useGroupsWrapperContext()
	local v3 = useTokens()
	local v4 = useGroupsListData(v2.userId)
	local v5 = useGroupsAnalytics()
	local v6

	if FFlagEnableGroupOverviewPane then
		v6 = useIsCompactTouch()
	else
		v6 = false
	end

	useEffectOnce(function()
		v5.fireAnalyticsEvent(EventNames.GroupsListPageExposure)
	end, not (v4.isLoading or v4.loadFailure))

	local element = React.createElement(GroupsList, {
		layoutOrder = 1,
		groupsList = v4.groupsList,
		canCreateGroup = v4.canCreateGroup,
		isLoading = v4.isLoading,
		loadFailure = v4.loadFailure
	})
	local groupsPageContent

	if FFlagEnableGroupOverviewPane and not v6 then
		groupsPageContent = React.createElement(
			View,
			{ testId = "GroupsPage.DesktopLayout", tag = "row size-full-full" },
			{
				Sidebar = React.createElement(
					View,
					{
						LayoutOrder = 1,
						Size = UDim2.new(0, 327, 1, 0),
						tag = "col padding-xlarge",
						testId = "GroupsPage.Sidebar"
					},
					{ GroupsList = element }
				),
				Divider = React.createElement(View, {
					LayoutOrder = 2,
					Size = UDim2.new(0, 1, 1, 0),
					backgroundStyle = v3.Color.Surface.Surface_300,
					testId = "GroupsPage.Divider"
				}),
				MainPage = React.createElement(
					View,
					{
						LayoutOrder = 3,
						tag = "fill size-0-full clip",
						testId = "GroupsPage.Overview"
					},
					{
						GroupOverviewPane = React.createElement(GroupOverviewPane, {
							groupId = v2.groupId,
							source = v2.groupOverviewPaneSource
						})
					}
				)
			}
		)
	else
		groupsPageContent = React.createElement(
			View,
			{
				tag = "col size-full-full padding-x-xlarge padding-y-xxlarge",
				testId = "GroupsPage.SinglePane"
			},
			{ Content = element }
		)
	end

	return React.createElement(
		FullscreenPageWithSafeArea,
		{
			includeStatusBar = true,
			BackgroundColor3 = v3.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = v3.Color.Surface.Surface_0.Transparency
		},
		{ GroupsPageContent = groupsPageContent }
	)
end

return GroupsPage
