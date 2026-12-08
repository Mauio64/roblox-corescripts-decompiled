local React = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppHooks/React")

local userScrollInput = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppHooks/RobloxAppHooks/userScrollInput")

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local function useScrollToTargetOnce(data)
	local enabled = data.enabled
	local ready = data.ready
	local scrollTo = data.scrollTo
	local scrollingFrameRef = data.scrollingFrameRef
	local targetRef = data.targetRef
	local v5 = data.scrollingDirection == Enum.ScrollingDirection.X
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
		local function cleanup()
			for k, connection in connections do
				connection:Disconnect()
			end

			if thread then
				task.cancel(thread)
				thread = nil
			end
		end
		local function finish()
			ref.current = false

			for k, connection in connections do
				connection:Disconnect()
			end

			if thread then
				task.cancel(thread)
				thread = nil
			end
		end

		table.insert(connections, UserInputService.InputBegan:Connect(function(input)
			if userScrollInput.isUserInput(input) then
				ref.current = false

				for k, connection in connections do
					connection:Disconnect()
				end

				if thread then
					task.cancel(thread)
					thread = nil
				end
			end
		end))

		table.insert(connections, UserInputService.InputChanged:Connect(function(input)
			if userScrollInput.isUserScroll(input) then
				ref.current = false

				for k, connection in connections do
					connection:Disconnect()
				end

				if thread then
					task.cancel(thread)
					thread = nil
				end
			end
		end))

		if ready then
			local function getAxis(p2)
				if v5 then
					return p2.X
				end

				return p2.Y
			end

			thread = task.spawn(function()
				local total = 0
				local v6 = nil
				local v7 = nil
				local v8 = nil

				while total < timeout do
					total += RunService.Heartbeat:Wait()
					local current = scrollingFrameRef.current
					local current2 = targetRef.current

					if current and current2 then
						local absolutePosition = current2.AbsolutePosition
						local v9 = if v5 then absolutePosition.X else absolutePosition.Y

						local absolutePosition2 = current.AbsolutePosition
						local v10 = if v5 then absolutePosition2.X else absolutePosition2.Y
						local v11 = v9 - v10

						local canvasPosition = current.CanvasPosition
						local v12 = if v5 then canvasPosition.X else canvasPosition.Y
						local v13 = v11 + v12

						local absoluteSize = current2.AbsoluteSize
						local v14 = if v5 then absoluteSize.X else absoluteSize.Y

						local absoluteCanvasSize = current.AbsoluteCanvasSize
						local v15 = if v5 then absoluteCanvasSize.X else absoluteCanvasSize.Y
						local v16

						if v14 > 0 then
							v16 = false
							local absoluteWindowSize = current.AbsoluteWindowSize
							local v17 = if v5 then absoluteWindowSize.X else absoluteWindowSize.Y

							if v17 > 0 then
								local v18 = v15 + 1
								v16 = v13 + v14 <= v18
							end
						else
							v16 = false
						end

						if v16 and v13 == v6 and v14 == v7 and v15 == v8 then
							thread = nil
							ref.current = false

							for k, connection in connections do
								connection:Disconnect()
							end

							if thread then
								task.cancel(thread)
								thread = nil
							end

							scrollTo(current, current2)
							return
						elseif v16 then
							v8 = v15
							v7 = v14
							v6 = v13
							continue
						end
					end

					v6 = nil
					v7 = nil
					v8 = nil
				end

				thread = nil
				ref.current = false

				for k, connection in connections do
					connection:Disconnect()
				end

				if thread then
					task.cancel(thread)
					thread = nil
				end
			end)
		end

		return cleanup
	end, { enabled, ready, scrollTo, v5, timeout, requestKey })
end

return useScrollToTargetOnce
