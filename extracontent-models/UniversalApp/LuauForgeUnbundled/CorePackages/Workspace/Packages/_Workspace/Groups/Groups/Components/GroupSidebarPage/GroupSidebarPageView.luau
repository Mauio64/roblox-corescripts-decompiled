local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Foundation")
local AppBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppBlox")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/RobloxAppEnums").AppPage
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SignalsReact")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local fFlagSduiPageEntryUseSharedHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagSduiPageEntryUseSharedHooks
local getSidebarEntryIdentifier = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getSidebarEntryIdentifier")
local GroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupOverviewPane")
local GroupSidebarSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/GroupSidebarSkeleton")
local GroupSidebarHeaderBar = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/GroupSidebarHeaderBar")

local function pageEntry(props, p2, identifier, loadingSlot)
	local v5 = p2 == "groupSidebar"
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

	local v7 = if v5 then props.pageTimer else nil
	v6.pageTimer = v7

	v6.refresh = props.refresh

	v6.loadingSlot = loadingSlot
	return createElement(sduiPageEntryPoint, v6)
end

local function GroupSidebarPageView(props)
	local showOverview = props.showOverview
	local selectedId = props.selectedId
	local v5 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			return getSidebarEntryIdentifier(props.configKey, p2)
		end)
	end, { props.configKey })
	local v6 = SignalsReact.useSignalState(v5)

	local createElement = React.createElement
	local view = Foundation.View

	local v8 = if showOverview then UDim2.new(0, props.sidebarWidth, 1, 0) else UDim2.fromScale(1, 1)
	local v9 = createElement(
		view,
		{
			testId = "GroupSidebarPage.Sidebar",
			Size = v8,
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
				Entry = pageEntry(props, "groupSidebar", v6, React.createElement(GroupSidebarSkeleton))
			})
		}
	)
	local v10

	if showOverview then
		local createElement2 = React.createElement
		local view2 = Foundation.View
		local v13

		if selectedId and selectedId ~= "" then
			if props.isOverviewEmbedded then
				v13 = pageEntry(props, "overviewPane", "overviewPane")
			else
				v13 = React.createElement(GroupOverviewPane, {
					groupId = selectedId,
					source = "communitySidebar"
				})
			end
		end

		v10 = createElement2(
			view2,
			{
				LayoutOrder = 2,
				tag = "fill size-0-full clip",
				testId = "GroupSidebarPage.Overview"
			},
			{ Content = v13 }
		)
	end

	if showOverview then
		v9 = React.createElement(Foundation.View, { tag = "row size-full" }, {
			Sidebar = v9,
			Overview = v10
		})
	end

	return React.createElement(AppBlox.FullscreenPageWithSafeArea, {
		includeStatusBar = true
	}, {
		Layout = React.createElement(Foundation.View, {
			tag = "size-full",
			testId = "GroupSidebarPage"
		}, {
			Content = v9
		})
	})
end

return React.memo(GroupSidebarPageView)
