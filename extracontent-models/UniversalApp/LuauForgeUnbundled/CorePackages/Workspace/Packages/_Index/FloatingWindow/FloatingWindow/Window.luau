local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FloatingWindow/React")
local ReactRoblox = require("@game/CorePackages/Workspace/Packages/_Workspace/FloatingWindow/ReactRoblox")

require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Types")
local useWindowController = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Hooks/useWindowController")

local v5 = { bottom = 0, left = 0, right = 0, top = 0 }

local function Window(props)
	local boundsInsets = props.boundsInsets or v5
	local v6 = useWindowController(props)
	local ref = React.useRef(nil)
	local v7

	if props.draggable ~= false then
		local createElement = React.createElement
		local tag = React.Tag
		local v10 = if props.testId ~= nil then `data-testid={props.testId}-drag-detector` else nil
		v7 = createElement("UIDragDetector", {
			[tag] = v10,
			BoundingUI = ref,
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset,
			[React.Event.DragContinue] = v6.onDragContinue,
			[React.Event.DragEnd] = v6.onDragEnd,
			[React.Event.DragStart] = v6.onDragStart
		})
	end

	if v7 ~= nil and props.dragInputTarget ~= nil then
		v7 = ReactRoblox.createPortal({ DragDetector = v7 }, props.dragInputTarget)
	end

	local createElement = React.createElement
	local tag = React.Tag
	local v10 = if props.testId ~= nil then `data-testid={props.testId}-screen` else nil
	local v9 = {
		[tag] = v10,
		DisplayOrder = props.displayOrder or 0,
		Name = "FloatingWindow",
		ref = ref,
		ResetOnSpawn = false,
		ScreenInsets = props.screenInsets or Enum.ScreenInsets.CoreUISafeInsets,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}

	local createElement2 = React.createElement
	local v13 = { [React.Change.AbsoluteSize] = v6.refit }
	local tag2 = React.Tag
	local v14 = if props.testId ~= nil then `data-testid={props.testId}-bounds` else nil
	v13[tag2] = v14
	v13.BackgroundTransparency = 1
	v13.BorderSizePixel = 0

	v13.Position = UDim2.fromOffset(boundsInsets.left, boundsInsets.top)
	v13.ref = v6.boundsRef
	v13.Size = UDim2.new(
		1,
		-(boundsInsets.left + boundsInsets.right),
		1,
		-(boundsInsets.top + boundsInsets.bottom)
	)

	local createElement3 = React.createElement
	local v17 = { [React.Change.AbsoluteSize] = v6.refit }
	local tag3 = React.Tag
	local v18 = if props.testId ~= nil then `data-testid={props.testId}` else nil
	v17[tag3] = v18

	v17.Active = true
	v17.AnchorPoint = Vector2.new(0.5, 0.5)
	v17.BackgroundTransparency = 1
	v17.BorderSizePixel = 0
	v17.Position = v6.position
	v17.ref = v6.windowRef
	v17.Size = props.size
	v17.Visible = v6.initialized
	return createElement("ScreenGui", v9, {
		Bounds = createElement2("Frame", v13, {
			Window = createElement3("Frame", v17, {
				DragDetector = v7,
				Content = props.children
			})
		})
	})
end

return Window
