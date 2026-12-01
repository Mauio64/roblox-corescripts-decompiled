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
local getSidebarEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier)
local GroupOverviewPane = require(Groups.Components.GroupOverviewPane)
local GroupSidebarSkeleton = require(script.Parent.GroupSidebarSkeleton)
local GroupSidebarHeaderBar = require(script.Parent.GroupSidebarHeaderBar)

local function pageEntry(props, p: string, identifier: string?, loadingSlot)
	local v = p == "groupSidebar"
	local createElement = React.createElement
	local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
	local v2 = {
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

	v2.identifier = identifier
	local pageTimer

	if v then
		pageTimer = props.pageTimer
	end

	v2.pageTimer = pageTimer

	v2.refresh = props.refresh

	v2.loadingSlot = loadingSlot
	return createElement(sduiPageEntryPoint, v2)
end

local function GroupSidebarPageView(props)
	local showOverview = props.showOverview
	local selectedId = props.selectedId
	local v = React.useMemo(function()
		return Signals.createComputed(function(p)
			return getSidebarEntryIdentifier(props.configKey, p)
		end)
	end, { props.configKey })
	local v2 = SignalsReact.useSignalState(v)

	local createElement = React.createElement
	local view = Foundation.View
	local size

	if showOverview then
		size = UDim2.new(0, props.sidebarWidth, 1, 0)
	else
		size = UDim2.fromScale(1, 1)
	end

	local v3 = createElement(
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
				tag = {
					["fill size-full-0"] = true,
					["padding-top-medium"] = not props.isCompactTouch
				},
				LayoutOrder = 2
			}, {
				Entry = pageEntry(props, "groupSidebar", v2, React.createElement(GroupSidebarSkeleton))
			})
		}
	)
	local overview

	if showOverview then
		local createElement2 = React.createElement
		local view2 = Foundation.View
		local content

		if selectedId and selectedId ~= "" then
			if props.isOverviewEmbedded then
				content = pageEntry(props, "overviewPane", "overviewPane")
			else
				content = React.createElement(GroupOverviewPane, {
					groupId = selectedId,
					source = "communitySidebar"
				})
			end
		end

		overview = createElement2(
			view2,
			{ LayoutOrder = 2, tag = "fill size-0-full clip", testId = "GroupSidebarPage.Overview" },
			{ Content = content }
		)
	end

	if showOverview then
		v3 = React.createElement(Foundation.View, { tag = "row size-full" }, {
			Sidebar = v3,
			Overview = overview
		})
	end

	return React.createElement(AppBlox.FullscreenPageWithSafeArea, { includeStatusBar = true }, {
		Layout = React.createElement(Foundation.View, {
			tag = "size-full",
			testId = "GroupSidebarPage"
		}, {
			Content = v3
		})
	})
end

return React.memo(GroupSidebarPageView)
