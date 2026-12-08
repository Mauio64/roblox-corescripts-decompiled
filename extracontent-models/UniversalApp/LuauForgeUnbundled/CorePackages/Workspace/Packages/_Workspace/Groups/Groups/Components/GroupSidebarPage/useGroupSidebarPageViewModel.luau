local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local ReactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/ReactUtils")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Navigation")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SignalsReact")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local Display = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Display")
local fFlagEnableGroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupOverviewPane
local fFlagDataHydrationStaleTime = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagDataHydrationStaleTime
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupSidebarSdui
local fFlagEnableGroupHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupHeader
local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")
local useGroupsWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/useGroupsWrapperContext")
local useIsCompactTouch = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useIsCompactTouch")
local useOnChange = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useOnChange")
local useGroupSidebarAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useGroupSidebarAnalytics")
local useGroupSidebarPageAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/useGroupSidebarPageAnalytics")
local GroupSidebarContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/GroupSidebarContext")
local groupSidebarActions = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/groupSidebarActions")
local groupDestinations = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/groupDestinations")
local getGroupTabUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupTabUrl")
local module18 = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")
local getGroupSduiPageConfig = module18.getGroupSduiPageConfig
local getSidebarEntryIdentifier = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getSidebarEntryIdentifier")
local sidebarChangeCounts = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/sidebarChangeCounts")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Localization").Hooks.useLocalization
local TextKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/TextKeys")
local getGroupPostsUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupPostsUrl")
local GroupsRoutes = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/GroupsRoutes")
local getSidebarWidth = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/getSidebarWidth")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Stores/createGroupSidebarState")

