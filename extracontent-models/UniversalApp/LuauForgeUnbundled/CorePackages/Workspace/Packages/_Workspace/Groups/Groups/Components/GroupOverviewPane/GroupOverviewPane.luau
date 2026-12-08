local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/RobloxAppEnums").AppPage
local compositionTags = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppComposition").CompositionTags
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Foundation")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Navigation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local fFlagEnableGroupHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupHeader
local fFlagEnableGroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupOverviewPane
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupSidebarSdui
local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")

local fFlagGroupSduiPublishContainerWidth = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagGroupSduiPublishContainerWidth

local v5 = if fFlagEnableGroupHeader then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupPageFrame/GroupPageContentLoading") else nil

local v6 = if fFlagEnableGroupHeader then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/GroupPageFrameContext") else nil

local v7 = if fFlagEnableGroupHeader then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupPageFrame/GroupPageFrameSelectionScroll") else nil

local useGroupsWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/useGroupsWrapperContext")
local getGroupSduiPageConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")
local fetchGroupSduiPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/fetchGroupSduiPage")
local registerOverviewPaneActions = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/registerOverviewPaneActions")
local sidebarChangeCounts = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/sidebarChangeCounts")

local v8 = fFlagEnableGroupOverviewPane and fFlagEnableGroupSidebarSdui
local v9 = if v8 then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/refreshSduiPage") else nil
local v10 = if v8 then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/fetchSduiPageOnMount") else nil
local dataStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/DataHydration").DataHydrationTypes.DataStatus
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SignalsReact")
local useOnChange = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useOnChange")
local v11 = if v8 then Signals.createSignal(0) else nil

local view = Foundation.View
local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local sduiPageNavigationHeader = SduiSharedUtilities.SduiPageNavigationHeader
local sduiPageAnalytics = SduiSharedUtilities.SduiPageAnalytics
local sduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local uiStatus = SduiSharedUtilities.UiStatus
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local usePublishContainerWidth = SduiSharedUtilities.usePublishContainerWidth
local useUiStatus = SduiSharedUtilities.useUiStatus

local function createPageTimer(config, p2)
	local loadTimerWithSurfaceLoadTime = sduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
		config.configKey,
		{
			eventName = "GroupOverviewPane_SurfaceLoadTime",
			metadata = { page = p2 }
		},
		function(p3)
			local clone = table.clone(p3)
			clone.pageKey = config.surfaceKey
			sduiPageAnalytics.sendLoadTimerEvent(clone)
		end
	)
	loadTimerWithSurfaceLoadTime.start(p2)
	return loadTimerWithSurfaceLoadTime
end

local function useFinishPageTimerWhenEmpty(configKey, p2)
	local v12 = useUiStatus(configKey)
	local v13 = useComponentConfig(configKey, nil) ~= nil
	local v14 = v12 == uiStatus.Resolved and not v13

	React.useEffect(function()
		if v14 then
			p2.logComponentReady()
		end
	end, { p2, v14 })
end

local function ContainerWidthFrame(props)
	local v12 = usePublishContainerWidth(props.configKey)
	local createElement = React.createElement
	local v15 = if fFlagEnableGroupHeader and props.isAutoHeight then UDim2.fromScale(1, 0) else UDim2.fromScale(1, 1)
	local v16 = if fFlagEnableGroupHeader and props.isAutoHeight then Enum.AutomaticSize.Y else nil
	return createElement("Frame", {
		Size = v15,
		AutomaticSize = v16,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ref = v12
	}, props.children)
end

