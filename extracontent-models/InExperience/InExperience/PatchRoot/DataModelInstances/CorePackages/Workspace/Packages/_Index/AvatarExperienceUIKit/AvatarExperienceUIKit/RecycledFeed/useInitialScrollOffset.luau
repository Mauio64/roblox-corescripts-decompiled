local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)
require(parent.ViewRecycler)

require(script.Parent.RecycledFeedTypes)

local function useInitialScrollOffset(p: number?, list, p2)
	local state, setState = React.useState(function()
		return if not (p == nil or not (p > 0)) then p else nil
	end)

	local ref = React.useRef(state ~= nil)
	local ref2 = React.useRef(true)
	local ref3 = React.useRef({})
	local state2, setState2 = React.useState(0)
	local state3, setState3 = React.useState(nil)
	local state4, setState4 = React.useState(0)

	React.useEffect(function()
		return function()
			ref2.current = false
		end
	end, {})

	local onRowMeasured = React.useCallback(function(p3: string)
		if ref.current and not ref3.current[p3] then
			ref3.current[p3] = true
			task.defer(function()
				if ref2.current then
					setState2(function(p4: number)
						return p4 + 1
					end)
				end
			end)
		end
	end, {})

	local onVisibleRangeChanged = React.useCallback(function(p3)
		if ref.current then
			setState3(p3)
		end
	end, {})

	React.useEffect(function()
		local current = p2.current

		if state == nil or current == nil or state3 == nil then
			return
		end

		for i = state3.firstIndex, state3.lastIndex do
			local item = list[i]

			if item ~= nil and not ref3.current[item.key] then
				return
			end
		end

		local scrollState = current.getScrollState()
		local v = math.min(state, scrollState.scrollOffset + scrollState.viewportLength)

		if scrollState.scrollOffset < v and current.scrollToOffset(v) > scrollState.scrollOffset then
			setState4(state4 + 1)
			return
		end

		current.scrollToOffset(state)
		ref.current = false
		setState(nil)
	end, { state, state3, state2, state4, list })

	return {
		isRestoring = state ~= nil,
		onRowMeasured = onRowMeasured,
		onVisibleRangeChanged = onVisibleRangeChanged
	}
end

return useInitialScrollOffset
