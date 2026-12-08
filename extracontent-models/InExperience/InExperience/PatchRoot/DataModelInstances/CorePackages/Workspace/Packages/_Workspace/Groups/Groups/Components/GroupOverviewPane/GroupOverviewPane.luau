local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local AppComposition = require(parent.AppComposition)
local CompositionTags = AppComposition.CompositionTags
local Foundation = require(parent.Foundation)
local Navigation = require(parent.Navigation)
local React = require(parent.React)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupHeader = SharedFlags.FFlagEnableGroupHeader
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableGroupOverviewPane = SharedFlags2.FFlagEnableGroupOverviewPane
local SharedFlags3 = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags3.FFlagEnableGroupSidebarSdui
local constants = require(Groups.Common.constants)

local SharedFlags4 = require(parent.SharedFlags)
local FFlagGroupSduiPublishContainerWidth = SharedFlags4.FFlagGroupSduiPublishContainerWidth
local GroupPageContentLoading

if FFlagEnableGroupHeader then
	GroupPageContentLoading = require(Groups.Components.GroupPageFrame.GroupPageContentLoading)
else
	GroupPageContentLoading = nil
end

local GroupPageFrameContext

if FFlagEnableGroupHeader then
	GroupPageFrameContext = require(Groups.Contexts.GroupPageFrameContext)
else
	GroupPageFrameContext = nil
end

local GroupPageFrameSelectionScroll

if FFlagEnableGroupHeader then
	GroupPageFrameSelectionScroll = require(Groups.Components.GroupPageFrame.GroupPageFrameSelectionScroll)
else
	GroupPageFrameSelectionScroll = nil
end

local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local fetchGroupSduiPage = require(Groups.Common.fetchGroupSduiPage)
local registerOverviewPaneActions = require(Groups.Common.registerOverviewPaneActions)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)

local v = FFlagEnableGroupOverviewPane and FFlagEnableGroupSidebarSdui
local refreshSduiPage

if v then
	refreshSduiPage = require(Groups.Common.refreshSduiPage)
else
	refreshSduiPage = nil
end

local fetchSduiPageOnMount

if v then
	fetchSduiPageOnMount = require(Groups.Common.fetchSduiPageOnMount)
else
	fetchSduiPageOnMount = nil
end

local DataHydration = require(parent.DataHydration)
local DataStatus = DataHydration.DataHydrationTypes.DataStatus
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local useOnChange = require(Groups.Hooks.useOnChange)
local v2

if v then
	v2 = Signals.createSignal(0)
else
	v2 = nil
end

local View = Foundation.View
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiPageNavigationHeader = SduiSharedUtilities.SduiPageNavigationHeader
local SduiPageAnalytics = SduiSharedUtilities.SduiPageAnalytics
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local UiStatus = SduiSharedUtilities.UiStatus
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local usePublishContainerWidth = SduiSharedUtilities.usePublishContainerWidth
local useUiStatus = SduiSharedUtilities.useUiStatus

local function createPageTimer(config, page: string)
	local loadTimerWithSurfaceLoadTime = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
		config.configKey,
		{
			eventName = "GroupOverviewPane_SurfaceLoadTime",
			metadata = { page = page }
		},
		function(p)
			local clone = table.clone(p)
			clone.pageKey = config.surfaceKey
			SduiPageAnalytics.sendLoadTimerEvent(clone)
		end
	)
	loadTimerWithSurfaceLoadTime.start(page)
	return loadTimerWithSurfaceLoadTime
end

local function useFinishPageTimerWhenEmpty(configKey: string, p)
	local v3 = useUiStatus(configKey)
	local v4 = useComponentConfig(configKey, nil) ~= nil
	local v5

	if v3 == UiStatus.Resolved then
		v5 = not v4
	else
		v5 = false
	end

	React.useEffect(function()
		if v5 then
			p.logComponentReady()
		end
	end, { p, v5 })
end

local function ContainerWidthFrame(props)
	local ref = usePublishContainerWidth(props.configKey)
	local createElement = React.createElement
	local size

	if FFlagEnableGroupHeader and props.isAutoHeight then
		size = UDim2.fromScale(1, 0)
	else
		size = UDim2.fromScale(1, 1)
	end

	local automaticSize

	if FFlagEnableGroupHeader and props.isAutoHeight then
		automaticSize = Enum.AutomaticSize.Y
	end

	return createElement("Frame", {
		Size = size,
		AutomaticSize = automaticSize,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ref = ref
	}, props.children)
end

