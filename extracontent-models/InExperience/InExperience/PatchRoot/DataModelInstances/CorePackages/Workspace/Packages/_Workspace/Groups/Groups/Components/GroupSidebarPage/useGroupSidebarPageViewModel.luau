local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local React = require(parent.React)
local ReactUtils = require(parent.ReactUtils)
local Navigation = require(parent.Navigation)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local Display = require(parent.Display)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane
local SharedFlags2 = require(parent.SharedFlags)
local FFlagDataHydrationStaleTime = SharedFlags2.FFlagDataHydrationStaleTime
local SharedFlags3 = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags3.FFlagEnableGroupSidebarSdui
local SharedFlags4 = require(parent.SharedFlags)
local FFlagEnableGroupHeader = SharedFlags4.FFlagEnableGroupHeader
local constants = require(Groups.Common.constants)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useIsCompactTouch = require(Groups.Hooks.useIsCompactTouch)
local useOnChange = require(Groups.Hooks.useOnChange)
local useGroupSidebarAnalytics = require(Groups.Hooks.useGroupSidebarAnalytics)
local useGroupSidebarPageAnalytics = require(script.Parent.useGroupSidebarPageAnalytics)
local GroupSidebarContext = require(Groups.Contexts.GroupSidebarContext)
local groupSidebarActions = require(Groups.Navigation.groupSidebarActions)
local groupDestinations = require(Groups.Navigation.groupDestinations)
local getGroupTabUrl = require(Groups.Common.getGroupTabUrl)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local getGroupSduiPageConfig2 = getGroupSduiPageConfig.getGroupSduiPageConfig
local getSidebarEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local TextKeys = require(Groups.Common.TextKeys)
local getGroupPostsUrl = require(Groups.Common.getGroupPostsUrl)
local GroupsRoutes = require(Groups.Navigation.GroupsRoutes)
local getSidebarWidth = require(script.Parent.getSidebarWidth)
require(Groups.Stores.createGroupSidebarState)

local function requestFor(p, data, groupId: string?)
	if not getGroupSduiPageConfig.isValidGroupId(groupId) then
		groupId = nil
	end

	if p.groupId and data.isVisiting(p.groupId, false) then
		groupId = p.groupId
	end

	local inputData = SduiSharedUtilities.getSduiApiStore().getInputData(
		p.configKey,
		getSidebarEntryIdentifier(p.configKey, false),
		false
	)

	if inputData and groupId then
		local initially_expanded_group_id = inputData.initially_expanded_group_id

		if
			initially_expanded_group_id
			and initially_expanded_group_id ~= groupId
			and not data.hasEntryExpansion
			and data.expanded(false)[`group:{initially_expanded_group_id}`] == nil
		then
			data.setExpanded(`group:{initially_expanded_group_id}`, true)
		end
	end

	if groupId == nil or groupId == p.groupId then
		return p
	end

	local clone = table.clone(p)
	clone.groupId = groupId
	return clone
end

local computed = Signals.createComputed(function(p)
	return getSidebarWidth(Display.GetDisplayStore(p).getViewportSize(p).X)
end)

local signal = Signals.createSignal(0)

require(script.Parent.GroupSidebarPageView)

