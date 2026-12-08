local parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local React = require(parent.React)

local userScrollInput = require(script.Parent.userScrollInput)

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local function useScrollToTargetOnce(data)
	local enabled = data.enabled
	local ready = data.ready
	local scrollTo = data.scrollTo
	local scrollingFrameRef = data.scrollingFrameRef
	local targetRef = data.targetRef
	local v = data.scrollingDirection == Enum.ScrollingDirection.X
	local timeout = data.timeout or 10
	local requestKey = data.requestKey
	local ref = React.useRef(enabled)
	local ref2 = React.useRef(requestKey)

	React.useEffect(function()
		if requestKey ~= ref2.current then
			ref2.current = requestKey
			ref.current = true
		end

		if not enabled then
			ref.current = false
		end

		if not ref.current then
			return nil
		end

		local connections = {}
		local thread = nil
		local function cleanup() -- 1 equivalent call inferred from this helper
			for _, connection in connections do
				connection:Disconnect()
			end

			if thread then
				task.cancel(thread)
				thread = nil
			end
		end
		local function finish() -- 4 equivalent calls inferred from this helper
			ref.current = false
			cleanup() -- inferred equivalent call
		end

		table.insert(connections, UserInputService.InputBegan:Connect(function(input)
			if userScrollInput.isUserInput(input) then
				finish() -- inferred equivalent call
			end
		end))

		table.insert(connections, UserInputService.InputChanged:Connect(function(input)
			if userScrollInput.isUserScroll(input) then
				finish() -- inferred equivalent call
			end
		end))

		if ready then
			local function getAxis(vector2: Vector2) -- 6 equivalent calls inferred from this helper
				return if v then vector2.X else vector2.Y
			end

			thread = task.spawn(function()
				local total = 0
				local v2 = nil
				local v3 = nil
				local v4 = nil

				while total < timeout do
					total += RunService.Heartbeat:Wait()
					local current = scrollingFrameRef.current
					local current2 = targetRef.current

					if current and current2 then
						local v5 = getAxis(current2.AbsolutePosition) - getAxis(current.AbsolutePosition) + getAxis(current.CanvasPosition) -- inferred equivalent call
						local axis = getAxis(current2.AbsoluteSize) -- inferred equivalent call
						local axis2 = getAxis(current.AbsoluteCanvasSize) -- inferred equivalent call
						local v6

						if axis > 0 then
							v6 = false

							if getAxis(current.AbsoluteWindowSize) > 0 then -- inferred equivalent call
								local v7 = axis2 + 1
								v6 = v5 + axis <= v7
							end
						else
							v6 = false
						end

						if v6 and v5 == v2 and axis == v3 and axis2 == v4 then
							thread = nil
							finish() -- inferred equivalent call
							scrollTo(current, current2)
							return
						elseif v6 then
							v4 = axis2
							v3 = axis
							v2 = v5
							continue
						end
					end

					v2 = nil
					v3 = nil
					v4 = nil
				end

				thread = nil
				finish() -- inferred equivalent call
			end)
		end

		return cleanup
	end, { enabled, ready, scrollTo, v, timeout, requestKey })
end

return useScrollToTargetOnce
