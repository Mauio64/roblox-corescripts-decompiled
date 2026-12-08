local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Navigation")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SignalsReact")
local AppAttention = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppAttention")
local GetAppAttentionStore = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppAttention/GetAppAttentionStore")
local GroupSidebarContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/GroupSidebarContext")
local useGroupsWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/useGroupsWrapperContext")
local useGroupSidebarAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useGroupSidebarAnalytics")

local computed = Signals.createComputed(function(): boolean
	return true
end)

local function useGroupSidebarPageAnalytics(loaded)
	local v5 = React.useContext(GroupSidebarContext)
	assert(v5, "Community sidebar analytics requires its page provider")

	local v6 = useGroupSidebarAnalytics()
	local ref = React.useRef(v6)
	ref.current = v6
	local v7 = useGroupsWrapperContext()
	local v8 = SignalsReact.useSignalState(v7.getIsFocused or computed)

	local v9 = Navigation.useEarlyIsFocused() == true

	local ref2 = React.useRef({ onTop = v8, focused = v9, loaded = loaded })
	ref2.current.onTop = v8
	ref2.current.focused = v9
	ref2.current.loaded = loaded

	local v10 = React.useCallback(function()
		local current = ref2.current
		local onTop = not GetAppAttentionStore(false).getIsAway(false) and current.onTop

		if onTop then
			ref.current.sessionStarted()
		else
			ref.current.sessionEnded()
		end

		local loaded2 = onTop and current.focused and current.loaded
		v5.setPageActive(loaded2)

		if loaded2 then
			ref.current.pageShown()
		end
	end, { v5 })

	React.useEffect(function()
		local current = ref.current
		return function()
			v5.setPageActive(false)
			current.sessionEnded()
		end
	end, { v5 })
	React.useEffect(v10, { v8, v9, loaded, v10 })

	React.useEffect(function()
		return AppAttention.observeAway(GetAppAttentionStore(false).getIsAway, {
			onLeave = v10,
			onReturn = v10
		})
	end, { v10 })
end

return useGroupSidebarPageAnalytics
