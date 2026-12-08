local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagBuildExperienceWorldJoystick = SharedFlags.FFlagBuildExperienceWorldJoystick
require(BuildExperience.WorldTouchControls.createWorldTouchInput)
local joystickMath = require(BuildExperience.WorldTouchControls.joystickMath)
local viewerCameraMath = require(BuildExperience.ViewerCamera.viewerCameraMath)
local viewerWorldRaycast = require(BuildExperience.ViewerCamera.viewerWorldRaycast)

local v = {
	pick = function(p, vector2: Vector2)
		local v = viewerWorldRaycast(p, workspace, vector2)

		if v == nil then
			return nil
		end

		return { position = v.Position, normal = v.Normal, part = v.Instance }
	end,
	getRayDirection = function(object, vector2: Vector2)
		return object:ScreenPointToRay(vector2.X, vector2.Y).Direction.Unit
	end
}

local function createInputAction(parent2, name: string, p, items)
	local inputAction = Instance.new("InputAction")
	inputAction.Name = name
	inputAction.Type = p

	for _, item in items do
		local inputBinding = Instance.new("InputBinding")
		inputBinding.KeyCode = item.KeyCode or Enum.KeyCode.None
		inputBinding.PrimaryModifier = item.PrimaryModifier or Enum.KeyCode.None
		inputBinding.Up = item.Up or Enum.KeyCode.None
		inputBinding.Down = item.Down or Enum.KeyCode.None
		inputBinding.Left = item.Left or Enum.KeyCode.None
		inputBinding.Right = item.Right or Enum.KeyCode.None
		inputBinding.Vector2Scale = item.Vector2Scale or Vector2.one
		inputBinding.Parent = inputAction
	end

	inputAction.Parent = parent2
	return inputAction
end

local function getFocusCFrame(position: Vector3, p: number, rect: Rect?, viewportSize: Vector2, fieldOfView: number, model, flag: boolean)
	local rotation = CFrame.lookAt(Vector3.new(0.5, 0.5, 1), Vector3.new(0, 0, 0)).Rotation

	if rect == nil or viewportSize.X <= 1 or viewportSize.Y <= 1 then
		local v2 = math.max(10, p * 2.5)
		return CFrame.lookAt(position + Vector3.new(v2 * 0.5, v2 * 0.5, v2), position)
	end

	local width = rect.Width
	local height = rect.Height

	if width <= 1 or height <= 1 then
		return nil
	end

	local v2 = math.min(32, width / 4, height / 4)
	local v3 = math.tan(math.rad(fieldOfView) / 2) * 2 / viewportSize.Y
	local v4 = (rect.Min.X + v2 - viewportSize.X / 2) * v3
	local v5 = (rect.Max.X - v2 - viewportSize.X / 2) * v3
	local v6 = (viewportSize.Y / 2 - rect.Max.Y + v2) * v3
	local v7 = (viewportSize.Y / 2 - rect.Min.Y - v2) * v3
	local midpoint = (v4 + v5) / 2
	local midpoint2 = (v6 + v7) / 2
	local v8 = math.max(
		10,
		p * math.sqrt(1 + v4 * v4) / (midpoint - v4),
		p * math.sqrt(1 + v5 * v5) / (v5 - midpoint),
		p * math.sqrt(1 + v6 * v6) / (midpoint2 - v6),
		p * math.sqrt(1 + v7 * v7) / (v7 - midpoint2)
	)

	if flag and model ~= nil then
		local boundingBox, v9 = model:GetBoundingBox()
		local v10 = 10

		for i = -1, 1, 2 do
			for j = -1, 1, 2 do
				for k = -1, 1, 2 do
					local vectorToObjectSpace = rotation:VectorToObjectSpace(boundingBox:PointToWorldSpace(v9 * Vector3.new(i, j, k) / 2) - position)
					v10 = math.max(
						v10,
						vectorToObjectSpace.Z + 1,
						(-vectorToObjectSpace.X - v4 * vectorToObjectSpace.Z) / (midpoint - v4),
						(vectorToObjectSpace.X + v5 * vectorToObjectSpace.Z) / (v5 - midpoint),
						(-vectorToObjectSpace.Y - v6 * vectorToObjectSpace.Z) / (midpoint2 - v6),
						(vectorToObjectSpace.Y + v7 * vectorToObjectSpace.Z) / (v7 - midpoint2)
					)
				end
			end
		end

		v8 = math.max(v8 / 1.5, v10)
	end

	local vectorToWorldSpace = rotation:VectorToWorldSpace((Vector3.new(midpoint * v8, midpoint2 * v8, -v8)))
	return CFrame.new(position - vectorToWorldSpace) * rotation
