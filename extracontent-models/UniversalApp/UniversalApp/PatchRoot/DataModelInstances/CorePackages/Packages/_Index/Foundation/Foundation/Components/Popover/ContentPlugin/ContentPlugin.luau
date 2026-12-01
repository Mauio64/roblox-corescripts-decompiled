local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)
local ReactRoblox = require(parent.ReactRoblox)

local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local PluginPopoverParentContext = require(Foundation.Providers.StudioPanels.PluginPopoverParentContext)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverArrow = require(script.Parent.Parent.PopoverArrow)
require(script.Parent.Parent.Content)
local PopoverContext = require(script.Parent.Parent.PopoverContext)
local PopoverShadow = require(script.Parent.Parent.PopoverShadow)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local getPanelPosition = require(script.Parent.getPanelPosition)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local usePanel = require(Foundation.Providers.StudioPanels.usePanel)
local usePanelsContext = require(Foundation.Providers.StudioPanels.usePanelsContext)
local StyleSheetContext = require(Foundation.Providers.Style.StyleSheetContext)
local useStyleSheet = StyleSheetContext.useStyleSheet
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local Logger = require(Foundation.Utility.Logger)
local Radius = require(Foundation.Enums.Radius)
require(Foundation.Utility.Plugin.StudioUri)
local View = require(Foundation.Components.View)
local elevation = require(Foundation.Providers.Elevation.elevation)
local positioning = require(script.Parent.Parent.positioning)
local useArrowPosition = require(script.Parent.useArrowPosition)
local useElevation = require(Foundation.Providers.Elevation.useElevation)
require(Foundation.Components.Popover.useFloating)
local usePluginAnchor = require(script.Parent.usePluginAnchor)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)

local isPointInGuiObjectBounds = require(Foundation.Utility.isPointInGuiObjectBounds)

local ElevationProvider = require(Foundation.Providers.Elevation.ElevationProvider)
local ElevationOwnerScope = ElevationProvider.ElevationOwnerScope

require(Foundation.Providers.StudioPanels.Types)
local v

if Flags.FoundationPluginShadowSize then
	v = Constants.PLUGIN_SHADOW_SIZE
else
	v = Constants.SHADOW_SIZE
end

local v2 = {
	side = PopoverSide.Bottom,
	align = PopoverAlign.Center,
	hasArrow = true,
	radius = Radius.Medium
}

local v3 = {
	[Radius.Small] = "radius-small",
	[Radius.Medium] = "radius-medium",
	[Radius.Circle] = "radius-circle"
}

