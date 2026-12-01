local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Navigation")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SignalsReact")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local Display = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Display")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/DataHydration")
local fFlagEnableGroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupOverviewPane
local fFlagDataHydrationStaleTime = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagDataHydrationStaleTime
local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")
local useGroupsWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/useGroupsWrapperContext")
local useIsCompactTouch = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useIsCompactTouch")
local useOnChange = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useOnChange")
local GroupSidebarContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/GroupSidebarContext")
local groupSidebarActions = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/groupSidebarActions")
local groupDestinations = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/groupDestinations")
local getGroupTabUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupTabUrl")
local module16 = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")
local getGroupSduiPageConfig = module16.getGroupSduiPageConfig
local fetchGroupSduiPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/fetchGroupSduiPage")
local getSidebarEntryIdentifier = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getSidebarEntryIdentifier")
local sidebarChangeCounts = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/sidebarChangeCounts")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Localization").Hooks.useLocalization
local TextKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/TextKeys")
local getGroupPostsUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupPostsUrl")
local GroupsRoutes = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/GroupsRoutes")
local getSidebarWidth = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/getSidebarWidth")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Stores/createGroupSidebarState")

local function requestFor(p2, data, ref, current)
	if not module16.isValidGroupId(current) then
		current = nil
	end

	local v5 = if p2.groupId and data.isVisiting(p2.groupId, false) then p2.groupId else current
	local inputData = SduiSharedUtilities.getSduiApiStore().getInputData(
		p2.configKey,
		getSidebarEntryIdentifier(p2.configKey, false),
		false
	)

	if inputData and v5 then
		local initially_expanded_group_id = inputData.initially_expanded_group_id

		if
			initially_expanded_group_id
			and initially_expanded_group_id ~= v5
			and not data.hasEntryExpansion
			and data.expanded(false)[`group:{initially_expanded_group_id}`] == nil
		then
			data.setExpanded(`group:{initially_expanded_group_id}`, true)
		end
	end

	if
		not inputData
		or not current
		or inputData.selected_group_id == current and ref.current ~= current
	then
		current = nil
	end

	ref.current = current

	if v5 == nil or v5 == p2.groupId then
		return p2
	end

	local clone = table.clone(p2)
	clone.groupId = v5
	return clone
end

local computed = Signals.createComputed(function(p2)
	return getSidebarWidth(Display.GetDisplayStore(p2).getViewportSize(p2).X)
end)

local computed2 = Signals.createComputed(function(p2)
	return DataHydration.Group.getGroupInfoStore(p2).membershipChangeCount(p2)
end)

local signal = Signals.createSignal(0)

require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/GroupSidebarPageView")

local function fetchRefresh(p2)
	local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(p2.surfaceKey)
	loadTimer.start("refresh")
	local refresh = fetchGroupSduiPage(p2, loadTimer, true)
	refresh:finally(loadTimer.logRefreshComplete)
	return refresh
end

local function sendCounted(configKey, callback, p2)
	local countForRequest = sidebarChangeCounts.countForRequest(configKey)
	return callback(p2):andThen(function()
		sidebarChangeCounts.markFetched(configKey, countForRequest)
	end, function() end), countForRequest == nil
end

