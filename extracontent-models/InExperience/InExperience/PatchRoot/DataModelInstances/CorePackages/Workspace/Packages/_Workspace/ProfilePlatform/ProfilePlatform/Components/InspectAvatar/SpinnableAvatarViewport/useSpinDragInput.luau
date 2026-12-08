local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

local React = require(parent.React)

local AvatarSpin = script.Parent.Parent.AvatarSpin
require(AvatarSpin.AvatarSpinPhysics)
local GetInspectAvatarSpinIntroStore = require(ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore)

local function useSpinDragInput(data)
	local physicsRef = data.physicsRef
	local dragRef = data.dragRef
	local wasThrownRef = data.wasThrownRef
	local isClosing = data.isClosing
	local userInputService = data.userInputService
	local clock = data.clock
	local setFocusedId = data.setFocusedId
	local setShowHint = data.setShowHint

	local ref = React.useRef(data.onTap)
	ref.current = data.onTap
	local ref2 = React.useRef(data.onSpinStarted)
	ref2.current = data.onSpinStarted

	local onInputBegan = React.useCallback(function(layer, input)
		if dragRef.current or not physicsRef.current or isClosing then
			return
		end

		local isTouch = input.UserInputType == Enum.UserInputType.Touch

		if not isTouch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end

		dragRef.current = {
			input = input,
			isTouch = isTouch,
			startX = input.Position.X,
			startTime = clock(),
			startPosition = Vector2.new(input.Position.X, input.Position.Y),
			layer = layer,
			isSpinning = false,
			hasMoved = false
		}
	end, { isClosing, clock })

	React.useEffect(function()
		local function isDragInput(current, input, p): boolean -- 2 equivalent calls inferred from this helper
			if current.isTouch then
				return input == current.input
			end

			return input.UserInputType == p
		end

		local function letGo(current) -- 4 equivalent calls inferred from this helper
			dragRef.current = nil
			local current2 = physicsRef.current

			if current.isSpinning and current2 then
				wasThrownRef.current = true
				current2:dragEnd(clock())
			end
		end

		local inputChangedConnection = userInputService.InputChanged:Connect(function(input)
			local current = dragRef.current
			local current2 = physicsRef.current

			if current and current2 and isDragInput(current, input, Enum.UserInputType.MouseMovement) then -- inferred equivalent call
				if current.isTouch or userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
					local x = input.Position.X

					if current.isSpinning then
						current2:dragMove(x, clock())
						return
					end

					if (Vector2.new(x, input.Position.Y) - current.startPosition).Magnitude >= 6 then
						current.hasMoved = true
					end

					if math.abs(x - current.startX) < 6 then
						return
					end

					current.isSpinning = true
					setFocusedId(nil)
					setShowHint(false)
					GetInspectAvatarSpinIntroStore(false).markDragged()

					current2:dragStart(current.startX, current.startTime)
					current2:dragMove(x, clock())
					local current3 = ref2.current

					if current3 then
						current3()
					end
				else
					letGo(current) -- inferred equivalent call
				end
			end
		end)

		local inputEndedConnection = userInputService.InputEnded:Connect(function(input)
			local current = dragRef.current

			if current and isDragInput(current, input, Enum.UserInputType.MouseButton1) then -- inferred equivalent call
				letGo(current) -- inferred equivalent call

				if not (current.isSpinning or current.hasMoved) then
					ref.current(current)
				end
			end
		end)

		local windowFocusReleasedConnection = userInputService.WindowFocusReleased:Connect(function()
			local current = dragRef.current

			if current then
				letGo(current) -- inferred equivalent call
			end
		end)

		return function()
			inputChangedConnection:Disconnect()
			inputEndedConnection:Disconnect()
			windowFocusReleasedConnection:Disconnect()

			local current = dragRef.current

			if current then
				letGo(current) -- inferred equivalent call
			end
		end
	end, { userInputService, clock, setFocusedId, setShowHint })

	return { onInputBegan = onInputBegan }
end

return useSpinDragInput