end

local function getRecenteredCFrame(vector3: Vector3, cframe: CFrame, rect: Rect, viewportSize: Vector2, fieldOfView: number)
	local v2 = -cframe:PointToObjectSpace(vector3).Z

	if v2 <= 0 or rect.Width <= 1 or rect.Height <= 1 or viewportSize.X <= 1 or viewportSize.Y <= 1 then
		return nil
	end

	local v3 = math.tan(math.rad(fieldOfView) / 2) * 2 / viewportSize.Y
	local midpoint = (rect.Min + rect.Max) / 2
	local rotation = cframe.Rotation
	local vectorToWorldSpace = rotation:VectorToWorldSpace((Vector3.new(
		(midpoint.X - viewportSize.X / 2) * v3 * v2,
		(viewportSize.Y / 2 - midpoint.Y) * v3 * v2,
		-v2
	)))

	return CFrame.new(vector3 - vectorToWorldSpace) * rotation
end

local function createTeamCreateFreeCamera(state, object, data, p, callback, p2, p3)
	local v2 = p or game:GetService("GuiService")
	local v3 = callback or createInputAction
	state.CameraType = Enum.CameraType.Scriptable
	state.CFrame = CFrame.new(0, 150, 300) * CFrame.Angles(-0.2617993877991494, 0, 0)

	local v4 = 0
	local v5, v6 = state.CFrame:ToEulerAnglesYXZ()
	local position = nil
	local v7 = 0
	local model = nil
	local v8 = false
	local flag = false
	local v9 = nil
	local v10 = nil
	local v11 = state.ViewportSize
	local fieldOfView = state.FieldOfView
	local total = 0
	local v12 = false
	local v13 = nil
	local v14 = nil
	local v15 = {}
	local v16 = nil
	local v17 = nil
	local v18 = nil

	local v19 = false
	local v20 = 0
	local v21 = nil
	local flag2 = false

	local function rotateBy(vector2: Vector2)
		if vector2.Magnitude > 0 then
			v8 = false
			v9 = nil
		end

		v6 -= vector2.X * 0.003
		v5 = math.clamp(v5 - vector2.Y * 0.003, -1.5676547341413067, 1.5676547341413067)
		state.CFrame = CFrame.new(state.CFrame.Position) * CFrame.fromEulerAnglesYXZ(v5, v6, 0)
	end

	local function getWorldPick() -- 2 equivalent calls inferred from this helper
		return p3 or v
	end

	local function startLook(p4, flag3: boolean)
		v16 = p4
		local vector2 = Vector2.new(p4.Position.X, p4.Position.Y)
		v17 = vector2
		local isWorldItem = data.isWorldItem
		local v22

		if flag3 and isWorldItem ~= nil then
			v22 = (getWorldPick()).pick(state, vector2) -- inferred equivalent call
		end

		if v22 == nil or isWorldItem == nil or not isWorldItem(v22.part) then
			v22 = nil
		end

		v18 = v22
	end

	local function endLook() -- 4 equivalent calls inferred from this helper
		v16 = nil
		v17 = nil
		v18 = nil
	end

	local function isTouchOver(p4): boolean -- 2 equivalent calls inferred from this helper
		return p4.UserInputState == Enum.UserInputState.End or p4.UserInputState == Enum.UserInputState.Cancel
	end

	local function countFreeTouches() -- 1 equivalent call inferred from this helper
		local count = 0

		for _, v22 in v15 do
			if not v22 then
				count += 1
			end
		end

		return count
	end

	local function isInputBlocked() -- 2 equivalent calls inferred from this helper
		return data.getIsOpen() or object:GetFocusedTextBox() ~= nil
	end

	local function isChatUsingInput(): boolean
		if not data.getIsChatOpen() then
			return false
		end

		if v2.SelectedObject ~= nil then
			return true
		end

		local worldChatTop = data.getWorldChatTop()
		local worldChatLeft = data.getWorldChatLeft()
		local guiInset = v2:GetGuiInset()
		local mouseLocation = object:GetMouseLocation()

		if worldChatTop == nil or not (mouseLocation.Y >= worldChatTop + guiInset.Y) then
			if worldChatLeft == nil then
				return false
			end

			return mouseLocation.X >= worldChatLeft + guiInset.X
		end

		return true
	end

	local teamCreateFreeCamera = Instance.new("InputContext")
	teamCreateFreeCamera.Name = "TeamCreateFreeCamera"
	teamCreateFreeCamera.Priority = 1000
	teamCreateFreeCamera.Sink = true
	teamCreateFreeCamera.Enabled = not data.getIsOpen() and object:GetFocusedTextBox() == nil

	teamCreateFreeCamera.Parent = game:GetService("CoreGui")

	local v22 = v3(teamCreateFreeCamera, "Move", Enum.InputActionType.Direction2D, {
		{
			Up = Enum.KeyCode.W,
			Down = Enum.KeyCode.S,
			Left = Enum.KeyCode.A,
			Right = Enum.KeyCode.D
		},
		{
			Up = Enum.KeyCode.Up,
			Down = Enum.KeyCode.Down,
			Left = Enum.KeyCode.Left,
			Right = Enum.KeyCode.Right
		},
		{ KeyCode = Enum.KeyCode.Thumbstick1 }
	})

	local v23 = v3(teamCreateFreeCamera, "Elevate", Enum.InputActionType.Direction1D, {
		{ Up = Enum.KeyCode.E, Down = Enum.KeyCode.Q },
		{ Up = Enum.KeyCode.ButtonR2, Down = Enum.KeyCode.ButtonL2 }
	})

	local v24 = v3(teamCreateFreeCamera, "Sprint", Enum.InputActionType.Bool, {
		{ KeyCode = Enum.KeyCode.LeftShift },
		{ KeyCode = Enum.KeyCode.RightShift }
	})

	local v25 = v3(teamCreateFreeCamera, "Look", Enum.InputActionType.Bool, {
		{ KeyCode = Enum.KeyCode.MouseRightButton }
	})

	local v26 = v3(teamCreateFreeCamera, "Pan", Enum.InputActionType.Direction2D, {
		{
			KeyCode = Enum.KeyCode.MouseDelta,
			PrimaryModifier = Enum.KeyCode.MouseRightButton,
			Vector2Scale = Vector2.new(-0.003, -0.003)
		},
		{ KeyCode = Enum.KeyCode.TrackpadPan, Vector2Scale = Vector2.new(-0.042, -0.042) },
		{ KeyCode = Enum.KeyCode.Thumbstick2, Vector2Scale = Vector2.new(-2.5, 2.5) }
	})

	local function isTouchGestureBlocked(flag3: boolean)
		for _, v27 in v15 do
			if v27 then
				return true
			end
		end

		return flag3
	end

	local touchStartedConnection = object.TouchStarted:Connect(function(p4, flag3: boolean)
		if flag2 then
			return
		end

		if FFlagBuildExperienceWorldJoystick and p2 ~= nil then
			for k in v15 do
				if isTouchOver(k) then -- inferred equivalent call
					v15[k] = nil
				end
			end

			if v16 ~= nil and isTouchOver(v16) then -- inferred equivalent call
				endLook() -- inferred equivalent call
			end
		end

		v15[p4] = flag3 or isInputBlocked() -- inferred equivalent call

		if v15[p4] then
			v14 = nil
			v13 = nil
		end

		if FFlagBuildExperienceWorldJoystick and p2 ~= nil and not v15[p4] and v16 == nil then
			startLook(p4, true)
		end
	end)

	local touchEndedConnection = object.TouchEnded:Connect(function(otherPart)
		v15[otherPart] = nil

		if FFlagBuildExperienceWorldJoystick and otherPart == v16 then
			endLook() -- inferred equivalent call

			for k, v27 in v15 do
				if
					not v27
					and k.UserInputState ~= Enum.UserInputState.End
					and k.UserInputState ~= Enum.UserInputState.Cancel
				then
					v16 = k
					v17 = Vector2.new(k.Position.X, k.Position.Y)
					local _isWorldItem = data.isWorldItem

					v18 = nil

					return
				end
			end
		end
	end)
	local windowFocusReleasedConnection

	if FFlagBuildExperienceWorldJoystick and p2 ~= nil then
		windowFocusReleasedConnection = object.WindowFocusReleased:Connect(function()
			table.clear(v15)
			endLook() -- inferred equivalent call
		end)
	else
		windowFocusReleasedConnection = nil
	end

	local inputChangedConnection

	if FFlagBuildExperienceWorldJoystick and p2 ~= nil then
		inputChangedConnection = object.InputChanged:Connect(function(input)
			if flag2 or input ~= v16 or v17 == nil then
				return
			end

			local vector2 = Vector2.new(input.Position.X, input.Position.Y)
			local v27 = vector2 - v17
			v17 = vector2

			if
				v13 == nil
				and not data.getIsOpen()
				and object:GetFocusedTextBox() == nil
				and countFreeTouches() == 1 -- inferred equivalent call
			then
				local v28 = v18

				if v28 == nil then
					rotateBy(v27)
					return
				end

				local grab = viewerCameraMath.grab(
					state.CFrame,
					v28.position,
					v28.normal,
					(getWorldPick()).getRayDirection(state, vector2) -- inferred equivalent call
				)

				if grab ~= nil then
					v8 = false
					v9 = nil
					state.CFrame = grab
				end

				return
			end

			v18 = nil
		end)
	else
		inputChangedConnection = nil
	end

	local touchPanConnection = object.TouchPan:Connect(function(list, vector2: Vector2, _: Vector2, p4, flag3: boolean)
		if FFlagBuildExperienceWorldJoystick and p2 ~= nil then
			return
		end

		if not flag2 then
			for _, v27 in v15 do
				if v27 then
					flag3 = true
					break
				end
			end

			if
				not flag3
				and not data.getIsOpen()
				and object:GetFocusedTextBox() == nil
				and #list == 1
				and v13 == nil
				and p4 ~= Enum.UserInputState.End
				and p4 ~= Enum.UserInputState.Cancel
			then
				if p4 == Enum.UserInputState.Begin then
					v14 = vector2
					return
				end

				if p4 ~= Enum.UserInputState.Change or v14 == nil then
					return
				end

				local v27 = vector2 - v14
				v14 = vector2

				if v27.Magnitude > 0 then
					v8 = false
					v9 = nil
				end

				v6 -= v27.X * 0.003
				v5 = math.clamp(v5 - v27.Y * 0.003, -1.5676547341413067, 1.5676547341413067)
				state.CFrame = CFrame.new(state.CFrame.Position) * CFrame.fromEulerAnglesYXZ(v5, v6, 0)

				return
			end
		end

		v14 = nil
	end)

	local touchPinchConnection = object.TouchPinch:Connect(function(_, scale: number, _: number, p4, flag3: boolean)
		if not flag2 then
			for _, v27 in v15 do
				if v27 then
					flag3 = true
					break
				end
			end

			if
				not flag3
				and not data.getIsOpen()
				and object:GetFocusedTextBox() == nil
				and p4 ~= Enum.UserInputState.End
				and p4 ~= Enum.UserInputState.Cancel
			then
				if not (scale > 0 and scale < 1e999) then
					return
				end

				if p4 == Enum.UserInputState.Begin then
					v14 = nil
					v13 = {
						cframe = state.CFrame,
						distance = position == nil and 300 or math.max(1, (state.CFrame.Position - position).Magnitude),
						scale = scale
					}
				elseif p4 == Enum.UserInputState.Change and v13 ~= nil then
					if scale ~= v13.scale then
						v8 = false
						v9 = nil
					end

					local v27 = math.clamp(v13.distance * (v13.scale / scale) ^ 0.35, 1, 100000)
					local v28 = v13.cframe.Position + v13.cframe.LookVector * (v13.distance - v27)
					state.CFrame = CFrame.new(v28) * v13.cframe.Rotation
				end

				return
			end
		end

		v13 = nil
	end)

	local function reportSettling(setWorldCameraSettling)
		if v4 ~= v20 then
			v20 = v4
			local focusRequest = data.getFocusRequest()
			v19 = position ~= nil and (focusRequest == nil or focusRequest.isInWorld ~= true)
		end

		if not v8 or not v12 and v9 == nil then
			v19 = false
		end

		if v21 ~= v19 then
			v21 = v19
			setWorldCameraSettling(v19)
		end
	end

	return {
		step = function(p4: number)
			if flag2 then
				return
			end

			local v27 = data.getWorldViewportRect()
			local worldChatTop = data.getWorldChatTop()
			local worldChatLeft = data.getWorldChatLeft()
			local viewportSize = state.ViewportSize
			local rect

			if v27 ~= nil then
				local guiInset = v2:GetGuiInset()
				local rect2 = Rect.new(v27.Min + guiInset, v27.Max + guiInset)

				if worldChatTop ~= nil then
					worldChatTop += guiInset.Y
				end

				if worldChatLeft ~= nil then
					worldChatLeft += guiInset.X
				end

				local vector2 = Vector2.new(
					math.clamp(rect2.Min.X, 0, viewportSize.X),
					(math.clamp(rect2.Min.Y, 0, viewportSize.Y))
				)

				local v28 = math.max(vector2.X, (math.min(viewportSize.X, rect2.Max.X, worldChatLeft or 1e999)))
				local v29 = math.min(viewportSize.Y, rect2.Max.Y)

				v27 = Rect.new(vector2, Vector2.new(v28, (math.max(vector2.Y, (math.min(v29, worldChatTop or 1e999))))))

				local v30 = not object.OnScreenKeyboardVisible and 0 or object.OnScreenKeyboardSize.Y

				local v31 = math.min(v29, worldChatTop == nil and 1e999 or worldChatTop + v30)
				rect = Rect.new(
					vector2,
					Vector2.new(v28, (math.max(v31, (math.min(v29, vector2.Y + (v29 - vector2.Y) * 0.3)))))
				)
			end

			if v27 == v10 and viewportSize == v11 and state.FieldOfView == fieldOfView then
				total += p4
			else
				v10 = v27
				v11 = viewportSize
				fieldOfView = state.FieldOfView
				total = 0
				v12 = true
			end

			local focusRequest = data.getFocusRequest()

			if focusRequest == nil then
				position = nil
				model = nil
				v8 = false
				v9 = nil
			end

			local v28

			if focusRequest == nil then
				v28 = false
			else
				v28 = focusRequest.token ~= v4
			end

			if v28 and focusRequest ~= nil then
				v4 = focusRequest.token
				v9 = nil
				position = focusRequest.position
				v7 = focusRequest.radius
				model = focusRequest.model
				v8 = true
				flag = false
				v12 = true
				v13 = nil
				v14 = nil
				total = 0
			end

			local v29

			if v27 == nil then
				v29 = false
			else
				v29 = not data.getIsChatOpen() or worldChatTop ~= nil or worldChatLeft ~= nil
			end

			if position ~= nil and v29 and v8 and v12 and total >= 0.1 then
				v12 = false
				v13 = nil
				v14 = nil
				local target

				if flag then
					local v30 = position
					local v31

					if v9 == nil then
						v31 = state.CFrame
					else
						v31 = v9.target
					end

					target = getRecenteredCFrame(v30, v31, v27, viewportSize, state.FieldOfView)
				else
					target = getFocusCFrame(
						position,
						v7,
						rect,
						viewportSize,
						state.FieldOfView,
						model,
						worldChatTop ~= nil or worldChatLeft ~= nil
					)
				end

				if target ~= nil then
					flag = true
					v9 = { start = state.CFrame, target = target, elapsed = 0 }
				end
			end

			if v9 ~= nil then
				v9.elapsed += p4
				local v30 = math.clamp(v9.elapsed / 0.25, 0, 1)
				local v31 = v30 * v30 * (3 - v30 * 2)
				local cframe

				if v30 == 1 then
					cframe = v9.target
				else
					cframe = v9.start:Lerp(v9.target, v31)
				end

				state.CFrame = cframe

				v5, v6 = state.CFrame:ToEulerAnglesYXZ()

				if v30 == 1 then
					v9 = nil
				end
			end

			local setWorldCameraSettling = data.setWorldCameraSettling

			if FFlagBuildExperienceWorldJoystick and p2 ~= nil and setWorldCameraSettling ~= nil then
				reportSettling(setWorldCameraSettling)
			end

			local inputBlocked = isInputBlocked() -- inferred equivalent call
			teamCreateFreeCamera.Enabled = not (inputBlocked or isChatUsingInput())

			if teamCreateFreeCamera.Enabled then
				local mouseBehavior

				if v25:GetState() then
					mouseBehavior = Enum.MouseBehavior.LockCurrentPosition
				else
					mouseBehavior = Enum.MouseBehavior.Default
				end

				object.MouseBehavior = mouseBehavior

				local v30 = v26:GetState() * p4

				if v30.Magnitude > 0 then
					v8 = false
					v9 = nil
				end

				v6 += v30.X
				v5 = math.clamp(v5 + v30.Y, -1.5676547341413067, 1.5676547341413067)

				local cframe = CFrame.fromEulerAnglesYXZ(v5, v6, 0)
				local v31 = p4 * 50 * (v24:GetState() and 5 or 1)
				local state2 = v22:GetState()
				local v32 = state.CFrame.Position + (cframe.RightVector * state2.X + cframe.LookVector * state2.Y + Vector3.new(0, 1, 0) * v23:GetState()) * v31

				if FFlagBuildExperienceWorldJoystick and p2 ~= nil then
					local combineMove = joystickMath.combineMove(state2, p2.getMove())
					local v34 = math.clamp(v23:GetState() + p2.getElevate(), -1, 1)
					v32 = state.CFrame.Position + (cframe.RightVector * combineMove.X + cframe.LookVector * combineMove.Y + Vector3.new(0, 1, 0) * v34) * v31
				end

				if v32 ~= state.CFrame.Position then
					v8 = false
					v9 = nil
				end

				state.CFrame = CFrame.new(v32) * cframe
			else
				if inputBlocked then
					v13 = nil
					v14 = nil
				end

				object.MouseBehavior = Enum.MouseBehavior.Default
			end
		end,
		destroy = function()
			flag2 = true
			teamCreateFreeCamera:Destroy()
			v9 = nil
			v13 = nil
			v14 = nil
			table.clear(v15)

			if FFlagBuildExperienceWorldJoystick and inputChangedConnection ~= nil then
				inputChangedConnection:Disconnect()
				endLook() -- inferred equivalent call
			end

			if FFlagBuildExperienceWorldJoystick and windowFocusReleasedConnection ~= nil then
				windowFocusReleasedConnection:Disconnect()
			end

			touchStartedConnection:Disconnect()
			touchEndedConnection:Disconnect()
			touchPanConnection:Disconnect()
			touchPinchConnection:Disconnect()
			object.MouseBehavior = Enum.MouseBehavior.Default
		end
	}
end

return createTeamCreateFreeCamera
