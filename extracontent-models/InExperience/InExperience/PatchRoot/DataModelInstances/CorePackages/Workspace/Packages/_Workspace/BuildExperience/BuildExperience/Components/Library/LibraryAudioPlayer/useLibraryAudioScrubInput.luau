local parent = script:FindFirstAncestor("BuildExperience").Parent

local React = require(parent.React)

local UserInputService = game:GetService("UserInputService")

local function isPointerPress(p): boolean
	return p.UserInputType == Enum.UserInputType.Touch or p.UserInputType == Enum.UserInputType.MouseButton1
end

local function useLibraryAudioScrubInput(current)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(current)
	ref3.current = current

	local function progressAt(position: Vector3) -- 3 equivalent calls inferred from this helper
		local current2 = ref.current

		if current2 == nil or current2.AbsoluteSize.X <= 0 then
			return 0
		end

		return (math.clamp((position.X - current2.AbsolutePosition.X) / current2.AbsoluteSize.X, 0, 1))
	end

	local function stop() -- 2 equivalent calls inferred from this helper
		local current2 = ref2.current

		if current2 == nil then
			return
		end

		ref2.current = nil

		for _, connection in current2.connections do
			connection:Disconnect()
		end
	end

	local function finish() -- 2 equivalent calls inferred from this helper
		if ref2.current == nil then
			return
		end

		stop() -- inferred equivalent call
		local onScrubEnded = ref3.current.onScrubEnded

		if onScrubEnded ~= nil then
			onScrubEnded()
		end
	end

	local v = React.useCallback(function(_, p)
		local current2 = ref3.current

		if
			current2.onScrub == nil
			or p.UserInputType ~= Enum.UserInputType.Touch and p.UserInputType ~= Enum.UserInputType.MouseButton1
		then
			return
		end

		finish() -- inferred equivalent call
		local v = p.UserInputType == Enum.UserInputType.Touch
		local function isSamePointer(p2, flag: boolean): boolean
			if v then
				return p2 == p
			end

			local userInputType = p2.UserInputType
			local v2

			if flag then
				v2 = Enum.UserInputType.MouseMovement
			else
				v2 = Enum.UserInputType.MouseButton1
			end

			return userInputType == v2
		end

		ref2.current = {
			connections = {
				UserInputService.InputChanged:Connect(function(input)
					local onScrub = ref3.current.onScrub

					if onScrub ~= nil then
						local v2

						if v then
							v2 = input == p
						else
							v2 = input.UserInputType == Enum.UserInputType.MouseMovement
						end

						if v2 then
							onScrub(progressAt(input.Position)) -- inferred equivalent call
						end
					end
				end),
				UserInputService.InputEnded:Connect(function(input)
					local v2

					if v then
						v2 = input == p
					else
						v2 = input.UserInputType == Enum.UserInputType.MouseButton1
					end

					if not v2 then
						return
					end

					local onScrub = ref3.current.onScrub

					if onScrub ~= nil then
						onScrub(progressAt(input.Position)) -- inferred equivalent call
					end

					finish() -- inferred equivalent call
				end),
				UserInputService.WindowFocusReleased:Connect(finish)
			}
		}

		if current2.onScrubStarted ~= nil then
			current2.onScrubStarted()
		end

		current2.onScrub(progressAt(p.Position)) -- inferred equivalent call
	end, {})

	React.useEffect(function()
		return function()
			stop() -- inferred equivalent call
		end
	end, {})

	return ref, v
end

return useLibraryAudioScrubInput