local function requestFor(p2, data, groupId)
	if not module18.isValidGroupId(groupId) then
		groupId = nil
	end

	if p2.groupId and data.isVisiting(p2.groupId, false) then
		groupId = p2.groupId
	end

	local inputData = SduiSharedUtilities.getSduiApiStore().getInputData(
		p2.configKey,
		getSidebarEntryIdentifier(p2.configKey, false),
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

	if groupId == nil or groupId == p2.groupId then
		return p2
	end

	local clone = table.clone(p2)
	clone.groupId = groupId
	return clone
end

local computed = Signals.createComputed(function(p2)
	return getSidebarWidth(Display.GetDisplayStore(p2).getViewportSize(p2).X)
end)

local signal = Signals.createSignal(0)

require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupSidebarPage/GroupSidebarPageView")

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

	local v10 = useGroupSidebarAnalytics()
	local v11 = useIsCompactTouch()
	local v12 = SignalsReact.useSignalState(computed)
	local v13 = fFlagEnableGroupOverviewPane and not v11
	local v14 = v13 and "expanded" or "compactTouch"
	local v15 = React.useMemo(function()
		return getGroupSduiPageConfig("sidebar", v5.userId, v5.groupId, v14)
			or getGroupSduiPageConfig("sidebar", v5.userId, nil, v14)
	end, { v5.userId, v5.groupId, v14 })
	assert(v15, "Invalid initial community selection")

	local v16 = React.useMemo(function()
		local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(v15.surfaceKey)
		loadTimer.start("mount")
		return loadTimer
	end, { v15 })
	SduiSharedUtilities.usePageScopeRef(v15.configKey)
	local v17 = SignalsReact.useSignalState(v8.selectedGroupId)
	local v18 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			local sduiApiStore = SduiSharedUtilities.getSduiApiStore()

			sduiApiStore.getData(v15.configKey).data(p2)
			return sduiApiStore.getInputData(v15.configKey, getSidebarEntryIdentifier(v15.configKey, p2), p2)
		end)
	end, { v15 })
	local v19 = SignalsReact.useSignalState(v18)
	local v20 = v19 and v19.selected_group_id
	local v21 = React.useMemo(function()
		local group_ids = {}

		for k, v22 in not (v19 and v19.visiting_groups) and {} or v19.visiting_groups do
			table.insert(group_ids, v22.group_id)
		end

		return group_ids
	end, { v19 })

	local function isListed(p2): boolean
		if p2 == nil then
			return false
		end

		if table.find(v21, p2) then
			return true
		end

		for k, v22 in not v19 and {} or v19.groups do
			if v22.group_id == p2 then
				return true
			end
		end

		return false
	end

	React.useEffect(function()
		v8.setVisitingGroups(v21)
	end, { v8, v21 })

	local ref = React.useRef(nil)

	React.useEffect(function()
		local inputData = SduiSharedUtilities.getSduiApiStore().getInputData(
			v15.configKey,
			getSidebarEntryIdentifier(v15.configKey, false),
			false
		)

		local v22 = v8.selectedGroupId(false)

		if not v22 then
			v22 = if v5.expandedBranch then v5.groupId else inputData and inputData.selected_group_id
		end

		local v23 = requestFor(v15, v8, v22)
		local outdated = sidebarChangeCounts.isOutdated(v15.configKey)
		local flag = false
		local fetchCounted = sidebarChangeCounts.fetchCounted

		local v26 = if fFlagDataHydrationStaleTime then constants.SIDEBAR_STALE_TIME_SEC else nil
		fetchCounted(v23, v16, outdated or not fFlagDataHydrationStaleTime, v26):finally(function()
			flag = true

			if outdated then
				v8.refreshSections()
			end
		end)

		local v27 = ref

		if flag then
			inputData = nil
		end

		v27.current = inputData
	end, { v15, v16, v8, v5.expandedBranch, v5.groupId })

	local v22 = if v5.expandedBranch then v5.groupId else v20
	React.useEffect(function()
		if v19 and v17 and not isListed(v17) then
			if v19 ~= ref.current then
				v8.selectGroup(nil)
			end
		elseif v13 and not v17 and isListed(v22) then
			v8.selectGroup(v22)
		end
	end, { v19, v17, v22, v13, v8 })
	useGroupSidebarPageAnalytics(v19 ~= nil)

	local v23 = React.useCallback(function()
		if v5.navigateTo.previousView then
			v5.navigateTo.previousView()
		else
			v6.goBack()
		end
	end, { v5.navigateTo.previousView, v6 })

	local ref2 = if fFlagEnableGroupHeader then React.useRef(false) else nil

	local useCallback = React.useCallback
	local function fn(p2, p3, p4, p5)
		if not (p2 and isListed(p2)) then
			return
		end

		if p5 then
			v10.categoryClicked(p2, p5)
			v5.navigateTo.webView(getGroupPostsUrl(p2, p5))
		else
			if not p4 then
				v10.communityClicked(p2)
			end

			local formatted = `group:{p2}`

			if not p4 and v8.expanded(false)[formatted] ~= true then
				v8.setExpanded(formatted, true)
			end

			local v24 = if p4 then groupDestinations[p4] else nil

			if v24 then
				v10.sectionClicked(p2, v24.tabKey)

				if v24.webTab or not fFlagEnableGroupSidebarSdui then
					v5.navigateTo.webView(getGroupTabUrl(p2, v24.webTab))
				end
			else
				if fFlagEnableGroupHeader and p2 ~= v5.groupId then
					ref2.current = true
				end

				v8.selectGroup(p2)

				if v11 and fFlagEnableGroupOverviewPane then
					v6.navigate(GroupsRoutes.GroupOverviewPane, {
						groupId = p2,
						source = p3
					})
				elseif not fFlagEnableGroupOverviewPane then
					v5.navigateTo.groupDetails(p2)
				end
			end
		end
	end

	local groupDetails = v5.navigateTo.groupDetails
	local webView = v5.navigateTo.webView
	local v25 = if fFlagEnableGroupHeader then v5.groupId else nil
	local v26 = useCallback(fn, { v8, v11, v6, groupDetails, webView, v25, v19, v10 })

	local v27 = ReactUtils.useEventCallback(v26)
	React.useEffect(function()
		return groupSidebarActions.register(v15.configKey, v27)
	end, { v15.configKey, v27 })

	local v28 = ReactUtils.useEventCallback(v10.exploreClicked)

	local v29 = ReactUtils.useEventCallback(function()
		v10.createClicked()
		v5.navigateTo.createGroup()
	end)
	React.useEffect(function()
		return groupSidebarActions.registerExplore(v15.configKey, v28)
	end, { v15.configKey, v28 })

	local ref3 = React.useRef(nil)
	local v30 = React.useCallback(function()
		local v31 = requestFor(v15, v8, v8.selectedGroupId(false))
		local refresh, v32 = sidebarChangeCounts.fetchRefresh(v31)
		refresh:finally(function()
			v8.refreshSections()

			if v32 then
				task.defer(function()
					local current = ref3.current

					if current and sidebarChangeCounts.isOutdated(v15.configKey) then
						current()
					end
				end)
			end
		end)
	end, { v15, v8 })
	React.useEffect(function()
		ref3.current = v30
		return function()
			ref3.current = nil
		end
	end, { v30 })

	useOnChange(SignalsReact.useSignalState(v5.getReturnCount or signal), v30)

	useOnChange(SignalsReact.useSignalState(sidebarChangeCounts.readMembershipChangeCount), v30)

	if isListed(v17) then
		v20 = v17
	end

	if
		fFlagEnableGroupHeader
		and v20 == nil
		and v19
		and module18.isValidGroupId(v5.groupId)
		and not (v5.expandedBranch or v17)
	then
		v20 = v5.groupId
	end

	local v33 = if fFlagEnableGroupHeader then (ref2.current or v20 ~= v5.groupId or not v5.groupOverviewPaneSource) and "communitySidebar" or v5.groupOverviewPaneSource else nil

	return {
		configKey = v15.configKey,
		pageTimer = v16,
		routeName = v7,
		showOverview = v13,
		isCompactTouch = v11,
		sidebarWidth = v12,
		selectedId = v20,
		enterFrom = v33,
		refresh = v30,
		onClose = v23,
		title = v9.title,
		createLabel = v9.create,
		canCreate = not v19 or v19.can_create_group == nil or v19.can_create_group,
		onCreate = v29
	}
end

return useGroupSidebarPageViewModel
