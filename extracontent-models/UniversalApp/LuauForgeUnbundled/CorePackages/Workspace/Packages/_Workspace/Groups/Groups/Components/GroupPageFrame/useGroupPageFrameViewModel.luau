local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/DataHydration")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/FocusNavigationUtils")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Navigation")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Promise")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local fFlagDataHydrationStaleTime = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagDataHydrationStaleTime
local fFlagGroupCommunitySessionTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagGroupCommunitySessionTelemetry

local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")
local sidebarChangeCounts = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/sidebarChangeCounts")
local getGroupSduiPageConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")
local refreshSduiPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/refreshSduiPage")
local fetchSduiPageOnMount = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/fetchSduiPageOnMount")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/Types")
local useGroupsWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/useGroupsWrapperContext")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupPageFrame/GroupPageFrameView")

local v5 = if fFlagGroupCommunitySessionTelemetry then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useCommunitySession") else nil

local function useGroupPageFrameViewModel(data)
	local v6 = useGroupsWrapperContext()
	local v7 = React.useMemo(function()
		return getGroupSduiPageConfig.getGroupSduiPageConfig("header", v6.userId, data.groupId)
	end, { v6.userId, data.groupId })

	local v8 = React.useMemo(function()
		if not v7 then
			return nil
		end

		local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(v7.surfaceKey)
		loadTimer.start("mount")
		return loadTimer
	end, { v7 })

	React.useEffect(function()
		if not (v7 and v8) then
			return
		end

		if fFlagDataHydrationStaleTime then
			fetchSduiPageOnMount(v7, v8, constants.HEADER_STALE_TIME_SEC)
		else
			refreshSduiPage(v7, false, v8)
		end
	end, { v7, v8 })

	local v9 = React.useCallback(function()
		if v7 then
			return refreshSduiPage(v7, true)
		end

		return Promise.resolve()
	end, { v7 })

	React.useEffect(function()
		if v7 then
			return sidebarChangeCounts.answerMembershipChanges(v7.configKey, v9)
		end

		return nil
	end, { v7, v9 })

	local v10 = React.useCallback(function(p2)
		if v7 then
			return sidebarChangeCounts.waitForMembershipRefresh(v7.configKey, p2, v9)
		end

		return Promise.resolve()
	end, { v7, v9 })

	local getReturnCount = v6.getReturnCount
	React.useEffect(function()
		if not getReturnCount then
			return nil
		end

		local v11 = getReturnCount(false)
		return Signals.createEffect(function(p2)
			local returnCount = getReturnCount(p2)

			if returnCount ~= v11 then
				v11 = returnCount
				v9()
			end
		end)
	end, { getReturnCount, v9 })

	local v11 = React.useCallback(function()
		if
			v7
			and SduiSharedUtilities.getSduiApiStore().getData(v7.configKey).status(false) == DataHydration.DataStatus.Failed
		then
			v9()
		end
	end, { v7, v9 })

	if fFlagGroupCommunitySessionTelemetry then
		local v14 = if data.locationTab == constants.OVERVIEW_LOCATION_TAB then data.groupId else nil
		v5({ groupId = v14, source = data.enterFrom })
	end

	local ref = React.useRef(nil)
	local v12 = React.useMemo(function()
		return {
			scrollingFrameRef = ref,
			retryFailedHeader = v11,
			onCloseActivated = data.onCloseActivated,
			enterFrom = data.enterFrom,
			locationTab = data.locationTab,
			refreshHeader = v9,
			waitForMembershipRefresh = v10
		}
	end, { data.enterFrom, data.locationTab, data.onCloseActivated, v11, v9, v10 })

	local configKey = if v7 then v7.configKey else nil
	local v13 = SduiSharedUtilities.usePageEntrySnackbar(configKey or "")

	React.useEffect(function()
		if configKey then
			SduiSharedUtilities.getSduiPageEntrySnackbarStore().hide(configKey)
		end
	end, { configKey })
	local v14 = Navigation.useEarlyIsFocused()
	local v15 = FocusNavigationUtils.useLastInputMode()

	local v17 = {
		headerConfigKey = configKey,
		headerLoadTimer = v8,
		title = data.title,
		includeNavigationHeaderBar = data.includeNavigationHeaderBar == true,
		onCloseActivated = data.onCloseActivated,
		scrollingFrameRef = ref,
		scrollingEnabled = v15 == "Cursor",
		snackbar = 0,
		onSnackbarDismissed = 0,
		children = 0
	}

	local v18 = if v14 then v13.snackbarConfig else nil
	v17.snackbar = v18
	v17.onSnackbarDismissed = v13.onDismiss
	v17.children = data.children
	return { frameContext = v12, view = v17 }
end

return useGroupPageFrameViewModel
