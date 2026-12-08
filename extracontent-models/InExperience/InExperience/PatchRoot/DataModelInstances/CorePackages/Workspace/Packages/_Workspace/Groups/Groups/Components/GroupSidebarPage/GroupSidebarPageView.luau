local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local AppBlox = require(parent.AppBlox)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiPageEntryUseSharedHooks = SharedFlags.FFlagSduiPageEntryUseSharedHooks
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableGroupHeader = SharedFlags2.FFlagEnableGroupHeader
local getSidebarEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier)
local GroupOverviewPane = require(Groups.Components.GroupOverviewPane)
local GroupPageFrame

if FFlagEnableGroupHeader then
	GroupPageFrame = require(Groups.Components.GroupPageFrame)
else
	GroupPageFrame = nil
end

local constants = require(Groups.Common.constants)
local GroupSidebarSkeleton = require(script.Parent.GroupSidebarSkeleton)
local GroupSidebarHeaderBar = require(script.Parent.GroupSidebarHeaderBar)

local function sidebarEntry(props, identifier: string?, loadingSlot)
	local createElement = React.createElement
	local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
	local v = {
		appPage = AppPage.Groups,
		routeName = props.routeName,
		configKey = props.configKey,
		identifier = 0,
		pageTimer = 0,
		includeNavigationHeaderBar = false,
		refresh = 0,
		disableRootPadding = true,
		loadingSlot = 0
	}

	if identifier ~= nil and not FFlagSduiPageEntryUseSharedHooks then
		identifier = `{props.configKey}_{identifier}`
	end

	v.identifier = identifier

	v.pageTimer = props.pageTimer

	v.refresh = props.refresh

	v.loadingSlot = loadingSlot
	return createElement(sduiPageEntryPoint, v)
end

local function communityPage(props, selectedId: string)
	local v = {
		[selectedId] = React.createElement(
			GroupPageFrame,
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

	return React.createElement(React.Fragment, nil, v)
end

local function GroupSidebarPageView(props)
	local v = Foundation.Hooks.useTokens()
	local showOverview = props.showOverview
	local selectedId = props.selectedId
	local v2 = React.useMemo(function()
		return Signals.createComputed(function(p)
			return getSidebarEntryIdentifier(props.configKey, p)
		end)
	end, { props.configKey })
	local v3 = SignalsReact.useSignalState(v2)

	local createElement = React.createElement
	local view = Foundation.View
	local size

	if showOverview then
		size = UDim2.new(0, props.sidebarWidth, 1, 0)
	else
		size = UDim2.fromScale(1, 1)
	end

	local v4 = createElement(
		view,
		{
			testId = "GroupSidebarPage.Sidebar",
			Size = size,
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
				Entry = sidebarEntry(props, v3, React.createElement(GroupSidebarSkeleton))
			})
		}
	)
	local overview

	if showOverview then
		local createElement2 = React.createElement
		local view2 = Foundation.View
		local content

		if selectedId and selectedId ~= "" then
			if FFlagEnableGroupHeader then
				content = communityPage(props, selectedId)
			else
				content = React.createElement(GroupOverviewPane, {
					groupId = selectedId,
					source = "communitySidebar"
				})
			end
		end

		overview = createElement2(
			view2,
			{ LayoutOrder = 3, tag = "fill size-0-full clip", testId = "GroupSidebarPage.Overview" },
			{ Content = content }
		)
	end

	if showOverview then
		v4 = React.createElement(Foundation.View, { tag = "row size-full" }, {
			Sidebar = v4,
			Divider = React.createElement(Foundation.Divider, {
				orientation = Foundation.Enums.Orientation.Vertical,
				LayoutOrder = 2,
				testId = "GroupSidebarPage.Divider"
			}),
			Overview = overview
		})
	end

	return React.createElement(
		AppBlox.FullscreenPageWithSafeArea,
		{
			includeStatusBar = true,
			BackgroundColor3 = v.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = v.Color.Surface.Surface_0.Transparency
		},
		{
			Layout = React.createElement(Foundation.View, {
				tag = "size-full",
				testId = "GroupSidebarPage"
			}, {
				Content = v4
			})
		}
	)
end

return React.memo(GroupSidebarPageView)