local function useGroupSidebarPageViewModel()
	local v = useGroupsWrapperContext()
	local v2 = Navigation.useNavigation()
	local routeName = Navigation.useRouteName()
	local v3 = React.useContext(GroupSidebarContext)
	assert(v3, "Community sidebar requires its page provider")
	local v4 = useLocalization({
		title = TextKeys.HeadingGroups,
		create = TextKeys.ActionCreateGroup
	})

	local v5 = useGroupSidebarAnalytics()
	local isCompactTouch = useIsCompactTouch()
	local sidebarWidth = SignalsReact.useSignalState(computed)
	local showOverview = FFlagEnableGroupOverviewPane and not isCompactTouch
	local v6 = showOverview and "expanded" or "compactTouch"
	local v7 = React.useMemo(function()
		return getGroupSduiPageConfig2("sidebar", v.userId, v.groupId, v6)
			or getGroupSduiPageConfig2("sidebar", v.userId, nil, v6)
	end, { v.userId, v.groupId, v6 })
	assert(v7, "Invalid initial community selection")

	local pageTimer = React.useMemo(function()
		local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(v7.surfaceKey)
		loadTimer.start("mount")
		return loadTimer
	end, { v7 })
	SduiSharedUtilities.usePageScopeRef(v7.configKey)
	local v8 = SignalsReact.useSignalState(v3.selectedGroupId)
	local v9 = React.useMemo(function()
		return Signals.createComputed(function(p)
			local sduiApiStore = SduiSharedUtilities.getSduiApiStore()

			sduiApiStore.getData(v7.configKey).data(p)
			return sduiApiStore.getInputData(v7.configKey, getSidebarEntryIdentifier(v7.configKey, p), p)
		end)
	end, { v7 })
	local v10 = SignalsReact.useSignalState(v9)
	local selectedId = v10 and v10.selected_group_id
	local v11 = React.useMemo(function()
		local group_ids = {}

		for _, v11 in not (v10 and v10.visiting_groups) and {} or v10.visiting_groups do
			table.insert(group_ids, v11.group_id)
		end

		return group_ids
	end, { v10 })

	local function isListed(p: string?): boolean
		if p == nil then
			return false
		end

		if table.find(v11, p) then
			return true
		end

		for _, v12 in not v10 and {} or v10.groups do
			if v12.group_id == p then
				return true
			end
		end

		return false
	end

	React.useEffect(function()
		v3.setVisitingGroups(v11)
	end, { v3, v11 })

	local ref = React.useRef(nil)

	React.useEffect(function()
		local inputData = SduiSharedUtilities.getSduiApiStore().getInputData(
			v7.configKey,
			getSidebarEntryIdentifier(v7.configKey, false),
			false
		)

		local v12 = v3.selectedGroupId(false)

		if not v12 then
			if v.expandedBranch then
				v12 = v.groupId
			else
				v12 = inputData and inputData.selected_group_id
			end
		end

		local v13 = requestFor(v7, v3, v12)
		local outdated = sidebarChangeCounts.isOutdated(v7.configKey)
		local flag = false
		local fetchCounted = sidebarChangeCounts.fetchCounted
		local v14

		if FFlagDataHydrationStaleTime then
			v14 = constants.SIDEBAR_STALE_TIME_SEC
		end

		fetchCounted(v13, pageTimer, outdated or not FFlagDataHydrationStaleTime, v14):finally(function()
			flag = true

			if outdated then
				v3.refreshSections()
			end
		end)

		if flag then
			inputData = nil
		end

		ref.current = inputData
	end, { v7, pageTimer, v3, v.expandedBranch, v.groupId })
	local v12

	if v.expandedBranch then
		v12 = v.groupId
	else
		v12 = selectedId
	end

	React.useEffect(function()
		if v10 and v8 and not isListed(v8) then
			if v10 ~= ref.current then
				v3.selectGroup(nil)
			end
		elseif showOverview and not v8 and isListed(v12) then
			v3.selectGroup(v12)
		end
	end, { v10, v8, v12, showOverview, v3 })
	useGroupSidebarPageAnalytics(v10 ~= nil)

	local onClose = React.useCallback(function()
		if v.navigateTo.previousView then
			v.navigateTo.previousView()
		else
			v2.goBack()
		end
	end, { v.navigateTo.previousView, v2 })
	local ref2

	if FFlagEnableGroupHeader then
		ref2 = React.useRef(false)
	else
		ref2 = nil
	end

	local useCallback = React.useCallback
	local function fn(groupId: string?, source: string?, p: string?, p2: string?)
		if not (groupId and isListed(groupId)) then
			return
		end

		if p2 then
			v5.categoryClicked(groupId, p2)
			v.navigateTo.webView(getGroupPostsUrl(groupId, p2))
		else
			if not p then
				v5.communityClicked(groupId)
			end

			local formatted = `group:{groupId}`

			if not p and v3.expanded(false)[formatted] ~= true then
				v3.setExpanded(formatted, true)
			end

			local v13

			if p then
				v13 = groupDestinations[p]
			end

			if v13 then
				v5.sectionClicked(groupId, v13.tabKey)

				if v13.webTab or not FFlagEnableGroupSidebarSdui then
					v.navigateTo.webView(getGroupTabUrl(groupId, v13.webTab))
				end
			else
				if FFlagEnableGroupHeader and groupId ~= v.groupId then
					ref2.current = true
				end

				v3.selectGroup(groupId)

				if isCompactTouch and FFlagEnableGroupOverviewPane then
					v2.navigate(GroupsRoutes.GroupOverviewPane, {
						groupId = groupId,
						source = source
					})
				elseif not FFlagEnableGroupOverviewPane then
					v.navigateTo.groupDetails(groupId)
				end
			end
		end
	end

	local groupDetails = v.navigateTo.groupDetails
	local webView = v.navigateTo.webView
	local v13

	if FFlagEnableGroupHeader then
		v13 = v.groupId
	end

	local v14 = useCallback(fn, { v3, isCompactTouch, v2, groupDetails, webView, v13, v10, v5 })

	local v15 = ReactUtils.useEventCallback(v14)
	React.useEffect(function()
		return groupSidebarActions.register(v7.configKey, v15)
	end, { v7.configKey, v15 })

	local v16 = ReactUtils.useEventCallback(v5.exploreClicked)

	local onCreate = ReactUtils.useEventCallback(function()
		v5.createClicked()
		v.navigateTo.createGroup()
	end)
	React.useEffect(function()
		return groupSidebarActions.registerExplore(v7.configKey, v16)
	end, { v7.configKey, v16 })

	local ref3 = React.useRef(nil)
	local v17 = React.useCallback(function()
		local v17 = requestFor(v7, v3, v3.selectedGroupId(false))
		local refresh, v18 = sidebarChangeCounts.fetchRefresh(v17)
		refresh:finally(function()
			v3.refreshSections()

			if v18 then
				task.defer(function()
					local current = ref3.current

					if current and sidebarChangeCounts.isOutdated(v7.configKey) then
						current()
					end
				end)
			end
		end)
	end, { v7, v3 })
	React.useEffect(function()
		ref3.current = v17
		return function()
			ref3.current = nil
		end
	end, { v17 })

	useOnChange(SignalsReact.useSignalState(v.getReturnCount or signal), v17)

	useOnChange(SignalsReact.useSignalState(sidebarChangeCounts.readMembershipChangeCount), v17)

	if isListed(v8) then
		selectedId = v8
	end

	if
		FFlagEnableGroupHeader
		and selectedId == nil
		and v10
		and getGroupSduiPageConfig.isValidGroupId(v.groupId)
		and not (v.expandedBranch or v8)
	then
		selectedId = v.groupId
	end

	local enterFrom

	if FFlagEnableGroupHeader then
		enterFrom = (ref2.current or selectedId ~= v.groupId or not v.groupOverviewPaneSource) and "communitySidebar"
			or v.groupOverviewPaneSource
	end

	return {
		configKey = v7.configKey,
		pageTimer = pageTimer,
		routeName = routeName,
		showOverview = showOverview,
		isCompactTouch = isCompactTouch,
		sidebarWidth = sidebarWidth,
		selectedId = selectedId,
		enterFrom = enterFrom,
		refresh = v17,
		onClose = onClose,
		title = v4.title,
		createLabel = v4.create,
		canCreate = not v10 or v10.can_create_group == nil or v10.can_create_group,
		onCreate = onCreate
	}
end

return useGroupSidebarPageViewModel
