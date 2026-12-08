local ModelViewport = script:FindFirstAncestor("ModelViewport")
local parent = ModelViewport.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Constants = require(ModelViewport.Constants)
require(ModelViewport.Types)

local function bindCurrentCamera(current, currentCamera) -- 2 equivalent calls inferred from this helper
	if current and currentCamera then
		current.CurrentCamera = currentCamera
	end
end

local function notifySceneChanged(sceneRefs) -- 2 equivalent calls inferred from this helper
	local current = sceneRefs.onSceneChanged and sceneRefs.onSceneChanged.current

	if current then
		current()
	end
end

local function ModelViewportView(props)
	local sceneRefs = props.sceneRefs
	local inputHandlers = props.inputHandlers
	local lighting = props.lighting or Constants.DefaultLighting

	local ref = React.useCallback(function(current)
		sceneRefs.viewportFrame.current = current
		bindCurrentCamera(current, sceneRefs.camera.current) -- inferred equivalent call
		notifySceneChanged(sceneRefs) -- inferred equivalent call
	end, { sceneRefs })

	local ref2 = React.useCallback(function(current)
		sceneRefs.camera.current = current
		bindCurrentCamera(sceneRefs.viewportFrame.current, current) -- inferred equivalent call
		notifySceneChanged(sceneRefs) -- inferred equivalent call
	end, { sceneRefs })

	local createElement = React.createElement
	local view = Foundation.View
	local v = {
		Size = props.Size,
		tag = {
			["size-full"] = props.Size == nil
		},
		LayoutOrder = props.LayoutOrder,
		testId = props.testId
	}
	local v2 = {
		Viewport = React.createElement("ViewportFrame", {
			Size = UDim2.fromScale(1, 1),
			ZIndex = 1,
			BackgroundColor3 = props.backgroundColor3,
			BackgroundTransparency = props.backgroundTransparency or 1,
			BorderSizePixel = 0,
			Ambient = lighting.ambient,
			LightColor = lighting.lightColor,
			LightDirection = lighting.lightDirection,
			Active = inputHandlers ~= nil,
			Selectable = false,
			[React.Event.InputBegan] = inputHandlers and inputHandlers.onInputBegan,
			[React.Event.InputChanged] = inputHandlers and inputHandlers.onInputChanged,
			[React.Event.InputEnded] = inputHandlers and inputHandlers.onInputEnded,
			[React.Event.TouchPinch] = inputHandlers and inputHandlers.onTouchPinch,
			ref = ref
		}, {
			WorldModel = React.createElement("WorldModel", { ref = sceneRefs.worldModel }),
			Camera = React.createElement("Camera", {
				CameraType = Enum.CameraType.Scriptable,
				ref = ref2
			})
		}),
		Overlay = 0
	}
	local overlay

	if props.children then
		overlay = React.createElement(Foundation.View, { tag = "size-full", ZIndex = 2 }, props.children)
	end

	v2.Overlay = overlay
	return createElement(view, v, v2)
end

return ModelViewportView
