local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local React = require(parent.React)
local Navigation = require(parent.Navigation)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local Display = require(parent.Display)
local DataHydration = require(parent.DataHydration)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane
local SharedFlags2 = require(parent.SharedFlags)
local FFlagDataHydrationStaleTime = SharedFlags2.FFlagDataHydrationStaleTime
local constants = require(Groups.Common.constants)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useIsCompactTouch = require(Groups.Hooks.useIsCompactTouch)
local useOnChange = require(Groups.Hooks.useOnChange)
local GroupSidebarContext = require(Groups.Contexts.GroupSidebarContext)
local groupSidebarActions = require(Groups.Navigation.groupSidebarActions)
local groupDestinations = require(Groups.Navigation.groupDestinations)
local getGroupTabUrl = require(Groups.Common.getGroupTabUrl)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local getGroupSduiPageConfig2 = getGroupSduiPageConfig.getGroupSduiPageConfig
local fetchGroupSduiPage = require(Groups.Common.fetchGroupSduiPage)
local getSidebarEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local TextKeys = require(Groups.Common.TextKeys)
local getGroupPostsUrl = require(Groups.Common.getGroupPostsUrl)
local GroupsRoutes = require(Groups.Navigation.GroupsRoutes)
local getSidebarWidth = require(script.Parent.getSidebarWidth)
require(Groups.Stores.createGroupSidebarState)

local function requestFor(p, data, ref, current: string?)
	if not getGroupSduiPageConfig.isValidGroupId(current) then
		current = nil
	end

	local groupId

	if p.groupId and data.isVisiting(p.groupId, false) then
		groupId = p.groupId
	else
		groupId = current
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

	if not inputData or not current or inputData.selected_group_id == current and ref.current ~= current then
		current = nil
	end

	ref.current = current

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

local computed2 = Signals.createComputed(function(p)
	return DataHydration.Group.getGroupInfoStore(p).membershipChangeCount(p)
end)

local signal = Signals.createSignal(0)

require(script.Parent.GroupSidebarPageView)

local function fetchRefresh(p)
	local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(p.surfaceKey)
	loadTimer.start("refresh")
	local refresh = fetchGroupSduiPage(p, loadTimer, true)
	refresh:finally(loadTimer.logRefreshComplete)
	return refresh
end

local function sendCounted(configKey: string, callback, p)
	local countForRequest = sidebarChangeCounts.countForRequest(configKey)
	return callback(p):andThen(function()
		sidebarChangeCounts.markFetched(configKey, countForRequest)
	end, function() end), countForRequest == nil
