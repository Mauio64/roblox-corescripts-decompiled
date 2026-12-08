local CorePackages = game:GetService("CorePackages")
local foundation = CorePackages.Packages._Index.Foundation.Foundation
local parent = foundation.Parent
local parent2 = script:FindFirstAncestor("AppBlox").Parent

local React = require(parent.React)
local ReactUtils = require(parent.ReactUtils)
local SharedFlags = require(parent2.SharedFlags)
local FFlagComposerFooter = SharedFlags.FFlagComposerFooter
local FFlagComposerHeader = SharedFlags.FFlagComposerHeader
local defineFastFlag = game:DefineFastFlag("ComposerMultiLineCaretFix", false)
local defineFastFlag2 = game:DefineFastFlag("ComposerDraftTextBindingSync", false)

local components = foundation.Components
local Divider = require(components.Divider)
local Icon = require(components.Icon)
local Padding = require(components.Padding)
local normalizeFontFace = require(foundation.Utility.normalizeFontFace)
local ScrollView = require(components.ScrollView)
require(components.Types)
local View = require(components.View)

local Constants = require(foundation.Constants)
local blendTransparencies = require(foundation.Utility.blendTransparencies)
local getBindableValue = require(foundation.Utility.getBindableValue)
local getDisabledStyle = require(foundation.Utility.getDisabledStyle)
local getMultiLineTextHeight = require(foundation.Utility.getMultiLineTextHeight)
local isPluginSecurity = require(foundation.Utility.isPluginSecurity)
local mapBindable = require(foundation.Utility.mapBindable)
local truncateTextToCursor = require(foundation.Components.InternalTextInput.truncateTextToCursor)
local composerDebug = require(script.Parent.composerDebug)
local measureTextLineCount = require(script.Parent.measureTextLineCount)
local useComposerFocusLock = require(script.Parent.useComposerFocusLock)
local useComposerKeyboardConnections = require(script.Parent.useComposerKeyboardConnections)

local useBindable = require(foundation.Utility.useBindable)
local usePreferredInput = require(foundation.Utility.usePreferredInput)
local useStyleTags = require(foundation.Providers.Style.useStyleTags)
local useTextInputVariants = require(components.TextInput.useTextInputVariants)
local useTokens = require(foundation.Providers.Style.useTokens)
local withCommonProps = require(foundation.Utility.withCommonProps)
local withDefaults = require(foundation.Utility.withDefaults)

local InputFocusBehavior = require(foundation.Enums.InputFocusBehavior)

local InputSize = require(foundation.Enums.InputSize)

local InputVariant = require(foundation.Enums.InputVariant)

local Radius = require(foundation.Enums.Radius)

local ControlState = require(foundation.Enums.ControlState)
local StateLayerAffordance = require(foundation.Enums.StateLayerAffordance)

local v = {
	size = InputSize.Large,
	variant = InputVariant.Standard,
	numLines = 1,
	testId = "--foundation-internal-text-input",
	Selectable = true
}

local memo = React.memo(React.forwardRef(function(props, ref)
	local isBoundsChecker = props.isBoundsChecker
	local isMultiLine = props.isMultiLine or isBoundsChecker

	local createElement = React.createElement

	local v2 = {}
	v2.ClearTextOnFocus = false
	v2.Selectable = false
	v2.Active = not isBoundsChecker and nil
	v2.Visible = not isBoundsChecker and nil
	v2.FontFace = normalizeFontFace(props.fontStyle.Font)
	v2.TextSize = props.fontStyle.FontSize
	v2.LineHeight = props.fontStyle.LineHeight
	local textColor

	if props.textStyle then
		textColor = props.textStyle.Color3
	end

	v2.TextColor3 = textColor
	local textTransparency

	if props.textStyle then
		textTransparency = props.textStyle.Transparency
	end

	v2.TextTransparency = textTransparency
	v2.MultiLine = isMultiLine
	v2.TextWrapped = isMultiLine
	local textYAlignment

	if isMultiLine then
		textYAlignment = Enum.TextYAlignment.Top
	else
		textYAlignment = Enum.TextYAlignment.Center
	end

	v2.TextYAlignment = textYAlignment
	v2.TextEditable = not isBoundsChecker and not props.isDisabled
	v2.PlaceholderText = props.placeholder
	local textInputType

	if isPluginSecurity() then
		textInputType = props.textInputType
	end

	v2.TextInputType = textInputType
	v2.ManualFocusRelease = props.manualFocusRelease and true or nil
	v2.ShouldEmitReturnEvents = props.shouldEmitReturnEvents and true or nil
	v2.OverlayNativeInput = props.overlayNativeInput and true or nil
	local size

	if props.Size == nil then
		size = UDim2.fromScale(1, 1)
	else
		size = props.Size
	end

	v2.Size = size
	v2.AutomaticSize = props.automaticSize
	local text

	if not isBoundsChecker then
		if typeof(props.text) == "string" then
		end

		text = props.text
	end

	v2.Text = text
	v2.ref = ref
	v2[React.Tag] = props.tag
	v2[React.Change.Text] = props.onTextChanged
	v2[React.Change.CursorPosition] = props.onCursorPositionChanged
	v2[React.Change.AbsoluteSize] = props.onAbsoluteSizeChanged
	v2[React.Event.Focused] = props.onFocusGained
	v2[React.Event.FocusLost] = props.onFocusLost
	v2[React.Event.InputChanged] = props.onInputChanged
	v2[React.Event.InputEnded] = props.onInputEnded
	return createElement("TextBox", v2, props.padding and {
		Padding = React.createElement(Padding, { value = props.padding })
	} or nil, props.children)
end))