local function useGroupSidebarPageViewModel()
	local v5 = useGroupsWrapperContext()
	local v6 = Navigation.useNavigation()
	local v7 = Navigation.useRouteName()
	local v8 = React.useContext(GroupSidebarContext)
	assert(v8, "Community sidebar requires its page provider")
	local v9 = useLocalization({
		title = TextKeys.HeadingGroups,
		create = TextKeys.ActionCreateGroup
	})

	local v10 = useIsCompactTouch()
	local v11 = SignalsReact.useSignalState(computed)
	local v12 = fFlagEnableGroupOverviewPane and not v10
	local v13 = v12 and "expanded" or "compactTouch"
	local v14 = React.useMemo(function()
		return getGroupSduiPageConfig("sidebar", v5.userId, v5.groupId, v13)
			or getGroupSduiPageConfig("sidebar", v5.userId, nil, v13)
	end, { v5.userId, v5.groupId, v13 })
	assert(v14, "Invalid initial community selection")

	local v15 = React.useMemo(function()
		local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(v14.surfaceKey)
		loadTimer.start("mount")
		return loadTimer
	end, { v14 })
	SduiSharedUtilities.usePageScopeRef(v14.configKey)
	local v16 = SignalsReact.useSignalState(v8.selectedGroupId)
	local v17 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			local sduiApiStore = SduiSharedUtilities.getSduiApiStore()

			sduiApiStore.getData(v14.configKey).data(p2)
			return sduiApiStore.getInputData(v14.configKey, getSidebarEntryIdentifier(v14.configKey, p2), p2)
		end)
	end, { v14 })
	local v18 = SignalsReact.useSignalState(v17)
	local v19 = v18 and v18.selected_group_id
	local v20 = React.useMemo(function()
		local group_ids = {}

		for k, v21 in not (v18 and v18.visiting_groups) and {} or v18.visiting_groups do
			table.insert(group_ids, v21.group_id)
		end

		return group_ids
	end, { v18 })

	local function isListed(p2): boolean
		if p2 == nil then
			return false
		end

		if table.find(v20, p2) then
			return true
		end

		for k, v21 in not v18 and {} or v18.groups do
			if v21.group_id == p2 then
				return true
			end
		end

		return false
	end

	React.useEffect(function()
		v8.setVisitingGroups(v20)
	end, { v8, v20 })

	local ref = React.useRef(nil)

	local ref2 = React.useRef(nil)

	React.useEffect(function()
		local inputData = SduiSharedUtilities.getSduiApiStore().getInputData(
			v14.configKey,
			getSidebarEntryIdentifier(v14.configKey, false),
			false
		)

		local v21 = v8.selectedGroupId(false)

		if not v21 then
			v21 = if v5.expandedBranch then v5.groupId else inputData and inputData.selected_group_id
		end

		local v22 = requestFor(v14, v8, ref, v21)
		local outdated = sidebarChangeCounts.isOutdated(v14.configKey)
		local flag = false
		sendCounted(v14.configKey, function(p2)
			local v26 = if fFlagDataHydrationStaleTime then constants.SIDEBAR_STALE_TIME_SEC else nil
			return fetchGroupSduiPage(p2, v15, outdated or not fFlagDataHydrationStaleTime, v26)
		end, v22):finally(function()
			flag = true

			if outdated then
				v8.refreshSections()
			end
		end)

		local v23 = ref2

		if flag then
			inputData = nil
		end

		v23.current = inputData
	end, { v14, v15, v8, v5.expandedBranch, v5.groupId })

	local v21 = if v5.expandedBranch then v5.groupId else v19
	React.useEffect(function()
		if v18 and v16 and not isListed(v16) then
			if v18 ~= ref2.current then
				v8.selectGroup(nil)
			end
		elseif v12 and not v16 and isListed(v21) then
			v8.selectGroup(v21)
		end
	end, { v18, v16, v21, v12, v8 })

	local v22 = React.useCallback(function()
		if v5.navigateTo.previousView then
			v5.navigateTo.previousView()
		else
			v6.goBack()
		end
	end, { v5.navigateTo.previousView, v6 })

	local v23 = React.useCallback(function(p2, p3, p4, p5)
		if not (p2 and isListed(p2)) then
			return
		end

		if p5 then
			v5.navigateTo.webView(getGroupPostsUrl(p2, p5))
			return
		end

		local formatted = `group:{p2}`

		if not p4 and v8.expanded(false)[formatted] ~= true then
			v8.setExpanded(formatted, true)
		end

		local v24 = if p4 then groupDestinations[p4] else nil

		if v24 then
			v5.navigateTo.webView(getGroupTabUrl(p2, v24.webTab))
			return
		end

		v8.selectGroup(p2)

		if v10 and fFlagEnableGroupOverviewPane then
			v6.navigate(GroupsRoutes.GroupOverviewPane, { groupId = p2, source = p3 })
		elseif not fFlagEnableGroupOverviewPane then
			v5.navigateTo.groupDetails(p2)
		end
	end, { v8, v10, v6, v5.navigateTo.groupDetails, v5.navigateTo.webView, v18 })

	local ref3 = React.useRef(v23)
	React.useEffect(function()
		ref3.current = v23
	end, { v23 })
	React.useEffect(function()
		return groupSidebarActions.register(v14.configKey, function(p2, p3, p4, p5)
			ref3.current(p2, p3, p4, p5)
		end)
	end, { v14.configKey })

	local ref4 = React.useRef(nil)
	local v24 = React.useCallback(function()
		local v25 = requestFor(v14, v8, ref, v8.selectedGroupId(false))
		local v26, v27 = sendCounted(v14.configKey, fetchRefresh, v25)
		v26:finally(function()
			v8.refreshSections()

			if v27 then
				task.defer(function()
					local current = ref4.current

					if current and sidebarChangeCounts.isOutdated(v14.configKey) then
						current()
					end
				end)
			end
		end)
	end, { v14, v8 })
	React.useEffect(function()
		ref4.current = v24
		return function()
			ref4.current = nil
		end
	end, { v24 })

	useOnChange(SignalsReact.useSignalState(v5.getReturnCount or signal), v24)

	useOnChange(SignalsReact.useSignalState(computed2), v24)

	local v27 = if ref.current == nil or ref.current ~= v16 then v19 else nil

	if isListed(v16) then
		v19 = v16
	end

	return {
		configKey = v14.configKey,
		pageTimer = v15,
		routeName = v7,
		showOverview = v12,
		isCompactTouch = v10,
		sidebarWidth = v11,
		selectedId = v19,
		isOverviewEmbedded = v19 ~= nil and v19 == v27,
		refresh = v24,
		onClose = v22,
		title = v9.title,
		createLabel = v9.create,
		canCreate = not v18 or v18.can_create_group == nil or v18.can_create_group,
		onCreate = v5.navigateTo.createGroup
	}
end

return useGroupSidebarPageViewModel