end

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

	local isCompactTouch = useIsCompactTouch()
	local sidebarWidth = SignalsReact.useSignalState(computed)
	local showOverview = FFlagEnableGroupOverviewPane and not isCompactTouch
	local v5 = showOverview and "expanded" or "compactTouch"
	local v6 = React.useMemo(function()
		return getGroupSduiPageConfig2("sidebar", v.userId, v.groupId, v5)
			or getGroupSduiPageConfig2("sidebar", v.userId, nil, v5)
	end, { v.userId, v.groupId, v5 })
	assert(v6, "Invalid initial community selection")

	local pageTimer = React.useMemo(function()
		local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(v6.surfaceKey)
		loadTimer.start("mount")
		return loadTimer
	end, { v6 })
	SduiSharedUtilities.usePageScopeRef(v6.configKey)
	local v7 = SignalsReact.useSignalState(v3.selectedGroupId)
	local v8 = React.useMemo(function()
		return Signals.createComputed(function(p)
			local sduiApiStore = SduiSharedUtilities.getSduiApiStore()

			sduiApiStore.getData(v6.configKey).data(p)
			return sduiApiStore.getInputData(v6.configKey, getSidebarEntryIdentifier(v6.configKey, p), p)
		end)
	end, { v6 })
	local v9 = SignalsReact.useSignalState(v8)
	local selectedId = v9 and v9.selected_group_id
	local v10 = React.useMemo(function()
		local group_ids = {}

		for _, v10 in not (v9 and v9.visiting_groups) and {} or v9.visiting_groups do
			table.insert(group_ids, v10.group_id)
		end

		return group_ids
	end, { v9 })

	local function isListed(p: string?): boolean
		if p == nil then
			return false
		end

		if table.find(v10, p) then
			return true
		end

		for _, v11 in not v9 and {} or v9.groups do
			if v11.group_id == p then
				return true
			end
		end

		return false
	end

	React.useEffect(function()
		v3.setVisitingGroups(v10)
	end, { v3, v10 })

	local ref = React.useRef(nil)

	local ref2 = React.useRef(nil)

	React.useEffect(function()
		local inputData = SduiSharedUtilities.getSduiApiStore().getInputData(
			v6.configKey,
			getSidebarEntryIdentifier(v6.configKey, false),
			false
		)

		local v11 = v3.selectedGroupId(false)

		if not v11 then
			if v.expandedBranch then
				v11 = v.groupId
			else
				v11 = inputData and inputData.selected_group_id
			end
		end

		local v12 = requestFor(v6, v3, ref, v11)
		local outdated = sidebarChangeCounts.isOutdated(v6.configKey)
		local flag = false
		sendCounted(v6.configKey, function(p)
			local v13

			if FFlagDataHydrationStaleTime then
				v13 = constants.SIDEBAR_STALE_TIME_SEC
			end

			return fetchGroupSduiPage(p, pageTimer, outdated or not FFlagDataHydrationStaleTime, v13)
		end, v12):finally(function()
			flag = true

			if outdated then
				v3.refreshSections()
			end
		end)

		if flag then
			inputData = nil
		end

		ref2.current = inputData
	end, { v6, pageTimer, v3, v.expandedBranch, v.groupId })
	local v11

	if v.expandedBranch then
		v11 = v.groupId
	else
		v11 = selectedId
	end

	React.useEffect(function()
		if v9 and v7 and not isListed(v7) then
			if v9 ~= ref2.current then
				v3.selectGroup(nil)
			end
		elseif showOverview and not v7 and isListed(v11) then
			v3.selectGroup(v11)
		end
	end, { v9, v7, v11, showOverview, v3 })

	local onClose = React.useCallback(function()
		if v.navigateTo.previousView then
			v.navigateTo.previousView()
		else
			v2.goBack()
		end
	end, { v.navigateTo.previousView, v2 })

	local current2 = React.useCallback(function(groupId: string?, source: string?, p: string?, p2: string?)
		if not (groupId and isListed(groupId)) then
			return
		end

		if p2 then
			v.navigateTo.webView(getGroupPostsUrl(groupId, p2))
			return
		end

		local formatted = `group:{groupId}`

		if not p and v3.expanded(false)[formatted] ~= true then
			v3.setExpanded(formatted, true)
		end

		local v12

		if p then
			v12 = groupDestinations[p]
		end

		if v12 then
			v.navigateTo.webView(getGroupTabUrl(groupId, v12.webTab))
			return
		end

		v3.selectGroup(groupId)

		if isCompactTouch and FFlagEnableGroupOverviewPane then
			v2.navigate(GroupsRoutes.GroupOverviewPane, { groupId = groupId, source = source })
		elseif not FFlagEnableGroupOverviewPane then
			v.navigateTo.groupDetails(groupId)
		end
	end, { v3, isCompactTouch, v2, v.navigateTo.groupDetails, v.navigateTo.webView, v9 })

	local ref3 = React.useRef(current2)
	React.useEffect(function()
		ref3.current = current2
	end, { current2 })
	React.useEffect(function()
		return groupSidebarActions.register(v6.configKey, function(p, p2, p3, p4)
			ref3.current(p, p2, p3, p4)
		end)
	end, { v6.configKey })

	local ref4 = React.useRef(nil)
	local v12 = React.useCallback(function()
		local v12 = requestFor(v6, v3, ref, v3.selectedGroupId(false))
		local v13, v14 = sendCounted(v6.configKey, fetchRefresh, v12)
		v13:finally(function()
			v3.refreshSections()

			if v14 then
				task.defer(function()
					local current = ref4.current

					if current and sidebarChangeCounts.isOutdated(v6.configKey) then
						current()
					end
				end)
			end
		end)
	end, { v6, v3 })
	React.useEffect(function()
		ref4.current = v12
		return function()
			ref4.current = nil
		end
	end, { v12 })

	useOnChange(SignalsReact.useSignalState(v.getReturnCount or signal), v12)

	useOnChange(SignalsReact.useSignalState(computed2), v12)
	local v13

	if ref.current == nil or ref.current ~= v7 then
		v13 = selectedId
	end

	if isListed(v7) then
		selectedId = v7
	end

	return {
		configKey = v6.configKey,
		pageTimer = pageTimer,
		routeName = routeName,
		showOverview = showOverview,
		isCompactTouch = isCompactTouch,
		sidebarWidth = sidebarWidth,
		selectedId = selectedId,
		isOverviewEmbedded = selectedId ~= nil and selectedId == v13,
		refresh = v12,
		onClose = onClose,
		title = v4.title,
		createLabel = v4.create,
		canCreate = not v9 or v9.can_create_group == nil or v9.can_create_group,
		onCreate = v.navigateTo.createGroup
	}
end

return useGroupSidebarPageViewModel