local function PopoverContentPlugin(p, p2)
	local v4 = withDefaults(p, v2)

	local v5 = usePanelsContext()
	local v6 = React.useContext(PluginPopoverParentContext)
	local id = v6.id

	local v7 = React.useContext(PopoverContext)
	local styleSheet = useStyleSheet()
	local v8 = useTokens()

	local owner = useElevation(ElevationLayer.Popover, { stackAboveOwner = true })
	local relativeIndex = elevation.getRelativeIndex(owner)

	local state, setState = React.useState(nil)
	local ref

	if Flags.FoundationPopoverPluginSettleRenders then
		ref = React.useRef(nil)
	else
		ref = nil
	end

	local ref3

	if Flags.FoundationPopoverPluginSettleRenders then
		ref3 = React.useCallback(function(current)
			ref.current = current
			setState(current)
		end, {})
	end

	React.useImperativeHandle(p2, function()
		return state
	end, { state })

	local parent2 = useOverlay()

	local v9 = React.useMemo(function()
		local popoverPluginContainer = Instance.new("Frame")
		popoverPluginContainer.Name = "PopoverPluginContainer"
		popoverPluginContainer.BackgroundTransparency = 1
		popoverPluginContainer.BorderSizePixel = 0
		popoverPluginContainer.ClipsDescendants = false
		popoverPluginContainer.Position = UDim2.fromOffset(-10000, -10000)
		return popoverPluginContainer
	end, {})
	React.useEffect(function()
		return function()
			v9:Destroy()
		end
	end, { v9 })

	local size, v10 = React.useBinding(UDim2.new())
	local contentSize, v11 = React.useBinding(UDim2.new())
	local state2, setState2 = React.useState(nil)

	local size_200 = v8.Size.Size_200
	local v12 = size_200 * 1.4142135623730951 / 2
	local backgroundStyle = v4.backgroundStyle or v8.Color.Surface.Surface_100
	local v13

	if v4.side then
		v13 = v4.side
	else
		v13 = PopoverSide.Bottom
	end

	local position

	if v4.align then
		position = v4.align
	else
		position = PopoverAlign.Center
	end

	local offset = type(v13) ~= "table" and 0 or v13.offset
	local offset2 = type(position) ~= "table" and 0 or position.offset
	local position2

	if type(v13) == "table" then
		position2 = v13.position
	else
		position2 = v13
	end

	if type(position) == "table" then
		position = position.position
	end

	local v14 = position == PopoverAlign.Center and 0.5 or position == PopoverAlign.End and 1 or 0

	local anchorUri = v7.anchorUri
	local v15 = usePluginAnchor(v7.anchor, anchorUri)
	local v16

	if v15.isVirtual then
		v16 = false
	else
		v16 = v4.hasArrow
	end

	local ready = v7.isOpen and v15.isReady and v6.ready
	local v17 = ready and parent2 ~= nil
	local v18 = v17 and state2 == nil
	local v19

	if Flags.FoundationPopoverPluginSettleRenders then
		local state3, setState3 = React.useState(false)

		if v4.keepMounted and v17 and not state3 then
			setState3(true)
		end

		if v4.keepMounted == true then
			v19 = state3 and not v17
		else
			v19 = false
		end
	else
		v19 = false
	end

	if Flags.FoundationPopoverPluginSettleRenders then
		React.useLayoutEffect(function()
			if not ready then
				setState2(nil)
			end
		end, { ready })
	else
		React.useEffect(function()
			if not ready then
				setState2(nil)
			end
		end, { ready })
	end

	local useCallback = React.useCallback
	local function fn(p3)
		if not (Flags.FoundationPopoverRecomputeContentSize or v18) then
			return
		end

		local absoluteSize = p3.AbsoluteSize

		if absoluteSize.X > 0 and absoluteSize.Y > 0 then
			setState2(absoluteSize)
		end
	end

	local v20

	if not Flags.FoundationPopoverRecomputeContentSize then
		v20 = v18
	end

	local onAbsoluteSizeChanged = useCallback(fn, { v20 })
	local position3

	if Flags.FoundationPopoverPluginSettleRenders then
		position3 = React.useMemo(function()
			return getPanelPosition(
				{ position = position2, offset = offset },
				{ position = position, offset = offset2 },
				nil,
				v,
				not v16 and 0 or v12
			)
		end, { position2, offset, position, offset2, v16, v12 })
	else
		position3 = React.useMemo(function()
			return getPanelPosition(v13, v4.align or PopoverAlign.Start, nil, v, not v16 and 0 or v12)
		end, { v13, v4.align, v16, v12 })
	end

	local registerPanelAsync = React.useCallback(
		function(p3, p4, callback, p5: number?, p6: string?, flag: boolean?, vector2: Vector2?)
			local registerPopoverAsync = v5.registerPopoverAsync

			if not Flags.FoundationPopoverPluginFocusable then
				flag = nil
			end

			if not Flags.FoundationPopoverPluginPoolReclaim then
				vector2 = nil
			end

			return registerPopoverAsync(p3, p4, callback, p5, p6, flag, vector2)
		end,
		{ v5.registerPopoverAsync }
	)

	local ref2 = React.useRef(false)
	React.useEffect(function()
		if not (v4.onPressedOutside or ref2.current) then
			ref2.current = true
			Logger:warning("PopoverContent rendered in a plugin context without onPressedOutside. In Studio, the QWidget popup will close on focus loss, but the parent's isOpen state will not update. Provide onPressedOutside to stay in sync.")
		end
	end, { v4.onPressedOutside })

	local onClose = React.useCallback(function()
		if v4.onPressedOutside then
			if
				Flags.FoundationPopoverClickOutsideInGuiShadow
				and typeof(v7.anchor) == "Instance"
				and v7.anchor.GuiState ~= Enum.GuiState.Idle
			then
				return
			end

			v4.onPressedOutside()
		end
	end, { v4.onPressedOutside, v7.anchor })

	local depth = relativeIndex == nil and 0 or relativeIndex
	local v21

	if Flags.FoundationPopoverPluginPoolReclaim and state2 then
		v21 = positioning.calculatePopoverBounds(position2, offset, offset2, not v16 and 0 or v12, state2) + Vector2.new(v * 2, v * 2)
	else
		v21 = nil
	end

	local isOpen

	if Flags.FoundationPopoverPluginPoolReclaim and ready then
		isOpen = v21 ~= nil
	else
		isOpen = ready
	end

	local v22 = {
		isOpen = isOpen,
		onClose = onClose,
		anchorUri = v15.uri,
		registerPanelAsync = registerPanelAsync,
		position = position3,
		depth = depth,
		parentPopoverId = id,
		isFocusable = 0,
		initialSize = 0
	}
	local isFocusable

	if Flags.FoundationPopoverPluginFocusable then
		isFocusable = v4.isFocusable
	end

	v22.isFocusable = isFocusable
	local initialSize

	if Flags.FoundationPopoverPluginPoolReclaim then
		initialSize = v21
	end

	v22.initialSize = initialSize
	local v23 = usePanel(v22)

	React.useEffect(function()
		if not Flags.FoundationPopoverClickOutsideInGuiShadow then
			return
		end

		if v23 and v23.container and v4.onPressedOutside then
			local inputBeganConnection = v23.container.InputBegan:Connect(function(input)
				if not (input.UserInputType == Enum.UserInputType.MouseButton1 and state) then
					return
				end

				if not isPointInGuiObjectBounds(state, (Vector2.new(input.Position.X, input.Position.Y))) then
					v4.onPressedOutside()
				end
			end)
			return function()
				inputBeganConnection:Disconnect()
			end
		end
	end, { v23, state, v4.onPressedOutside })

	if not Flags.FoundationPopoverPluginSettleRenders then
		React.useLayoutEffect(function()
			if not v18 or state == nil then
				return
			end

			local absoluteSize = state.AbsoluteSize

			if absoluteSize.X > 0 and absoluteSize.Y > 0 then
				setState2(absoluteSize)
			end
		end, { v18, state })
	end

	local v24

	if Flags.FoundationPopoverPluginPoolReclaim then
		v24 = nil
	else
		v24 = React.useMemo(function()
			if state2 then
				return positioning.calculatePopoverBounds(position2, offset, offset2, not v16 and 0 or v12, state2) + Vector2.new(v * 2, v * 2)
			end

			return nil
		end, { state2, position2, offset, offset2, v16, v12 })
	end

	local useLayoutEffect = React.useLayoutEffect
	local function fn2()
		local v25

		if Flags.FoundationPopoverPluginPoolReclaim then
			v25 = v21
		else
			v25 = v24
		end

		if state2 == nil or v25 == nil then
			v11(UDim2.new())
			v10(UDim2.new())
		else
			v11(UDim2.fromOffset(state2.X, state2.Y))
			v10(UDim2.fromOffset(v25.X, v25.Y))

			if v23 then
				v23.setSizeAsync(v25)
			end
		end
	end

	local v25

	if Flags.FoundationPopoverPluginPoolReclaim then
		v25 = v21
	else
		v25 = v24
	end

	useLayoutEffect(fn2, { state2, v25, v23 })

	local useLayoutEffect2 = React.useLayoutEffect
	local function fn3()
		if v19 and parent2 then
			v9.Visible = false
			v9.Position = UDim2.fromOffset(-10000, -10000)
			v9.Parent = parent2
		else
			if not v17 then
				v9.Parent = nil
				return
			end

			if Flags.FoundationPopoverPluginSettleRenders then
				v9.Visible = true
			end

			local v26

			if Flags.FoundationPopoverPluginPoolReclaim then
				v26 = v21
			else
				v26 = v24
			end

			if v23 and v26 then
				v9.AutomaticSize = Enum.AutomaticSize.None
				v9.Size = UDim2.fromOffset(v26.X, v26.Y)
				v9.Position = UDim2.new()
				v9.Parent = v23.container
			else
				v9.AutomaticSize = Enum.AutomaticSize.XY
				v9.Size = UDim2.new()
				v9.Position = UDim2.fromOffset(-10000, -10000)
				v9.Parent = parent2
			end
		end
	end

	local v26

	if Flags.FoundationPopoverPluginPoolReclaim then
		v26 = v21
	else
		v26 = v24
	end

	useLayoutEffect2(fn3, { v17, parent2, v23, v26, v9, v19, v4.keepMounted })

	if Flags.FoundationPopoverPluginSettleRenders then
		React.useLayoutEffect(function()
			local current = ref.current

			if not v18 or current == nil then
				return
			end

			local absoluteSize = current.AbsoluteSize

			if absoluteSize.X > 0 and absoluteSize.Y > 0 then
				setState2(absoluteSize)
			end
		end, { v18, state })
	end

	local v27

	if not (v15.isVirtual or typeof(v7.anchor) ~= "Instance") then
		v27 = v7.anchor
	end

	local position4 = useArrowPosition(contentSize, position2, v4.radius, v14, v12, v27)
	local ready2

	if v23 == nil then
		ready2 = false
	else
		local v28

		if Flags.FoundationPopoverPluginPoolReclaim then
			v28 = v21
		else
			v28 = v24
		end

		ready2 = v28 ~= nil
	end

	local v28 = React.useMemo(function()
		local id2

		if v23 then
			id2 = v23.popoverId
		end

		return { id = id2, ready = ready2 }
	end, { v23, ready2 })
	local panel

	if (v17 or v19) and v9 then
		local createPortal = ReactRoblox.createPortal
		local createElement = React.createElement
		local fragment = React.Fragment
		local v29 = {
			StyleLink = React.createElement("StyleLink", { StyleSheet = styleSheet }),
			Container = 0
		}

		local createElement2 = React.createElement
		local v30

		if Flags.FoundationPopoverPluginPoolReclaim then
			v30 = v21
		else
			v30 = v24
		end

		local automaticSize

		if v30 == nil then
			automaticSize = Enum.AutomaticSize.XY
		end

		local v31

		if Flags.FoundationPopoverPluginPoolReclaim then
			v31 = v21
		else
			v31 = v24
		end

		if v31 == nil then
			size = nil
		end

		local v32 = {
			AutomaticSize = automaticSize,
			Size = size,
			testId = `{v7.testId}--container`
		}
		local v60 = {
			Shadow = React.createElement(PopoverShadow, {
				contentSize = contentSize,
				position = UDim2.fromOffset(v / 2, v / 2 + (Flags.FoundationPluginShadowSize and 0 or 2)),
				radiusTag = v3[v4.radius],
				ZIndex = 1,
				testId = `{v7.testId}--shadow`
			}),
			Arrow = 0,
			Content = 0
		}
		local arrow

		if v16 then
			arrow = React.createElement(PopoverArrow, {
				size = size_200,
				position = position4,
				ZIndex = 2,
				backgroundStyle = backgroundStyle,
				testId = `{v7.testId}--arrow`
			})
		end

		v60.Arrow = arrow

		local createElement3 = React.createElement

		local v62 = {
			tag = `auto-xy {v3[v4.radius]}`,
			Position = UDim2.fromOffset(v, v),
			ref = 0,
			onAbsoluteSizeChanged = 0,
			backgroundStyle = 0,
			ZIndex = 3,
			testId = 0
		}

		if not Flags.FoundationPopoverPluginSettleRenders then
			ref3 = setState
		end

		v62.ref = ref3

		if v19 then
			onAbsoluteSizeChanged = nil
		end

		v62.onAbsoluteSizeChanged = onAbsoluteSizeChanged
		v62.backgroundStyle = backgroundStyle

		v62.testId = `{v7.testId}--content`
		v60.Content = createElement3(
			View,
			v62,
			React.createElement(PluginPopoverParentContext.Provider, { value = v28 }, {
				Nested = React.createElement(ElevationOwnerScope, { owner = owner }, v4.children)
			})
		)
		v29.Container = createElement2(View, v32, v60)
		panel = createPortal(createElement(fragment, nil, v29), v9)
	end

	return React.createElement(React.Fragment, nil, { Anchor = v15.element, Panel = panel })
end

return React.forwardRef(PopoverContentPlugin)