local function GroupOverviewPaneContent(props)
	local config = props.config
	local v12 = Navigation.useRouteName()
	usePageScopeRef(config.configKey)
	local v13 = React.useMemo(function()
		return createPageTimer(config, "mount")
	end, { config })

	local state, setState = React.useState(nil)
	local v14 = state or v13

	local getWebViewReturnCount = if v8 then useGroupsWrapperContext().getWebViewReturnCount or v11 else nil

	local function fn()
		registerOverviewPaneActions()

		if v8 then
			v10(config, v13, constants.OVERVIEW_STALE_TIME_SEC, getWebViewReturnCount)
		else
			fetchGroupSduiPage(config, v13, nil, constants.OVERVIEW_STALE_TIME_SEC)
		end
	end

	React.useEffect(fn, { config, v13, if v8 then getWebViewReturnCount else nil })

	local function fn2()
		local pageTimer = createPageTimer(config, "refresh")
		setState(pageTimer)

		if v8 then
			sidebarChangeCounts.fetchCounted(config, pageTimer, true, nil, getWebViewReturnCount)
		else
			fetchGroupSduiPage(config, pageTimer, true)
		end
	end

	local v19 = React.useCallback(fn2, { config, if v8 then getWebViewReturnCount else nil })
	local state2

	if fFlagEnableGroupHeader then
		local setState2
		state2, setState2 = React.useState(false)

		React.useEffect(function()
			local data = SduiSharedUtilities.getSduiApiStore().getData(config.configKey)

			local v20 = false
			return Signals.createEffect(function(p2)
				local status = data.status(p2)

				if status == dataStatus.Ready then
					local data2 = data.data(p2)
					v20 = type(data2) ~= "table" or next(data2) == nil
				end

				setState2(status == dataStatus.Failed and v20)
			end)
		end, { config })
	else
		state2 = false
	end

	if v8 then
		local v20 = React.useCallback(function()
			return v9(config, false, nil, nil, getWebViewReturnCount)
		end, { config, getWebViewReturnCount })
		React.useEffect(function()
			return sidebarChangeCounts.answerMembershipChanges(config.configKey, v20)
		end, { config, v20 })

		local v21 = React.useCallback(function()
			v9(config, true, nil, nil, getWebViewReturnCount)
		end, { config, getWebViewReturnCount })
		useOnChange(SignalsReact.useSignalState(getWebViewReturnCount), v21)
	end

	useFinishPageTimerWhenEmpty(config.configKey, v14)

	local v20 = React.useMemo(function()
		return { source = props.source, channel = "communityOverview" }
	end, { props.source })

	if fFlagEnableGroupHeader then
		local v21 = React.useContext(v6)
		assert(v21, "The Overview pane requires its community's page frame")
		local element = React.createElement(v7, {
			configKey = config.configKey,
			scrollingFrameRef = v21.scrollingFrameRef
		})

		local createElement = React.createElement
		local v23 = {
			appPage = appPage.Groups,
			routeName = v12,
			configKey = config.configKey,
			pageTimer = v14,
			includeNavigationHeaderBar = false,
			onCloseActivated = v21.onCloseActivated,
			refresh = function()
				v19()
				v21.retryFailedHeader()
			end,
			disableRootPadding = true,
			contentTag = constants.OVERVIEW_UNDER_HEADER_CONTENT_TAG,
			scrollingFrameRef = v21.scrollingFrameRef,
			clipsDescendantsOverride = false,
			additionalAnalyticsData = v20,
			loadingSlot = React.createElement(v5),
			errorSlot = 0
		}

		local v24 = if state2 then React.createElement(view, {
			tag = "size-full-0 auto-y",
			testId = "GroupOverviewPane.EmptyPage"
		}) else nil
		v23.errorSlot = v24
		local element2 = createElement(sduiPageEntryPoint, v23)

		if fFlagGroupSduiPublishContainerWidth then
			return React.createElement(
				ContainerWidthFrame,
				{ configKey = config.configKey, isAutoHeight = true },
				{ Page = element2, SelectionScroll = element }
			)
		end

		return React.createElement(React.Fragment, nil, {
			Page = element2,
			SelectionScroll = element
		})
	else
		local element = React.createElement(sduiPageEntryPoint, {
			appPage = appPage.Groups,
			routeName = v12,
			configKey = config.configKey,
			pageTimer = v14,
			includeNavigationHeaderBar = props.includeNavigationHeaderBar,
			onCloseActivated = props.onCloseActivated,
			refresh = v19,
			disableRootPadding = true,
			additionalAnalyticsData = v20
		})

		if fFlagGroupSduiPublishContainerWidth then
			return React.createElement(ContainerWidthFrame, {
				configKey = config.configKey
			}, {
				Page = element
			})
		end

		return element
	end
end

local function GroupOverviewPaneEmpty(p2)
	local createElement = React.createElement

	local v15 = if p2.onBackActivated then React.createElement(sduiPageNavigationHeader, {
		contentTag = compositionTags.ContentRegion.Header,
		layoutOrder = 1,
		navButtonType = "back",
		closeCallback = p2.onBackActivated
	}) else nil
	return createElement(view, {
		testId = "GroupOverviewPane.Empty",
		tag = "col size-full"
	}, {
		Header = v15
	})
end

local function GroupOverviewPane(props)
	local navigation = props.navigation
	local v12

	if props.groupId == nil then
		v12 = if navigation then navigation.getParam("groupId", nil) else nil
	else
		v12 = props.groupId
	end

	local v13

	if props.source == nil then
		if navigation then
			v13 = navigation.getParam("source", nil)
		end
	else
		v13 = props.source
	end

	local goBack = if navigation then navigation.goBack else nil

	local v14 = useGroupsWrapperContext()
	local v15 = React.useMemo(function()
		return getGroupSduiPageConfig.getGroupSduiPageConfig("overview", v14.userId, v12)
	end, { v14.userId, v12 })

	local createElement = React.createElement

	local v19 = if v15 then React.createElement(GroupOverviewPaneContent, {
		key = v15.configKey,
		config = v15,
		includeNavigationHeaderBar = navigation ~= nil,
		onCloseActivated = goBack,
		source = v13
	}) else React.createElement(GroupOverviewPaneEmpty, { onBackActivated = goBack })
	return createElement(view, {
		testId = "GroupOverviewPane",
		tag = fFlagEnableGroupHeader and "size-full-0 auto-y" or "size-full clip bg-surface-0"
	}, { Content = v19 })
end

return React.memo(GroupOverviewPane)