local function InternalTextInput(p, p2)
	if p.Selectable == nil then
		p = table.clone(p)
		p.Selectable = true
	end

	local v2 = withDefaults(p, v)
	local v3 = useTokens()
	local v4 = FFlagComposerFooter and v2.footerElement ~= nil
	local v5 = FFlagComposerHeader and v2.headerElement ~= nil
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(nil)
	local ref5 = React.useRef("")
	local ref6 = React.useRef(getBindableValue(v2.text))

	local ref7 = React.useRef(nil)
	local ref8 = React.useRef(Vector2.zero)
	local ref9 = React.useRef(false)
	local ref10 = React.useRef(0)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)

	local v6 = useTextInputVariants(v3, v2.size, v2.variant, v2.radius, state2, v2.hasError)
	local container = v6.container
	local v7

	if v2.leadingElement == nil then
		if v2.trailingElement ~= nil then
			v7 = v3.Gap.XSmall
		end
	else
		v7 = v3.Gap.Small
	end

	local tag

	if v7 == nil and v2.trailingElement and typeof(container.tag) == "string" then
		tag = string.gsub(container.tag, "gap%-large", "gap-xsmall")
	else
		tag = container.tag
	end

	local v8

	if state2 and v2.variant == InputVariant.Standard and not v2.hasError then
		v8 = v3.Color.Stroke.Default
	else
		v8 = container.strokeStyle
	end

	local v9 = useStyleTags(v6.textBox.tag)

	local isDisabled = v2.isDisabled
	local ref11 = React.useRef(isDisabled)
	ref11.current = isDisabled
	local isDisabled2 = v2.isDisabled

	if isDisabled2 then
		if v2.trailingElement == nil then
			isDisabled2 = not (v4 or v5)
		else
			isDisabled2 = false
		end
	end

	local v10 = usePreferredInput()
	local state3, setState3 = React.useState(false)
	local v11 = v10 == Enum.PreferredInput.Touch
	React.useEffect(function()
		if isDisabled then
			setState3(false)
			setState2(false)
		end

		return function() end
	end, { isDisabled })

	local standard = v3.Stroke.Standard
	local v12 = math.ceil(standard) * 2
	local v13 = math.ceil(v3.Stroke.Thick) * 2

	useComposerFocusLock(isDisabled == true, { ref, ref2 })

	local disabledStyle = getDisabledStyle(v3.Color.Content.Emphasis, isDisabled)
	local fontStyle = v6.textBox.fontStyle
	local fontSize = fontStyle.FontSize
	local lineHeight = fontStyle.LineHeight

	local multiLineTextHeight = getMultiLineTextHeight(fontSize, 1, lineHeight)
	local state4, setState4 = React.useState(1)
	local state5, setState5 = React.useState(multiLineTextHeight)
	local v14 = v2.maxLines ~= nil
	local state6, setState6 = React.useState(function()
		return getBindableValue(v2.text)
	end)

	React.useEffect(function()
		composerDebug.setEnabled(v2.composerDebug == true)
		return function() end
	end, { v2.composerDebug })

	local v15 = React.useCallback(function()
		local current = ref.current or ref2.current

		if current and current.AbsoluteSize.X > 0 then
			return current.AbsoluteSize.X
		end

		return 0
	end, {})

	local v16 = React.useCallback(function(text: string)
		local v16 = measureTextLineCount({
			text = text,
			maxLines = v2.maxLines,
			singleLineHeight = multiLineTextHeight,
			layoutWidth = v15(),
			font = normalizeFontFace(fontStyle.Font),
			fontSize = fontSize
		})

		if defineFastFlag then
			setState5(getMultiLineTextHeight(fontSize, v16.unclampedLineCount, lineHeight))
		else
			local v17

			if v16.boundsY and v16.boundsY > 0 then
				v17 = math.ceil(v16.boundsY)
			else
				v17 = multiLineTextHeight
			end

			setState5((math.max(v17, v16.lineCount * multiLineTextHeight)))
		end

		return v16.lineCount
	end, { fontSize, lineHeight, fontStyle.Font, v2.maxLines, v15, multiLineTextHeight })
	local text3

	if v14 then
		text3 = v2.text
	else
		text3 = getBindableValue(v2.text)
	end

	local v17 = math.max(1, (math.floor(v2.minLines or 1)))

	if v2.maxLines then
		v17 = math.min(v17, v2.maxLines)
	end

	local v18

	if v2.maxLines then
		v18 = math.max(v17, state4)
	else
		v18 = math.max(v17, v2.numLines)
	end

	local isMultiLine = v2.alwaysMultiLine and true or v18 > 1

	React.useEffect(function()
		if not v14 then
			return function() end
		end

		local bindableValue = getBindableValue(v2.text)

		if bindableValue ~= ref6.current then
			composerDebug.log("syncFromParent", `len={utf8.len(bindableValue) or #bindableValue}`)
			ref6.current = bindableValue
			setState6(bindableValue)
			setState4(v16(bindableValue))
			task.defer(function()
				setState4(v16(bindableValue))
			end)
		end

		return function() end
	end, { v2.text, v16, v14 })

	local setSelectionStart = React.useCallback(function(selectionStart)
		if ref.current then
			ref.current.SelectionStart = selectionStart
		end

		if ref2.current then
			ref2.current.SelectionStart = selectionStart
		end
	end, {})

	local setCursorPosition = React.useCallback(function(cursorPosition)
		if ref.current then
			ref.current.CursorPosition = cursorPosition
		end

		if ref2.current then
			ref2.current.CursorPosition = cursorPosition
		end
	end, {})

	local v19 = React.useCallback(function()
		local current = ref.current or ref2.current

		if current == nil or current.Parent == nil then
			return
		end

		local v19 = utf8.len(current.Text)

		if v19 then
			setSelectionStart(0)
			setCursorPosition(v19 + 1)
		end
	end, { setSelectionStart, setCursorPosition })

	local v20 = React.useCallback(function()
		if isMultiLine and v11 and not state3 then
			if ref.current and ref.current.Parent then
				ref5.current = ref.current.Text
			end

			setState3(true)
		else
			local current = ref.current or ref2.current

			if current == nil then
				return
			end

			current:CaptureFocus()

			if v2.focusBehavior == InputFocusBehavior.Highlight then
				task.spawn(v19)
			end
		end
	end, { v19, v2.focusBehavior, isMultiLine, v11, state3 })

	local releaseFocus = React.useCallback(function()
		if ref.current then
			ref.current:ReleaseFocus()
		end

		if ref2.current then
			ref2.current:ReleaseFocus()
		end

		setState3(false)
		setState2(false)
	end, {})

	local getIsFocused = React.useCallback(function()
		local current = ref.current or ref2.current

		if current then
			return (current:IsFocused())
		end

		return nil
	end, {})

	local getSelectionStart = React.useCallback(function()
		local current = ref.current or ref2.current

		return if current then current.SelectionStart else nil
	end, {})

	local getCursorPosition = React.useCallback(function()
		local current = ref.current or ref2.current

		return if current then current.CursorPosition else nil
	end, {})

	local onActivated = React.useCallback(function()
		local current = ref.current or ref2.current

		if current then
			current.Text = ""
		end
	end, {})

	React.useImperativeHandle(p2, function()
		return {
			getIsFocused = getIsFocused,
			focus = v20,
			releaseFocus = releaseFocus,
			setHover = setState,
			getSelectionStart = getSelectionStart,
			getCursorPosition = getCursorPosition,
			setCursorPosition = setCursorPosition,
			setSelectionStart = setSelectionStart
		}
	end, {
		getCursorPosition,
		getIsFocused,
		getSelectionStart,
		v20,
		releaseFocus,
		setCursorPosition,
		setSelectionStart
	})

	local onTextChanged = React.useCallback(function(instance)
		if instance == nil or instance.Parent == nil or ref5.current ~= "" then
			return
		end

		if ref11.current then
			local text = instance.Text

			if defineFastFlag2 and v14 and text ~= "" and text ~= ref6.current then
				ref6.current = text
				setState6(text)
				setState4(v16(text))
			end
		else
			local text = instance.Text

			if ref9.current and text ~= "" or text == ref6.current then
				return
			end

			ref6.current = text

			if isMultiLine and ref3.current then
				ref3.current.Text = text
			end

			if v14 then
				setState6(text)
			end

			if v2.maxLines then
				setState4(v16(text))
				task.defer(function()
					setState4(v16(text))
				end)
			end

			v2.onChanged(text)
		end
	end, { v2.onChanged, isMultiLine, v2.maxLines, v16, v14 })

	local ref12 = React.useRef(false)

	local onInputChanged = React.useCallback(function(_, p3)
		if p3.UserInputType == Enum.UserInputType.MouseMovement then
			ref12.current = false
		end
	end, {})

	local v21 = React.useCallback(function(_, p3)
		if not ref12.current then
			return
		end

		ref12.current = false

		if p3.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end

		v19()
	end, { setSelectionStart, setCursorPosition, v19 })

	local v22 = React.useCallback(function(current: string)
		ref6.current = current

		if v14 then
			setState6(current)
		end

		if v2.maxLines then
			setState4(v16(current))
		end

		v2.onChanged(current)
	end, { v2.maxLines, v16, v2.onChanged, v14 })
	local v23

	if v2.onReturnPressed == nil then
		v23 = false
	else
		v23 = not v11
	end

	local v24 = React.useCallback(function(_, p3: string)
		if v2.onReturnPressed == nil then
			return
		end

		local now = os.clock()

		if now - ref10.current < 0.15 then
			composerDebug.log("returnSubmit", `source={p3} skipped=debounced`)
			return
		end

		composerDebug.log("returnSubmit", `source={p3}`)
		ref10.current = now
		ref9.current = true
		v2.onReturnPressed()

		task.delay(0.15, function()
			ref9.current = false
		end)
	end, { v2.onReturnPressed })

	local onReturnPressed = React.useCallback(function(_: boolean, flag: boolean)
		local current = ref.current

		if current == nil or current:IsFocused() ~= true then
			return
		end

		if not flag then
			v24(current, "UserInputService.InputBegan")
			return
		end

		local text = current.Text
		task.defer(function()
			if current.Parent == nil then
				return
			end

			local text2 = current.Text

			if text2 ~= text then
				composerDebug.log("returnNewline", "source=UserInputService.InputBegan-shift engineInserted=true")
				v22(text2)
			end
		end)
	end, { v24, v22 })

	local v25 = useComposerKeyboardConnections({
		enabled = v23 == true,
		onReturnPressed = onReturnPressed
	})

	local connect = v25.connect
	local disconnect = v25.disconnect

	local onFocusGained = React.useCallback(function()
		if isDisabled then
			return
		end

		setState2(true)

		if v2.onFocus then
			v2.onFocus()
		end

		if v23 then
			connect()
		end

		local focusBehavior = v2.focusBehavior

		if focusBehavior == InputFocusBehavior.Clear then
			if ref.current then
				ref.current.Text = ""
			end

			if ref2.current then
				ref2.current.Text = ""
			end
		elseif focusBehavior == InputFocusBehavior.Highlight then
			ref12.current = true
		end
	end, { v2.onFocus, isDisabled, v2.focusBehavior, v23, connect })

	local onInputEnded = React.useCallback(function(p3, p4)
		v21(p3, p4)
	end, { v21 })

	local onFocusLost = React.useCallback(function(p3, flag: boolean, p4)
		composerDebug.log("textBox.FocusLost", `enterPressed={flag}`)

		if v23 then
			disconnect()
		end

		setState2(false)
		ref12.current = false

		if isMultiLine then
			setState3(false)
		end

		if v2.onFocusLost then
			v2.onFocusLost(p4)
		end

		if flag and v23 then
			v24(p3, "TextBox.FocusLost")
		end
	end, { isMultiLine, v2.onFocusLost, v23, v24, disconnect })

	local onStateChanged = React.useCallback(function(p3)
		setState(p3 == ControlState.Hover)
	end, {})

	local v26 = React.useCallback(function(p3, current: Vector2)
		ref7.current = current

		if v2.onDragStarted then
			v2.onDragStarted(p3, current)
		end
	end, { v2.onDragStarted })

	local v27 = React.useCallback(function(p3, vector2: Vector2)
		if v2.onDrag then
			v2.onDrag(p3, vector2)
		end
	end, { v2.onDrag })

	local v28 = React.useCallback(function(p3, vector2: Vector2)
		if ref7.current == vector2 then
			v20()
		else
			releaseFocus()
			setState2(false)
		end

		ref7.current = nil

		if v2.onDragEnded then
			v2.onDragEnded(p3, vector2)
		end
	end, { v2.onDragEnded, v20, releaseFocus })
	local v29

	if v2.maxLines then
		v29 = getMultiLineTextHeight(fontSize, v2.maxLines, lineHeight)
	else
		v29 = nil
	end

	local multiLineTextHeight2 = getMultiLineTextHeight(fontSize, v17, lineHeight)
	local v30 = React.useMemo(function()
		if v2.maxLines then
			return (math.clamp(math.max(multiLineTextHeight2, state5), multiLineTextHeight2, v29))
		end

		return getMultiLineTextHeight(fontSize, v18, lineHeight)
	end, { v2.maxLines, multiLineTextHeight2, state5, v29, fontSize, v18, lineHeight })

	local v31 = React.useMemo(function()
		local multiLineTextHeight3 = getMultiLineTextHeight(fontSize, 1, lineHeight)
		local v31 = multiLineTextHeight3 + math.round(math.round((container.minHeight - v12 - multiLineTextHeight3) * 2) / 2) + v12
		return UDim.new(0, (math.ceil(v31 / 2)))
	end, { container.minHeight, v12, fontSize, lineHeight })

	local v32 = React.useMemo(function()
		if v2.maxLines then
			return v31
		end

		if v2.radius == Radius.Circle then
			return UDim.new(0, (math.ceil(container.minHeight / 2)))
		end

		return nil
	end, { v2.maxLines, v31, container.minHeight, v2.radius })

	local cursor = React.useMemo(function()
		local radius

		if v32 then
			radius = v32
		else
			radius = UDim.new(0, container.radius)
		end

		return { radius = radius, offset = v3.Stroke.Thick, borderWidth = v3.Stroke.Thick }
	end, { v3, container.radius, v32 })

	local useMemo = React.useMemo
	local function fn()
		local v53 = math.round((container.minHeight - v12 - getMultiLineTextHeight(fontSize, 1, lineHeight)) * 2) / 2

		local udim = UDim.new(0, (math.floor(v53 / 2)))
		local udim2 = UDim.new(0, (math.ceil(v53 / 2)))

		if FFlagComposerFooter and v4 then
			local v54 = math.min(v3.Size.Size_100, udim2.Offset)
			udim += UDim.new(0, v54)
			udim2 -= UDim.new(0, v54)
		end

		local v54 = v30 + math.round(v53)
		local v55 = v54 + v12

		return { top = udim, bottom = udim2, left = UDim.new(0, 0), right = UDim.new(0, 0) }, v55, v54
	end

	local minHeight = container.minHeight
	local v54

	if FFlagComposerFooter then
		v54 = v4
	end

	local v55

	if FFlagComposerFooter then
		v55 = v3
	end

	local v56, v57, v58 = useMemo(fn, { minHeight, v12, v13, fontSize, v30, lineHeight, v54, v55 })

	local v59 = v56.bottom.Offset + v56.top.Offset
	local v60

	if isMultiLine then
		if v2.maxLines == nil then
			v60 = false
		else
			v60 = not state3
		end
	else
		v60 = isMultiLine
	end

	local textPaddingOnParent = v2.textPaddingOnParent == true
	local v61 = textPaddingOnParent and v60
	local v62 = textPaddingOnParent and not v61
	local padding

	if not textPaddingOnParent then
		padding = v56
	end

	local v64

	if textPaddingOnParent then
		v64 = v30
	else
		v64 = v30 + v59
	end

	local v65

	if textPaddingOnParent then
		v65 = state5
	else
		v65 = state5 + v59
	end

	local v66

	if v60 then
		v66 = math.max(v64, v65)
	else
		v66 = v64
	end

	local v67

	if v62 then
		v67 = v66 + v59
	else
		v67 = v66
	end

	local udim = UDim2.new(1, 0, 0, v66)
	local udim2 = UDim2.new(1, 0, 0, v64)

	React.useEffect(function()
		if v2.maxLines then
			composerDebug.log("layout", `lineCount={v18} borderFrameHeight={v57}`)
		end

		return function() end
	end, { v18, v57, v2.maxLines })

	local layout = React.useMemo(function()
		if not isMultiLine then
			return nil
		end

		local v69 = { FillDirection = Enum.FillDirection.Vertical, ItemLineAlignment = 0 }
		local itemLineAlignment

		if v2.maxLines == nil then
			itemLineAlignment = Enum.ItemLineAlignment.Center
		else
			itemLineAlignment = Enum.ItemLineAlignment.Start
		end

		v69.ItemLineAlignment = itemLineAlignment
		return v69
	end, { isMultiLine, v2.maxLines })

	local scroll = React.useMemo(function()
		if isMultiLine then
			return {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromOffset(0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y,
				VerticalScrollBarInset = Enum.ScrollBarInset.Always
			}
		end

		return nil
	end, { isMultiLine })

	local v70 = React.useCallback(function(p3)
		local current = ref4.current
		local current2 = ref3.current

		if current == nil or current2 == nil then
			return
		end

		local v71 = p3.TextSize * p3.LineHeight
		local y = current.CanvasPosition.Y

		current2.Text = truncateTextToCursor(p3)
		local y2 = current2.TextBounds.Y

		local v72 = y - v56.top.Offset + v56.bottom.Offset

		local v73 = y + current.AbsoluteSize.Y - v56.top.Offset - v56.bottom.Offset

		if y2 - v71 < v72 then
			current.CanvasPosition += Vector2.new(0, y2 - v71 - v72)
		end

		if v73 < y2 then
			current.CanvasPosition += Vector2.new(0, y2 - v73)
		end
	end, { v56 })
	local onAbsoluteSizeChanged

	if defineFastFlag then
		onAbsoluteSizeChanged = React.useCallback(function(object)
			if not object:IsFocused() then
				return
			end

			object.CursorPosition = object.CursorPosition
			v70(object)
		end, { v70 })
	end

	local scrollingFrameRef = React.useCallback(function(current)
		if current == nil then
			return
		end

		ref4.current = current
		current.ClipsDescendants = true
		current.CanvasPosition = ref8.current
	end, {})

	local v73 = React.useCallback(function(object)
		if object then
			object.Text = ref5.current
			ref5.current = ""
			task.delay(0, function()
				if object.Parent ~= nil then
					object:CaptureFocus()
				end
			end)
		end
	end, {})

	local onCanvasPositionChanged = React.useCallback(function(p3)
		ref8.current = p3.CanvasPosition
	end, {})

	local dragDetector = React.useMemo(function()
		if not (v2.onDragStarted or v2.onDrag or v2.onDragEnded) then
			return nil
		end

		return React.createElement("UIDragDetector", {
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			[React.Event.DragStart] = v26,
			[React.Event.DragContinue] = v27,
			[React.Event.DragEnd] = v28,
			Enabled = not (state2 or isDisabled)
		})
	end, { v26, v27, v28, state2, isDisabled, v2.onDragStarted, v2.onDrag, v2.onDragEnded })
	local v76

	if v2.horizontalPadding then
		v76 = v2.horizontalPadding.left or UDim.new(0, 0)
	else
		v76 = UDim.new(0, 0)
	end

	local left = useBindable(v76)
	local v78

	if v2.horizontalPadding then
		v78 = v2.horizontalPadding.right or UDim.new(0, 0)
	else
		v78 = UDim.new(0, 0)
	end

	local right = useBindable(v78)

	local position = React.useMemo(function()
		if v2.hasClearButton then
			return (UDim2.fromOffset(0, (container.minHeight - v3.Stroke.Standard) / 2))
		end

		return nil
	end, { v2.hasClearButton, container.minHeight, v3.Stroke.Standard })

	local ref13 = ReactUtils.useComposedRef(ref2, v73)

	local layout2 = v7 ~= nil
		and {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, v7),
			SortOrder = Enum.SortOrder.LayoutOrder
		}
		or nil

	local createElement = React.createElement

	local v83 = {
		Size = UDim2.new(1, 0, 0, v57),
		AutomaticSize = 0,
		selection = 0,
		cursor = 0,
		stroke = 0,
		cornerRadius = 0,
		padding = 0,
		onActivated = 0,
		onStateChanged = 0,
		isDisabled = 0,
		backgroundStyle = 0,
		stateLayer = 0,
		layout = 0,
		tag = 0,
		testId = 0
	}
	local automaticSize

	if FFlagComposerFooter then
		automaticSize = Enum.AutomaticSize.Y
	end

	v83.AutomaticSize = automaticSize
	v83.selection = {
		Selectable = v2.Selectable and not isDisabled,
		NextSelectionUp = v2.NextSelectionUp,
		NextSelectionDown = v2.NextSelectionDown,
		NextSelectionLeft = v2.NextSelectionLeft,
		NextSelectionRight = v2.NextSelectionRight
	}

	v83.cursor = cursor
	local stroke

	if v8 and container.strokeThickness then
		stroke = { Color = v8.Color3, Transparency = 0, Thickness = 0, BorderStrokePosition = 0 }
		local transparency

		if isDisabled then
			transparency = blendTransparencies(v8.Transparency, Constants.DISABLED_TRANSPARENCY)
		else
			transparency = v8.Transparency
		end

		stroke.Transparency = transparency

		stroke.Thickness = container.strokeThickness
		local borderStrokePosition

		if state2 or state then
			borderStrokePosition = Enum.BorderStrokePosition.Center
		else
			borderStrokePosition = Enum.BorderStrokePosition.Inner
		end

		stroke.BorderStrokePosition = borderStrokePosition
	end

	v83.stroke = stroke
	local cornerRadius

	if FFlagComposerFooter and not v32 then
		local v88

		if v2.radius then
			v88 = v3.Radius[v2.radius]
		else
			v88 = container.radius
		end

		cornerRadius = UDim.new(0, v88)
	else
		cornerRadius = v32
	end

	v83.cornerRadius = cornerRadius
	local padding2

	if FFlagComposerFooter then
		padding2 = {
			left = UDim.new(0, standard),
			right = UDim.new(0, standard),
			top = UDim.new(0, standard),
			bottom = UDim.new(0, standard)
		}
	else
		padding2 = {
			left = left:map(function(p3)
				return UDim.new(0, standard) + p3
			end),
			right = 0,
			top = 0,
			bottom = 0
		}
		local right2

		if v2.trailingElement == nil and v2.hasClearButton then
			right2 = UDim.new(0, standard)
		else
			right2 = right:map(function(p3)
				return UDim.new(0, standard) + p3
			end)
		end

		padding2.right = right2

		padding2.top = UDim.new(0, standard)
		padding2.bottom = UDim.new(0, standard)
	end

	v83.padding = padding2
	local onActivated2

	if not isDisabled then
		onActivated2 = v20
	end

	v83.onActivated = onActivated2
	v83.onStateChanged = onStateChanged
	v83.isDisabled = isDisabled2
	local backgroundStyle

	if container.bgStyle then
		backgroundStyle = getDisabledStyle({
			Color3 = container.bgStyle.Color3,
			Transparency = v2.backgroundGradient and 0 or container.bgStyle.Transparency
		}, isDisabled2)
	end

	v83.backgroundStyle = backgroundStyle

	v83.stateLayer = { affordance = StateLayerAffordance.None }
	v83.layout = FFlagComposerFooter
		and { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder }
		or layout2

	v83.tag = FFlagComposerFooter and "col" or tag
	v83.testId = `{v2.testId}--outer-container`
	local v90 = withCommonProps(v2, v83)

	local v91 = {
		DragDetector = dragDetector,
		Background = v2.backgroundGradient,
		Header = 0,
		InputRow = 0,
		Footer = 0
	}
	local header

	if v5 then
		header = React.createElement(React.Fragment, nil, {
			Content = React.createElement(
				View,
				{ LayoutOrder = -1, tag = "size-full-0 auto-y", testId = `{v2.testId}--header` },
				v2.headerElement
			),
			Divider = React.createElement(Divider, {
				LayoutOrder = 0,
				testId = `{v2.testId}--header-divider`
			})
		})
	end

	v91.Header = header

	local createElement2 = React.createElement
	local v93 = if FFlagComposerFooter then View else React.Fragment
	local v94

	if FFlagComposerFooter then
		v94 = {
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, v58),
			layout = layout2,
			padding = 0,
			tag = 0,
			testId = 0
		}

		if v2.trailingElement == nil and v2.hasClearButton then
			right = UDim.new(0, 0)
		end

		v94.padding = { left = left, right = right }

		v94.tag = tag
		v94.testId = `{v2.testId}--input-row`
	end

	local leading

	if v2.leadingElement then
		local createElement3 = React.createElement
		local groupTransparency

		if isDisabled2 then
			groupTransparency = Constants.DISABLED_TRANSPARENCY
		end

		leading = createElement3(
			View,
			{
				GroupTransparency = groupTransparency,
				LayoutOrder = 1,
				tag = "col align-y-bottom self-stretch size-0-full auto-x",
				testId = `{v2.testId}--leading`
			},
			v2.leadingElement
		)
	end

	local createElement3 = React.createElement
	local v97 = if isMultiLine then ScrollView else View
	local testId

	if FFlagComposerFooter then
		testId = `{v2.testId}--viewport`
	end

	local padding3

	if v61 then
		padding3 = v56
	end

	if not isMultiLine then
		onCanvasPositionChanged = nil
	end

	if not isMultiLine then
		scrollingFrameRef = nil
	end

	local createElement4 = React.createElement
	local size

	if v60 then
		size = UDim2.new(1, 0, 0, v67)
	end

	local v102 = {
		Size = size,
		tag = {
			["fill size-full"] = not v60
		},
		padding = 0,
		selection = 0,
		onActivated = 0,
		stateLayer = 0
	}
	local padding4

	if v62 then
		padding4 = v56
	end

	v102.padding = padding4
	v102.selection = { Selectable = false }
	local onActivated3

	if not isDisabled then
		onActivated3 = v20
	end

	v102.onActivated = onActivated3
	v102.stateLayer = { affordance = StateLayerAffordance.None }
	local textBox

	if not state3 then
		local createElement5 = React.createElement
		local v108 = {
			text = text3,
			placeholder = v2.placeholder,
			textInputType = v2.textInputType,
			fontStyle = fontStyle,
			textStyle = disabledStyle,
			isMultiLine = isMultiLine,
			isDisabled = isDisabled,
			ref = ref,
			tag = `{v9 or ""} data-testid={v2.testId}--textbox`,
			Size = 0,
			automaticSize = 0,
			padding = 0,
			onFocusGained = 0,
			onFocusLost = 0,
			onTextChanged = 0,
			onCursorPositionChanged = 0,
			onAbsoluteSizeChanged = 0,
			onInputChanged = 0,
			onInputEnded = 0,
			manualFocusRelease = 0,
			shouldEmitReturnEvents = 0,
			overlayNativeInput = nil
		}

		if not isMultiLine then
			udim = nil
		end

		v108.Size = udim
		local automaticSize2

		if not v2.maxLines then
			if v14 then
				if isMultiLine and not state3 and state6 ~= "" then
					automaticSize2 = Enum.AutomaticSize.Y
				end
			else
				automaticSize2 = mapBindable(v2.text, function(p3)
					if isMultiLine and not state3 and p3 ~= "" then
						return Enum.AutomaticSize.Y
					end

					return nil
				end)
			end
		end

		v108.automaticSize = automaticSize2

		v108.padding = padding
		v108.onFocusGained = onFocusGained
		local onFocusLost2

		if not (isMultiLine and v11) then
			onFocusLost2 = onFocusLost
		end

		v108.onFocusLost = onFocusLost2
		v108.onTextChanged = onTextChanged
		local onCursorPositionChanged

		if isMultiLine then
			onCursorPositionChanged = v70
		end

		v108.onCursorPositionChanged = onCursorPositionChanged

		if not (defineFastFlag and isMultiLine) then
			onAbsoluteSizeChanged = nil
		end

		v108.onAbsoluteSizeChanged = onAbsoluteSizeChanged

		v108.onInputChanged = onInputChanged
		v108.onInputEnded = onInputEnded
		local manualFocusRelease

		if v11 then
			manualFocusRelease = v2.manualFocusRelease
		end

		v108.manualFocusRelease = manualFocusRelease

		v108.shouldEmitReturnEvents = v11 and v2.manualFocusRelease == true and v2.alwaysMultiLine == true and true
			or nil
		local boundsChecker

		if isMultiLine then
			local createElement6 = React.createElement
			local v115 = {
				isBoundsChecker = true,
				fontStyle = fontStyle,
				textStyle = disabledStyle,
				Size = 0,
				ref = 0
			}
			local size2

			if textPaddingOnParent then
				size2 = UDim2.fromScale(1, 1)
			else
				size2 = UDim2.new(1, 0, 1, v59)
			end

			v115.Size = size2

			v115.ref = ref3
			boundsChecker = createElement6(memo, v115)
		end

		textBox = createElement5(memo, v108, {
			DragDetector = dragDetector,
			BoundsChecker = boundsChecker
		})
	end

	local mobileFocusTarget

	if isMultiLine and v11 and not (state3 or isDisabled) then
		mobileFocusTarget = React.createElement(View, {
			onActivated = v20,
			selection = { Selectable = false },
			stateLayer = { affordance = StateLayerAffordance.None },
			tag = "size-full",
			testId = `{v2.testId}--mobile-focus-target`,
			ZIndex = 2
		})
	end

	local mobileTextBox

	if isMultiLine and state3 then
		local createElement5 = React.createElement
		local v110 = {
			text = text3,
			placeholder = v2.placeholder,
			textInputType = v2.textInputType,
			fontStyle = fontStyle,
			textStyle = disabledStyle,
			isMultiLine = isMultiLine,
			isDisabled = isDisabled,
			padding = padding,
			ref = ref13,
			tag = `{v9 or ""} data-testid={v2.testId}--mobile-textbox`,
			Size = udim2,
			onFocusGained = onFocusGained,
			onFocusLost = 0,
			onTextChanged = 0,
			onCursorPositionChanged = 0,
			onInputEnded = 0,
			manualFocusRelease = 0,
			shouldEmitReturnEvents = 0,
			overlayNativeInput = nil
		}

		if not (isMultiLine and v11) then
			onFocusLost = nil
		end

		v110.onFocusLost = onFocusLost
		v110.onTextChanged = onTextChanged
		local onCursorPositionChanged

		if isMultiLine then
			onCursorPositionChanged = v70
		end

		v110.onCursorPositionChanged = onCursorPositionChanged
		v110.onInputEnded = onInputEnded
		local manualFocusRelease

		if v11 then
			manualFocusRelease = v2.manualFocusRelease
		end

		v110.manualFocusRelease = manualFocusRelease

		v110.shouldEmitReturnEvents = v11 and v2.manualFocusRelease == true and v2.alwaysMultiLine == true and true
			or nil
		mobileTextBox = createElement5(memo, v110)
	end

	local v95 = {
		Leading = leading,
		TextBoxWrapper = createElement3(v97, {
			LayoutOrder = 2,
			testId = testId,
			padding = padding3,
			selection = { Selectable = false },
			scroll = scroll,
			layout = layout,
			onCanvasPositionChanged = onCanvasPositionChanged,
			scrollingFrameRef = scrollingFrameRef,
			tag = "fill size-full clip"
		}, {
			TextContent = createElement4(View, v102, {
				TextBox = textBox,
				MobileFocusTarget = mobileFocusTarget,
				MobileTextBox = mobileTextBox
			})
		}),
		Clear = 0,
		Trailing = 0
	}
	local clear

	if v2.hasClearButton then
		local createElement5 = React.createElement
		local v111 = {
			isDisabled = isDisabled,
			GroupTransparency = 0,
			LayoutOrder = 3,
			Visible = 0,
			tag = 0
		}
		local groupTransparency

		if isDisabled then
			groupTransparency = Constants.DISABLED_TRANSPARENCY
		end

		v111.GroupTransparency = groupTransparency

		v111.Visible = mapBindable(v2.text, function(p3): boolean
			return p3 ~= ""
		end)

		v111.tag = v6.clearButton.tag
		clear = createElement5(View, v111, {
			ClearButton = React.createElement(View, {
				onActivated = onActivated,
				padding = UDim.new(0, v6.clearButton.padding),
				Position = position,
				stateLayer = { affordance = StateLayerAffordance.None },
				tag = "anchor-center-left auto-xy",
				testId = `{v2.testId}--clear-button`
			}, {
				Icon = React.createElement(Icon, { name = v6.clearButton.icon })
			})
		})
	end

	v95.Clear = clear
	local trailing

	if v2.trailingElement then
		local createElement5 = React.createElement
		local groupTransparency

		if isDisabled2 then
			groupTransparency = Constants.DISABLED_TRANSPARENCY
		end

		trailing = createElement5(View, {
			GroupTransparency = groupTransparency,
			LayoutOrder = 4,
			tag = {
				["col align-y-bottom self-stretch size-0-full auto-x"] = v2.trailingAlignBottom == true,
				["row align-y-center size-0-full auto-x"] = v2.trailingAlignBottom ~= true
			},
			testId = `{v2.testId}--trailing`
		}, v2.trailingElement)
	end

	v95.Trailing = trailing
	v91.InputRow = createElement2(v93, v94, v95)
	local footer

	if v4 then
		footer = React.createElement(
			View,
			{ LayoutOrder = 2, tag = "size-full-0 auto-y", testId = `{v2.testId}--footer` },
			v2.footerElement
		)
	end

	v91.Footer = footer
	return createElement(View, v90, v91)
end

return React.memo(React.forwardRef(InternalTextInput))