local function GroupOverviewPaneContent(props)
	local config = props.config
	local routeName = Navigation.useRouteName()
	usePageScopeRef(config.configKey)
	local v3 = React.useMemo(function()
		return createPageTimer(config, "mount")
	end, { config })

	local state, setState = React.useState(nil)
	local pageTimer2 = state or v3
	local getWebViewReturnCount

	if v then
		getWebViewReturnCount = useGroupsWrapperContext().getWebViewReturnCount or v2
	else
		getWebViewReturnCount = nil
	end

	local useEffect = React.useEffect
	local function fn()
		registerOverviewPaneActions()

		if v then
			fetchSduiPageOnMount(config, v3, constants.OVERVIEW_STALE_TIME_SEC, getWebViewReturnCount)
		else
			fetchGroupSduiPage(config, v3, nil, constants.OVERVIEW_STALE_TIME_SEC)
		end
	end

	local v4

	if v then
		v4 = getWebViewReturnCount
	end

	useEffect(fn, { config, v3, v4 })

	local useCallback = React.useCallback
	local function fn2()
		local pageTimer = createPageTimer(config, "refresh")
		setState(pageTimer)

		if v then
			sidebarChangeCounts.fetchCounted(config, pageTimer, true, nil, getWebViewReturnCount)
		else
			fetchGroupSduiPage(config, pageTimer, true)
		end
	end

	local v5

	if v then
		v5 = getWebViewReturnCount
	end

	local refresh = useCallback(fn2, { config, v5 })
	local state2

	if FFlagEnableGroupHeader then
		local setState2
		state2, setState2 = React.useState(false)

		React.useEffect(function()
			local data = SduiSharedUtilities.getSduiApiStore().getData(config.configKey)

			local v6 = false
			return Signals.createEffect(function(p)
				local status = data.status(p)

				if status == DataStatus.Ready then
					local data2 = data.data(p)
					v6 = type(data2) ~= "table" or next(data2) == nil
				end

				setState2(status == DataStatus.Failed and v6)
			end)
		end, { config })
	else
		state2 = false
	end

	if v then
		local v6 = React.useCallback(function()
			return refreshSduiPage(config, false, nil, nil, getWebViewReturnCount)
		end, { config, getWebViewReturnCount })
		React.useEffect(function()
			return sidebarChangeCounts.answerMembershipChanges(config.configKey, v6)
		end, { config, v6 })

		local v7 = React.useCallback(function()
			refreshSduiPage(config, true, nil, nil, getWebViewReturnCount)
		end, { config, getWebViewReturnCount })
		useOnChange(SignalsReact.useSignalState(getWebViewReturnCount), v7)
	end

	useFinishPageTimerWhenEmpty(config.configKey, pageTimer2)

	local additionalAnalyticsData = React.useMemo(function()
		return { source = props.source, channel = "communityOverview" }
	end, { props.source })

	if FFlagEnableGroupHeader then
		local v6 = React.useContext(GroupPageFrameContext)
		assert(v6, "The Overview pane requires its community's page frame")
		local element = React.createElement(GroupPageFrameSelectionScroll, {
			configKey = config.configKey,
			scrollingFrameRef = v6.scrollingFrameRef
		})

		local createElement = React.createElement
		local v7 = {
			appPage = AppPage.Groups,
			routeName = routeName,
			configKey = config.configKey,
			pageTimer = pageTimer2,
			includeNavigationHeaderBar = false,
			onCloseActivated = v6.onCloseActivated,
			refresh = function()
				refresh()
				v6.retryFailedHeader()
			end,
			disableRootPadding = true,
			contentTag = constants.OVERVIEW_UNDER_HEADER_CONTENT_TAG,
			scrollingFrameRef = v6.scrollingFrameRef,
			clipsDescendantsOverride = false,
			additionalAnalyticsData = additionalAnalyticsData,
			loadingSlot = React.createElement(GroupPageContentLoading),
			errorSlot = 0
		}
		local errorSlot

		if state2 then
			errorSlot = React.createElement(View, {
				tag = "size-full-0 auto-y",
				testId = "GroupOverviewPane.EmptyPage"
			})
		end

		v7.errorSlot = errorSlot
		local element2 = createElement(SduiPageEntryPoint, v7)

		if FFlagGroupSduiPublishContainerWidth then
			return React.createElement(ContainerWidthFrame, {
				configKey = config.configKey,
				isAutoHeight = true
			}, {
				Page = element2,
				SelectionScroll = element
			})
		end

		return React.createElement(React.Fragment, nil, {
			Page = element2,
			SelectionScroll = element
		})
	else
		local element = React.createElement(SduiPageEntryPoint, {
			appPage = AppPage.Groups,
			routeName = routeName,
			configKey = config.configKey,
			pageTimer = pageTimer2,
			includeNavigationHeaderBar = props.includeNavigationHeaderBar,
			onCloseActivated = props.onCloseActivated,
			refresh = refresh,
			disableRootPadding = true,
			additionalAnalyticsData = additionalAnalyticsData
		})

		if FFlagGroupSduiPublishContainerWidth then
			return React.createElement(ContainerWidthFrame, { configKey = config.configKey }, {
				Page = element
			})
		end

		return element
	end
end

local function GroupOverviewPaneEmpty(p)
	local createElement = React.createElement
	local header

	if p.onBackActivated then
		header = React.createElement(SduiPageNavigationHeader, {
			contentTag = CompositionTags.ContentRegion.Header,
			layoutOrder = 1,
			navButtonType = "back",
			closeCallback = p.onBackActivated
		})
	end

	return createElement(View, { testId = "GroupOverviewPane.Empty", tag = "col size-full" }, {
		Header = header
	})
end

local function GroupOverviewPane(props)
	local navigation = props.navigation
	local v3

	if props.groupId == nil then
		if navigation then
			v3 = navigation.getParam("groupId", nil)
		else
			v3 = nil
		end
	else
		v3 = props.groupId
	end

	local source

	if props.source == nil then
		if navigation then
			source = navigation.getParam("source", nil)
		end
	else
		source = props.source
	end

	local goBack

	if navigation then
		goBack = navigation.goBack
	end

	local v4 = useGroupsWrapperContext()
	local config = React.useMemo(function()
		return getGroupSduiPageConfig.getGroupSduiPageConfig("overview", v4.userId, v3)
	end, { v4.userId, v3 })

	local createElement = React.createElement
	local content

	if config then
		content = React.createElement(GroupOverviewPaneContent, {
			key = config.configKey,
			config = config,
			includeNavigationHeaderBar = navigation ~= nil,
			onCloseActivated = goBack,
			source = source
		})
	else
		content = React.createElement(GroupOverviewPaneEmpty, { onBackActivated = goBack })
	end

	return createElement(View, {
		testId = "GroupOverviewPane",
		tag = FFlagEnableGroupHeader and "size-full-0 auto-y" or "size-full clip bg-surface-0"
	}, { Content = content })
end

return React.memo(GroupOverviewPane)
