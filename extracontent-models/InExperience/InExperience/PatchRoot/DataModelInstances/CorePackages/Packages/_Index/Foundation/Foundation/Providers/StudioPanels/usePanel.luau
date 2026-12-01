local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)
local ReactUtils = require(parent.ReactUtils)

local Flags = require(Foundation.Utility.Flags)
require(Foundation.Utility.Plugin.StudioUri)

require(script.Parent.Types)

local function usePanel(data)
	local ref = React.useRef(nil)
	local useRefToState = ReactUtils.useRefToState
	local v = {
		anchorUri = data.anchorUri,
		position = data.position,
		depth = data.depth,
		parentPopoverId = data.parentPopoverId,
		isFocusable = 0,
		initialSize = 0
	}
	local isFocusable2

	if Flags.FoundationPopoverPluginFocusable then
		isFocusable2 = data.isFocusable
	end

	v.isFocusable = isFocusable2
	local initialSize

	if Flags.FoundationPopoverPluginPoolReclaim then
		initialSize = data.initialSize
	end

	v.initialSize = initialSize
	local v2 = useRefToState(v)

	local ref2 = React.useRef(data.onClose)
	ref2.current = data.onClose

	local ref3 = React.useRef(data.registerPanelAsync)
	ref3.current = data.registerPanelAsync
	local ref4

	if Flags.FoundationPopoverPluginSettleRenders then
		ref4 = React.useRef(nil)
	else
		ref4 = nil
	end

	local state

	if Flags.FoundationPopoverPluginSettleRenders then
		local state2, setState = React.useState(false)

		local v3 = React.useCallback(function()
			setState(true)
			ref2.current()
		end, {})
		local setState2
		state, setState2 = React.useState(nil)
		local v4 = data.isOpen and not state2
		React.useEffect(function()
			if v4 then
				local current = v2.current
				local thread = task.spawn(function()
					local current2 = ref3.current
					local anchorUri = current.anchorUri
					local position = current.position

					local depth = current.depth
					local parentPopoverId = current.parentPopoverId
					local isFocusable

					if Flags.FoundationPopoverPluginFocusable then
						isFocusable = current.isFocusable
					end

					local v5

					if Flags.FoundationPopoverPluginPoolReclaim then
						v5 = current.initialSize
					end

					local success, result, current3 = pcall(
						current2,
						anchorUri,
						position,
						v3,
						depth,
						parentPopoverId,
						isFocusable,
						v5
					)

					if not success then
						setState2(nil)
						return
					end

					ref.current = current3
					ref4.current = { anchorUri = current.anchorUri, position = current.position }
					setState2(result)
				end)
				return function()
					task.cancel(thread)
				end
			end

			if ref.current then
				ref.current()
				ref.current = nil
			end

			ref4.current = nil
			setState2(nil)
			return nil
		end, { v4 })

		if state2 then
			state = nil
		end

		React.useEffect(function()
			if not data.isOpen then
				setState(false)
			end
		end, { data.isOpen })
	else
		local state2, setState = React.useState(false)

		local v3 = React.useCallback(function()
			setState(true)
			ref2.current()
		end, {})

		local v4 = ReactUtils.useAsync(function()
			if data.isOpen and not state2 then
				local current = ref3.current
				local anchorUri = v2.current.anchorUri
				local position = v2.current.position

				local depth = v2.current.depth
				local parentPopoverId = v2.current.parentPopoverId
				local isFocusable

				if Flags.FoundationPopoverPluginFocusable then
					isFocusable = v2.current.isFocusable
				end

				local v4

				if Flags.FoundationPopoverPluginPoolReclaim then
					v4 = v2.current.initialSize
				end

				local v5, current2 = current(anchorUri, position, v3, depth, parentPopoverId, isFocusable, v4)

				ref.current = current2
				return v5
			end

			if ref.current then
				ref.current()
				ref.current = nil
			end

			return nil
		end, { data.isOpen, v2, state2 })

		if state2 or v4.status ~= "ok" then
			state = nil
		else
			state = v4.value
		end

		React.useEffect(function()
			if not data.isOpen then
				setState(false)
			end
		end, { data.isOpen })
	end

	if Flags.FoundationPopoverPluginSettleRenders then
		React.useEffect(function()
			if not state then
				return nil
			end

			local current = ref4.current

			if current and current.anchorUri == data.anchorUri and current.position == data.position then
				return nil
			end

			ref4.current = { anchorUri = data.anchorUri, position = data.position }
			local thread = task.spawn(function()
				state.updateAsync({
					targetWidgetUri = data.anchorUri,
					targetAnchorPoint = data.position.targetAnchorPoint,
					subjectAnchorPoint = data.position.subjectAnchorPoint,
					offset = data.position.offset
				})
			end)
			return function()
				task.cancel(thread)
			end
		end, { state, data.anchorUri, data.position })
	else
		ReactUtils.useAsync(function(): nil
			if not state then
				return nil
			end

			state.updateAsync({
				targetWidgetUri = data.anchorUri,
				targetAnchorPoint = data.position.targetAnchorPoint,
				subjectAnchorPoint = data.position.subjectAnchorPoint,
				offset = data.position.offset
			})

			return nil
		end, { state, data.anchorUri, data.position })
	end

	React.useEffect(function()
		return function()
			if ref.current then
				ref.current()
			end
		end
	end, {})

	return state
end

return usePanel
