local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Foundation")
local AppBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppBlox")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/RobloxAppEnums").AppPage
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SignalsReact")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local fFlagSduiPageEntryUseSharedHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagSduiPageEntryUseSharedHooks
local fFlagEnableGroupHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupHeader
local getSidebarEntryIdentifier = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getSidebarEntryIdentifier")
local GroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupOverviewPane")
local v5 = if fFlagEnableGroupHeader then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupPageFrame") else nil
local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")
local GroupSidebarSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/GroupSidebarSkeleton")
local GroupSidebarHeaderBar = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/GroupSidebarHeaderBar")

local function sidebarEntry(props, identifier, loadingSlot)
	local createElement = React.createElement
	local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
	local v6 = {
		appPage = appPage.Groups,
		routeName = props.routeName,
		configKey = props.configKey,
		identifier = 0,
		pageTimer = 0,
		includeNavigationHeaderBar = false,
		refresh = 0,
		disableRootPadding = true,
		loadingSlot = 0
	}

	if identifier ~= nil and not fFlagSduiPageEntryUseSharedHooks then
		identifier = `{props.configKey}_{identifier}`
	end

	v6.identifier = identifier

	v6.pageTimer = props.pageTimer

	v6.refresh = props.refresh

	v6.loadingSlot = loadingSlot
	return createElement(sduiPageEntryPoint, v6)
end

local function communityPage(props, selectedId)
	local v6 = {
		[selectedId] = React.createElement(
			v5,
			{
				groupId = selectedId,
				locationTab = constants.OVERVIEW_LOCATION_TAB,
				enterFrom = props.enterFrom
			},
			{
				Content = React.createElement(GroupOverviewPane, {
					groupId = selectedId,
					source = "communitySidebar"
				})
			}
		)
	}

	return React.createElement(React.Fragment, nil, v6)
end

local function GroupSidebarPageView(props)
	local v6 = Foundation.Hooks.useTokens()
	local showOverview = props.showOverview
	local selectedId = props.selectedId
	local v7 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			return getSidebarEntryIdentifier(props.configKey, p2)
		end)
	end, { props.configKey })
	local v8 = SignalsReact.useSignalState(v7)

	local createElement = React.createElement
	local view = Foundation.View

	local v10 = if showOverview then UDim2.new(0, props.sidebarWidth, 1, 0) else UDim2.fromScale(1, 1)
	local v11 = createElement(
		view,
		{
			testId = "GroupSidebarPage.Sidebar",
			Size = v10,
			LayoutOrder = 1,
			tag = "col bg-surface-0"
		},
		{
			Header = React.createElement(GroupSidebarHeaderBar, {
				title = props.title,
				createLabel = props.createLabel,
				canCreate = props.canCreate,
				onBack = props.onClose,
				onCreate = props.onCreate,
				isCompactTouch = props.isCompactTouch,
				LayoutOrder = 1
			}),
			Content = React.createElement(Foundation.View, {
				tag = "fill size-full-0",
				LayoutOrder = 2
			}, {
				Entry = sidebarEntry(props, v8, React.createElement(GroupSidebarSkeleton))
			})
		}
	)
	local v12

	if showOverview then
		local createElement2 = React.createElement
		local view2 = Foundation.View
		local v15

		if selectedId and selectedId ~= "" then
			if fFlagEnableGroupHeader then
				v15 = communityPage(props, selectedId)
			else
				v15 = React.createElement(GroupOverviewPane, {
					groupId = selectedId,
					source = "communitySidebar"
				})
			end
		end

		v12 = createElement2(
			view2,
			{
				LayoutOrder = 3,
				tag = "fill size-0-full clip",
				testId = "GroupSidebarPage.Overview"
			},
			{ Content = v15 }
		)
	end

	if showOverview then
		v11 = React.createElement(Foundation.View, { tag = "row size-full" }, {
			Sidebar = v11,
			Divider = React.createElement(Foundation.Divider, {
				orientation = Foundation.Enums.Orientation.Vertical,
				LayoutOrder = 2,
				testId = "GroupSidebarPage.Divider"
			}),
			Overview = v12
		})
	end

	return React.createElement(
		AppBlox.FullscreenPageWithSafeArea,
		{
			includeStatusBar = true,
			BackgroundColor3 = v6.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = v6.Color.Surface.Surface_0.Transparency
		},
		{
			Layout = React.createElement(
				Foundation.View,
				{ tag = "size-full", testId = "GroupSidebarPage" },
				{ Content = v11 }
			)
		}
	)
end

return React.memo(GroupSidebarPageView)
