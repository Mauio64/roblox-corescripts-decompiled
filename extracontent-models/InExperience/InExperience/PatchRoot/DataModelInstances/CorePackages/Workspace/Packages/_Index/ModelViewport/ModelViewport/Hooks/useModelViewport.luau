local RunService = game:GetService("RunService")

local ModelViewport = script:FindFirstAncestor("ModelViewport")
local parent = ModelViewport.Parent

local React = require(parent.React)

local Constants = require(ModelViewport.Constants)
local RotationMode = require(ModelViewport.Enums.RotationMode)
require(ModelViewport.Types)
local createCameraController = require(ModelViewport.createCameraController)
local useModelViewportScene = require(ModelViewport.Hooks.useModelViewportScene)
local useViewportGamepadInput = require(ModelViewport.Hooks.useViewportGamepadInput)
local useViewportPointerInput = require(ModelViewport.Hooks.useViewportPointerInput)

local v = {}
local v2 = {}

local function applyCameraToScene(p, p2)
	local current = p.camera.current
	local current2 = p.viewportFrame.current

	if not (current and current2) then
		return
	end

	local absoluteSize = current2.AbsoluteSize

	if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
		return
	end

	local cameraCFrame = p2.getCameraCFrame(absoluteSize.X / absoluteSize.Y)

	if cameraCFrame then
		current.FieldOfView = p2.getFieldOfViewDeg()
		current.CFrame = cameraCFrame
	end
end

local function useModelViewport(data)
	local framing = data.framing or v
	local interaction = data.interaction or v2
	local sceneRefs = useModelViewportScene()
	local ref = React.useRef(nil)
	local ref2 = React.useRef(framing)
	ref2.current = framing
	local ref3 = React.useRef(data.onInteractionEnded)
	ref3.current = data.onInteractionEnded

	local v3 = React.useState(function()
		local v3 = nil
		local function onChanged()
			applyCameraToScene(sceneRefs, v3)

			local current = ref.current

			if v3.isTransitioning() then
				if not current then
					ref.current = RunService.RenderStepped:Connect(v3.step)
				end
			elseif current then
				current:Disconnect()
				ref.current = nil
			end
		end
		v3 = createCameraController({
			framing = framing,
			interaction = interaction,
			onChanged = onChanged
		})

		return v3
	end)

	React.useLayoutEffect(function()
		v3.setOptions(framing, interaction)
	end, { v3, framing, interaction })

	local ref4 = React.useRef(nil)
	React.useLayoutEffect(function()
		local focus = framing.focus

		if focus == ref4.current then
			v3.setModel(data.model, true)

			return
		end

		ref4.current = focus

		v3.setModel(data.model, false)
		v3.focusOn(focus, ref2.current.transition)
	end, { v3, data.model, framing.focus })

	local ref5 = React.useRef(nil)
	local ref6 = React.useRef(nil)
	local ref7 = React.useRef(nil)
	local current2 = React.useCallback(function()
		local current = sceneRefs.viewportFrame.current
		local current2 = sceneRefs.camera.current

		if current == ref5.current and current2 == ref6.current then
			return
		end

		ref6.current = current2

		if current ~= ref5.current then
			ref5.current = current

			if ref7.current then
				ref7.current:Disconnect()
				ref7.current = nil
			end

			if current then
				ref7.current = current:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
					applyCameraToScene(sceneRefs, v3)
				end)
			end
		end

		applyCameraToScene(sceneRefs, v3)
	end, { sceneRefs, v3 })

	if sceneRefs.onSceneChanged then
		sceneRefs.onSceneChanged.current = current2
	end

	React.useEffect(function()
		current2()
	end)

	React.useEffect(function()
		return function()
			if ref7.current then
				ref7.current:Disconnect()
				ref7.current = nil
			end

			if ref.current then
				ref.current:Disconnect()
				ref.current = nil
			end
		end
	end, {})

	local enabled = interaction.enabled ~= false
	local rotation = interaction.rotation or RotationMode.Yaw
	local canRotate = rotation ~= RotationMode.None
	local canZoom = interaction.zoom ~= nil
	local canPan = interaction.pan ~= nil
	local enabled2 = enabled and (canRotate or canZoom or canPan)
	local degreesPerPixel = interaction.degreesPerPixel or Constants.DefaultDegreesPerPixel

	local onEnded = React.useCallback(function()
		local state = v3.getState()
		local current = ref3.current

		if state and current then
			current(state)
		end
	end, { v3 })

	local inputHandlers = useViewportPointerInput({
		enabled = enabled2,
		canRotate = canRotate,
		canZoom = canZoom,
		canPan = canPan,
		onRotate = function(vector2: Vector2)
			v3.rotate(-vector2.X * degreesPerPixel, vector2.Y * degreesPerPixel)
		end,
		onZoom = v3.zoomBySteps,
		onPan = function(vector2: Vector2)
			local current = sceneRefs.viewportFrame.current

			if current then
				v3.panByPixels(vector2, current.AbsoluteSize)
			end
		end,
		onEnded = onEnded
	})

	useViewportGamepadInput({
		enabled = enabled and (canRotate or canZoom),
		config = interaction.gamepad,
		rotation = rotation,
		canZoom = canZoom,
		onRotate = v3.rotate,
		onZoom = v3.zoomBySteps,
		onEnded = onEnded
	})

	local reset = React.useCallback(function()
		v3.reset(ref2.current.transition)
	end, { v3 })

	local focusOn = React.useCallback(function(p, p2)
		v3.focusOn(p, p2)
	end, { v3 })

	local v4 = {
		sceneRefs = sceneRefs,
		inputHandlers = nil,
		reset = nil,
		refit = 0,
		focusOn = 0
	}

	if not enabled2 then
		inputHandlers = nil
	end

	v4.inputHandlers = inputHandlers
	v4.reset = reset
	v4.refit = v3.refit
	v4.focusOn = focusOn
	return v4
end

return useModelViewport
