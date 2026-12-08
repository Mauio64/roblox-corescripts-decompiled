local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local DataHydration = require(parent.DataHydration)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Navigation = require(parent.Navigation)
local Promise = require(parent.Promise)
local React = require(parent.React)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local Signals = require(parent.Signals)
local SharedFlags = require(parent.SharedFlags)
local FFlagDataHydrationStaleTime = SharedFlags.FFlagDataHydrationStaleTime
local SharedFlags2 = require(parent.SharedFlags)
local FFlagGroupCommunitySessionTelemetry = SharedFlags2.FFlagGroupCommunitySessionTelemetry

local constants = require(Groups.Common.constants)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local refreshSduiPage = require(Groups.Common.refreshSduiPage)
local fetchSduiPageOnMount = require(Groups.Common.fetchSduiPageOnMount)
require(Groups.Common.Types)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
require(script.Parent.GroupPageFrameView)
local useCommunitySession

if FFlagGroupCommunitySessionTelemetry then
	useCommunitySession = require(Groups.Hooks.useCommunitySession)
else
	useCommunitySession = nil
end

local function useGroupPageFrameViewModel(data)
	local v = useGroupsWrapperContext()
	local v2 = React.useMemo(function()
		return getGroupSduiPageConfig.getGroupSduiPageConfig("header", v.userId, data.groupId)
	end, { v.userId, data.groupId })

	local headerLoadTimer = React.useMemo(function()
		if not v2 then
			return nil
		end

		local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(v2.surfaceKey)
		loadTimer.start("mount")
		return loadTimer
	end, { v2 })

	React.useEffect(function()
		if not (v2 and headerLoadTimer) then
			return
		end

		if FFlagDataHydrationStaleTime then
			fetchSduiPageOnMount(v2, headerLoadTimer, constants.HEADER_STALE_TIME_SEC)
		else
			refreshSduiPage(v2, false, headerLoadTimer)
		end
	end, { v2, headerLoadTimer })

	local refreshHeader = React.useCallback(function()
		if v2 then
			return refreshSduiPage(v2, true)
		end

		return Promise.resolve()
	end, { v2 })

	React.useEffect(function()
		if v2 then
			return sidebarChangeCounts.answerMembershipChanges(v2.configKey, refreshHeader)
		end

		return nil
	end, { v2, refreshHeader })

	local waitForMembershipRefresh = React.useCallback(function(p: number)
		if v2 then
			return sidebarChangeCounts.waitForMembershipRefresh(v2.configKey, p, refreshHeader)
		end

		return Promise.resolve()
	end, { v2, refreshHeader })

	local getReturnCount = v.getReturnCount
	React.useEffect(function()
		if not getReturnCount then
			return nil
		end

		local v3 = getReturnCount(false)
		return Signals.createEffect(function(p)
			local returnCount = getReturnCount(p)

			if returnCount ~= v3 then
				v3 = returnCount
				refreshHeader()
			end
		end)
	end, { getReturnCount, refreshHeader })

	local retryFailedHeader = React.useCallback(function()
		if
			v2
			and SduiSharedUtilities.getSduiApiStore().getData(v2.configKey).status(false) == DataHydration.DataStatus.Failed
		then
			refreshHeader()
		end
	end, { v2, refreshHeader })

	if FFlagGroupCommunitySessionTelemetry then
		local groupId

		if data.locationTab == constants.OVERVIEW_LOCATION_TAB then
			groupId = data.groupId
		end

		useCommunitySession({ groupId = groupId, source = data.enterFrom })
	end

	local ref = React.useRef(nil)
	local frameContext = React.useMemo(function()
		return {
			scrollingFrameRef = ref,
			retryFailedHeader = retryFailedHeader,
			onCloseActivated = data.onCloseActivated,
			enterFrom = data.enterFrom,
			locationTab = data.locationTab,
			refreshHeader = refreshHeader,
			waitForMembershipRefresh = waitForMembershipRefresh
		}
	end, {
		data.enterFrom,
		data.locationTab,
		data.onCloseActivated,
		retryFailedHeader,
		refreshHeader,
		waitForMembershipRefresh
	})
	local configKey

	if v2 then
		configKey = v2.configKey
	else
		configKey = nil
	end

	local v3 = SduiSharedUtilities.usePageEntrySnackbar(configKey or "")

	React.useEffect(function()
		if configKey then
			SduiSharedUtilities.getSduiPageEntrySnackbarStore().hide(configKey)
		end
	end, { configKey })
	local v4 = Navigation.useEarlyIsFocused()
	local v5 = FocusNavigationUtils.useLastInputMode()

	local view = {
		headerConfigKey = configKey,
		headerLoadTimer = headerLoadTimer,
		title = data.title,
		includeNavigationHeaderBar = data.includeNavigationHeaderBar == true,
		onCloseActivated = data.onCloseActivated,
		scrollingFrameRef = ref,
		scrollingEnabled = v5 == "Cursor",
		snackbar = 0,
		onSnackbarDismissed = 0,
		children = 0
	}
	local snackbar

	if v4 then
		snackbar = v3.snackbarConfig
	end

	view.snackbar = snackbar
	view.onSnackbarDismissed = v3.onDismiss
	view.children = data.children
	return { frameContext = frameContext, view = view }
end

return useGroupPageFrameViewModel
