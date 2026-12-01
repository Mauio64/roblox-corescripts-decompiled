local parent = script.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local ReactRoblox = require(parent2.ReactRoblox)

require(parent.Types)
local useWindowController = require(parent.Hooks.useWindowController)

local v = { bottom = 0, left = 0, right = 0, top = 0 }

local function Window(props)
	local boundsInsets = props.boundsInsets or v
	local v2 = useWindowController(props)
	local ref = React.useRef(nil)
	local dragDetector

	if props.draggable ~= false then
		local createElement = React.createElement
		local tag = React.Tag
		local v3

		if props.testId ~= nil then
			v3 = `data-testid={props.testId}-drag-detector`
		end

		dragDetector = createElement("UIDragDetector", {
			[tag] = v3,
			BoundingUI = ref,
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset,
			[React.Event.DragContinue] = v2.onDragContinue,
			[React.Event.DragEnd] = v2.onDragEnd,
			[React.Event.DragStart] = v2.onDragStart
		})
	end

	if dragDetector ~= nil and props.dragInputTarget ~= nil then
		dragDetector = ReactRoblox.createPortal({ DragDetector = dragDetector }, props.dragInputTarget)
	end

	local createElement = React.createElement
	local tag = React.Tag
	local v3

	if props.testId ~= nil then
		v3 = `data-testid={props.testId}-screen`
	end

	local v4 = {
		[tag] = v3,
		DisplayOrder = props.displayOrder or 0,
		Name = "FloatingWindow",
		ref = ref,
		ResetOnSpawn = false,
		ScreenInsets = props.screenInsets or Enum.ScreenInsets.CoreUISafeInsets,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}

	local createElement2 = React.createElement
	local v5 = { [React.Change.AbsoluteSize] = v2.refit }
	local tag2 = React.Tag
	local v6

	if props.testId ~= nil then
		v6 = `data-testid={props.testId}-bounds`
	end

	v5[tag2] = v6
	v5.BackgroundTransparency = 1
	v5.BorderSizePixel = 0

	v5.Position = UDim2.fromOffset(boundsInsets.left, boundsInsets.top)
	v5.ref = v2.boundsRef
	v5.Size = UDim2.new(1, -(boundsInsets.left + boundsInsets.right), 1, -(boundsInsets.top + boundsInsets.bottom))

	local createElement3 = React.createElement
	local v7 = { [React.Change.AbsoluteSize] = v2.refit }
	local tag3 = React.Tag
	local v8

	if props.testId ~= nil then
		v8 = `data-testid={props.testId}`
	end

	v7[tag3] = v8

	v7.Active = true
	v7.AnchorPoint = Vector2.new(0.5, 0.5)
	v7.BackgroundTransparency = 1
	v7.BorderSizePixel = 0
	v7.Position = v2.position
	v7.ref = v2.windowRef
	v7.Size = props.size
	v7.Visible = v2.initialized
	return createElement("ScreenGui", v4, {
		Bounds = createElement2("Frame", v5, {
			Window = createElement3("Frame", v7, {
				DragDetector = dragDetector,
				Content = props.children
			})
		})
	})
end

return Window
