local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent
local React = require(parent.React)
local Navigation = require(parent.Navigation)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local AppAttention = require(parent.AppAttention)
local GetAppAttentionStore = require(parent.AppAttention.GetAppAttentionStore)
local GroupSidebarContext = require(Groups.Contexts.GroupSidebarContext)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useGroupSidebarAnalytics = require(Groups.Hooks.useGroupSidebarAnalytics)

local computed = Signals.createComputed(function(): boolean
	return true
end)

local function useGroupSidebarPageAnalytics(loaded: boolean)
	local v = React.useContext(GroupSidebarContext)
	assert(v, "Community sidebar analytics requires its page provider")

	local current2 = useGroupSidebarAnalytics()
	local ref = React.useRef(current2)
	ref.current = current2
	local v2 = useGroupsWrapperContext()
	local onTop2 = SignalsReact.useSignalState(v2.getIsFocused or computed)

	local focused = Navigation.useEarlyIsFocused() == true

	local ref2 = React.useRef({ onTop = onTop2, focused = focused, loaded = loaded })
	ref2.current.onTop = onTop2
	ref2.current.focused = focused
	ref2.current.loaded = loaded

	local v3 = React.useCallback(function()
		local current = ref2.current
		local onTop = not GetAppAttentionStore(false).getIsAway(false) and current.onTop

		if onTop then
			ref.current.sessionStarted()
		else
			ref.current.sessionEnded()
		end

		local loaded2 = onTop and current.focused and current.loaded
		v.setPageActive(loaded2)

		if loaded2 then
			ref.current.pageShown()
		end
	end, { v })

	React.useEffect(function()
		local current = ref.current
		return function()
			v.setPageActive(false)
			current.sessionEnded()
		end
	end, { v })
	React.useEffect(v3, { onTop2, focused, loaded, v3 })

	React.useEffect(function()
		return AppAttention.observeAway(GetAppAttentionStore(false).getIsAway, {
			onLeave = v3,
			onReturn = v3
		})
	end, { v3 })
end

return useGroupSidebarPageAnalytics
