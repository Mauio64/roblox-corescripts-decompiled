local CorePackages = game:GetService("CorePackages")
local foundation = CorePackages.Packages._Index.Foundation.Foundation
local parent = foundation.Parent

local React = require(parent.React)
local ReactUtils = require(parent.ReactUtils)
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/SharedFlags")
local fFlagComposerFooter = SharedFlags.FFlagComposerFooter
local fFlagComposerHeader = SharedFlags.FFlagComposerHeader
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
local composerDebug = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/AppBlox/Composer/composerDebug")
local measureTextLineCount = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/AppBlox/Composer/measureTextLineCount")
local useComposerFocusLock = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/AppBlox/Composer/useComposerFocusLock")
local useComposerKeyboardConnections = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/AppBlox/Composer/useComposerKeyboardConnections")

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

local v5 = {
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

	local v7 = {}
	v7.ClearTextOnFocus = false
	v7.Selectable = false
	v7.Active = if isBoundsChecker then false else nil
	v7.Visible = if isBoundsChecker then false else nil
	v7.FontFace = normalizeFontFace(props.fontStyle.Font)
	v7.TextSize = props.fontStyle.FontSize
	v7.LineHeight = props.fontStyle.LineHeight
	local v10 = if props.textStyle then props.textStyle.Color3 else nil
	v7.TextColor3 = v10
	local v11 = if props.textStyle then props.textStyle.Transparency else nil
	v7.TextTransparency = v11
	v7.MultiLine = isMultiLine
	v7.TextWrapped = isMultiLine
	local v12 = if isMultiLine then Enum.TextYAlignment.Top else Enum.TextYAlignment.Center
	v7.TextYAlignment = v12
	v7.TextEditable = not isBoundsChecker and not props.isDisabled
	v7.PlaceholderText = props.placeholder
	local v14 = if isPluginSecurity() then props.textInputType else nil
	v7.TextInputType = v14
	v7.ManualFocusRelease = props.manualFocusRelease and true or nil
	v7.ShouldEmitReturnEvents = props.shouldEmitReturnEvents and true or nil
	v7.OverlayNativeInput = props.overlayNativeInput and true or nil
	local v15 = if props.Size == nil then UDim2.fromScale(1, 1) else props.Size
	v7.Size = v15
	v7.AutomaticSize = props.automaticSize
	local text

	if not isBoundsChecker then
		if typeof(props.text) == "string" then
		end

		text = props.text
	end

	v7.Text = text
	v7.ref = ref
	v7[React.Tag] = props.tag
	v7[React.Change.Text] = props.onTextChanged
	v7[React.Change.CursorPosition] = props.onCursorPositionChanged
	v7[React.Change.AbsoluteSize] = props.onAbsoluteSizeChanged
	v7[React.Event.Focused] = props.onFocusGained
	v7[React.Event.FocusLost] = props.onFocusLost
	v7[React.Event.InputChanged] = props.onInputChanged
	v7[React.Event.InputEnded] = props.onInputEnded
	return createElement("TextBox", v7, props.padding and {
		Padding = React.createElement(Padding, { value = props.padding })
	} or nil, props.children)
end))

local function InternalTextInput(p2, p3)
	if p2.Selectable == nil then
		p2 = table.clone(p2)
		p2.Selectable = true
	end

	local v6 = withDefaults(p2, v5)
	local v7 = useTokens()
	local v8 = fFlagComposerFooter and v6.footerElement ~= nil
	local v9 = fFlagComposerHeader and v6.headerElement ~= nil
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(nil)
	local ref5 = React.useRef("")
	local ref6 = React.useRef(getBindableValue(v6.text))

	local ref7 = React.useRef(nil)
	local ref8 = React.useRef(Vector2.zero)
	local ref9 = React.useRef(false)
	local ref10 = React.useRef(0)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)

	local v10 = useTextInputVariants(v7, v6.size, v6.variant, v6.radius, state2, v6.hasError)
	local container = v10.container
	local v11

	if v6.leadingElement == nil then
		if v6.trailingElement ~= nil then
			v11 = v7.Gap.XSmall
		end
	else
		v11 = v7.Gap.Small
	end

	local v12

	if v11 == nil and v6.trailingElement and typeof(container.tag) == "string" then
		v12 = string.gsub(container.tag, "gap%-large", "gap-xsmall")
	else
		v12 = container.tag
	end

	local v13

	if state2 and v6.variant == InputVariant.Standard and not v6.hasError then
		v13 = v7.Color.Stroke.Default
	else
		v13 = container.strokeStyle
	end

	local v14 = useStyleTags(v10.textBox.tag)

	local isDisabled = v6.isDisabled
	local ref11 = React.useRef(isDisabled)
	ref11.current = isDisabled
	local v15 = v6.isDisabled

	if v15 then
		v15 = v6.trailingElement == nil and not (v8 or v9)
	end

	local v16 = usePreferredInput()
	local state3, setState3 = React.useState(false)
	local v17 = v16 == Enum.PreferredInput.Touch
	React.useEffect(function()
		if isDisabled then
			setState3(false)
			setState2(false)
		end

		return function() end
	end, { isDisabled })

	local standard = v7.Stroke.Standard
	local v18 = math.ceil(standard) * 2
	local v19 = math.ceil(v7.Stroke.Thick) * 2

	useComposerFocusLock(isDisabled == true, { ref, ref2 })

	local disabledStyle = getDisabledStyle(v7.Color.Content.Emphasis, isDisabled)
	local fontStyle = v10.textBox.fontStyle
	local fontSize = fontStyle.FontSize
	local lineHeight = fontStyle.LineHeight

	local multiLineTextHeight = getMultiLineTextHeight(fontSize, 1, lineHeight)
	local state4, setState4 = React.useState(1)
	local state5, setState5 = React.useState(multiLineTextHeight)
	local v20 = v6.maxLines ~= nil
	local state6, setState6 = React.useState(function()
		return getBindableValue(v6.text)
	end)

	React.useEffect(function()
		composerDebug.setEnabled(v6.composerDebug == true)
		return function() end
	end, { v6.composerDebug })

	local v21 = React.useCallback(function()
		local current = ref.current or ref2.current

		if current and current.AbsoluteSize.X > 0 then
			return current.AbsoluteSize.X
		end

		return 0
	end, {})

	local v22 = React.useCallback(function(p4)
		local v23 = measureTextLineCount({
			text = p4,
			maxLines = v6.maxLines,
			singleLineHeight = multiLineTextHeight,
			layoutWidth = v21(),
			font = normalizeFontFace(fontStyle.Font),
			fontSize = fontSize
		})

		if defineFastFlag then
			setState5(getMultiLineTextHeight(fontSize, v23.unclampedLineCount, lineHeight))
		else
			local v24 = if v23.boundsY and v23.boundsY > 0 then math.ceil(v23.boundsY) else multiLineTextHeight

			setState5((math.max(v24, v23.lineCount * multiLineTextHeight)))
		end

		return v23.lineCount
	end, { fontSize, lineHeight, fontStyle.Font, v6.maxLines, v21, multiLineTextHeight })

	local v23 = if v20 then v6.text else getBindableValue(v6.text)

	local v24 = math.max(1, (math.floor(v6.minLines or 1)))

	if v6.maxLines then
		v24 = math.min(v24, v6.maxLines)
	end

	local v25 = if v6.maxLines then math.max(v24, state4) else math.max(v24, v6.numLines)
	local v26 = v6.alwaysMultiLine and true or v25 > 1

	React.useEffect(function()
		if not v20 then
			return function() end
		end

		local bindableValue = getBindableValue(v6.text)

		if bindableValue ~= ref6.current then
			composerDebug.log("syncFromParent", `len={utf8.len(bindableValue) or #bindableValue}`)
			ref6.current = bindableValue
			setState6(bindableValue)
			setState4(v22(bindableValue))
			task.defer(function()
				setState4(v22(bindableValue))
			end)
		end

		return function() end
	end, { v6.text, v22, v20 })

	local v28 = React.useCallback(function(selectionStart)
		if ref.current then
			ref.current.SelectionStart = selectionStart
		end

		if ref2.current then
			ref2.current.SelectionStart = selectionStart
		end
	end, {})

	local v29 = React.useCallback(function(cursorPosition)
		if ref.current then
			ref.current.CursorPosition = cursorPosition
		end

		if ref2.current then
			ref2.current.CursorPosition = cursorPosition
		end
	end, {})

	local v30 = React.useCallback(function()
		local current = ref.current or ref2.current

		if current == nil or current.Parent == nil then
			return
		end

		local v31 = utf8.len(current.Text)

		if v31 then
			v28(0)
			v29(v31 + 1)
		end
	end, { v28, v29 })

	local v31 = React.useCallback(function()
		if v26 and v17 and not state3 then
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

			if v6.focusBehavior == InputFocusBehavior.Highlight then
				task.spawn(v30)
			end
		end
	end, { v30, v6.focusBehavior, v26, v17, state3 })

	local v32 = React.useCallback(function()
		if ref.current then
			ref.current:ReleaseFocus()
		end

		if ref2.current then
			ref2.current:ReleaseFocus()
		end

		setState3(false)
		setState2(false)
	end, {})

	local v33 = React.useCallback(function()
		local current = ref.current or ref2.current

		if current then
			return current:IsFocused()
		end

		return nil
	end, {})

	local v34 = React.useCallback(function()
		local current = ref.current or ref2.current

		if current then
			return current.SelectionStart
		end

		return nil
	end, {})

	local v35 = React.useCallback(function()
		local current = ref.current or ref2.current

		if current then
			return current.CursorPosition
		end

		return nil
	end, {})

	local v36 = React.useCallback(function()
		local current = ref.current or ref2.current

		if current then
			current.Text = ""
		end
	end, {})

	React.useImperativeHandle(p3, function()
		return {
			getIsFocused = v33,
			focus = v31,
			releaseFocus = v32,
			setHover = setState,
			getSelectionStart = v34,
			getCursorPosition = v35,
			setCursorPosition = v29,
			setSelectionStart = v28
		}
	end, { v35, v33, v34, v31, v32, v29, v28 })

	local v37 = React.useCallback(function(instance)
		if instance == nil or instance.Parent == nil or ref5.current ~= "" then
			return
		end

		if ref11.current then
			local text = instance.Text

			if defineFastFlag2 and v20 and text ~= "" and text ~= ref6.current then
				ref6.current = text
				setState6(text)
				setState4(v22(text))
			end
		else
			local text = instance.Text

			if ref9.current and text ~= "" or text == ref6.current then
				return
			end

			ref6.current = text

			if v26 and ref3.current then
				ref3.current.Text = text
			end

			if v20 then
				setState6(text)
			end

			if v6.maxLines then
				setState4(v22(text))
				task.defer(function()
					setState4(v22(text))
				end)
			end

			v6.onChanged(text)
		end
	end, { v6.onChanged, v26, v6.maxLines, v22, v20 })

	local ref12 = React.useRef(false)

	local v38 = React.useCallback(function(p4, p5)
		if p5.UserInputType == Enum.UserInputType.MouseMovement then
			ref12.current = false
		end
	end, {})

	local v39 = React.useCallback(function(p4, p5)
		if not ref12.current then
			return
		end

		ref12.current = false

		if p5.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end

		v30()
	end, { v28, v29, v30 })

	local v40 = React.useCallback(function(current)
		ref6.current = current

		if v20 then
			setState6(current)
		end

		if v6.maxLines then
			setState4(v22(current))
		end

		v6.onChanged(current)
	end, { v6.maxLines, v22, v6.onChanged, v20 })

	local v41 = not (v6.onReturnPressed == nil) and not v17

	local v42 = React.useCallback(function(p4, p5)
		if v6.onReturnPressed == nil then
			return
		end

		local now = os.clock()

		if now - ref10.current < 0.15 then
			composerDebug.log("returnSubmit", `source={p5} skipped=debounced`)
			return
		end

		composerDebug.log("returnSubmit", `source={p5}`)
		ref10.current = now
		ref9.current = true
		v6.onReturnPressed()

		task.delay(0.15, function()
			ref9.current = false
		end)
	end, { v6.onReturnPressed })

	local v43 = React.useCallback(function(p4, p5)
		local current = ref.current

		if current == nil or current:IsFocused() ~= true then
			return
		end

		if not p5 then
			v42(current, "UserInputService.InputBegan")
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
				v40(text2)
			end
		end)
	end, { v42, v40 })

	local v44 = useComposerKeyboardConnections({
		enabled = v41 == true,
		onReturnPressed = v43
	})

	local connect = v44.connect
	local disconnect = v44.disconnect

	local v45 = React.useCallback(function()
		if isDisabled then
			return
		end

		setState2(true)

		if v6.onFocus then
			v6.onFocus()
		end

		if v41 then
			connect()
		end

		local focusBehavior = v6.focusBehavior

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
	end, { v6.onFocus, isDisabled, v6.focusBehavior, v41, connect })

	local v46 = React.useCallback(function(p4, p5)
		v39(p4, p5)
	end, { v39 })

	local v47 = React.useCallback(function(p4, p5, p6)
		composerDebug.log("textBox.FocusLost", `enterPressed={p5}`)

		if v41 then
			disconnect()
		end

		setState2(false)
		ref12.current = false

		if v26 then
			setState3(false)
		end

		if v6.onFocusLost then
			v6.onFocusLost(p6)
		end

		if p5 and v41 then
			v42(p4, "TextBox.FocusLost")
		end
	end, { v26, v6.onFocusLost, v41, v42, disconnect })

	local v48 = React.useCallback(function(p4)
		setState(p4 == ControlState.Hover)
	end, {})

	local v49 = React.useCallback(function(p4, current)
		ref7.current = current

		if v6.onDragStarted then
			v6.onDragStarted(p4, current)
		end
	end, { v6.onDragStarted })

	local v50 = React.useCallback(function(p4, p5)
		if v6.onDrag then
			v6.onDrag(p4, p5)
		end
	end, { v6.onDrag })

	local v51 = React.useCallback(function(p4, p5)
		if ref7.current == p5 then
			v31()
		else
			v32()
			setState2(false)
		end

		ref7.current = nil

		if v6.onDragEnded then
			v6.onDragEnded(p4, p5)
		end
	end, { v6.onDragEnded, v31, v32 })

	local v52 = if v6.maxLines then getMultiLineTextHeight(fontSize, v6.maxLines, lineHeight) else nil

	local multiLineTextHeight2 = getMultiLineTextHeight(fontSize, v24, lineHeight)
	local v53 = React.useMemo(function()
		if v6.maxLines then
			return (math.clamp(math.max(multiLineTextHeight2, state5), multiLineTextHeight2, v52))
		end

		return getMultiLineTextHeight(fontSize, v25, lineHeight)
	end, { v6.maxLines, multiLineTextHeight2, state5, v52, fontSize, v25, lineHeight })

	local v54 = React.useMemo(function()
		local multiLineTextHeight3 = getMultiLineTextHeight(fontSize, 1, lineHeight)
		local v55 = multiLineTextHeight3 + math.round(math.round((container.minHeight - v18 - multiLineTextHeight3) * 2) / 2) + v18
		return UDim.new(0, (math.ceil(v55 / 2)))
	end, { container.minHeight, v18, fontSize, lineHeight })

	local v55 = React.useMemo(function()
		if v6.maxLines then
			return v54
		end

		if v6.radius == Radius.Circle then
			return UDim.new(0, (math.ceil(container.minHeight / 2)))
		end

		return nil
	end, { v6.maxLines, v54, container.minHeight, v6.radius })

	local v56 = React.useMemo(function()
		local v58 = if v55 then v55 else UDim.new(0, container.radius)
		return { radius = v58, offset = v7.Stroke.Thick, borderWidth = v7.Stroke.Thick }
	end, { v7, container.radius, v55 })

	local useMemo = React.useMemo
	local function fn()
		local v57 = math.round((container.minHeight - v18 - getMultiLineTextHeight(fontSize, 1, lineHeight)) * 2) / 2

		local udim = UDim.new(0, (math.floor(v57 / 2)))
		local udim2 = UDim.new(0, (math.ceil(v57 / 2)))

		if fFlagComposerFooter and v8 then
			local v58 = math.min(v7.Size.Size_100, udim2.Offset)
			udim += UDim.new(0, v58)
			udim2 -= UDim.new(0, v58)
		end

		local v58 = v53 + math.round(v57)
		local v59 = v58 + v18

		return {
			top = udim,
			bottom = udim2,
			left = UDim.new(0, 0),
			right = UDim.new(0, 0)
		}, v59, v58
	end

	local minHeight = container.minHeight
	local v58 = if fFlagComposerFooter then v8 else nil
	local v60, v61, v62 = useMemo(fn, {
		minHeight,
		v18,
		v19,
		fontSize,
		v53,
		lineHeight,
		v58,
		if fFlagComposerFooter then v7 else nil
	})

	local v63 = v60.bottom.Offset + v60.top.Offset
	local v64 = if v26 then not (v6.maxLines == nil) and not state3 else v26
	local textPaddingOnParent = v6.textPaddingOnParent == true
	local v65 = textPaddingOnParent and v64
	local v66 = textPaddingOnParent and not v65
	local v67 = if not textPaddingOnParent then v60 else nil
	local v68 = if textPaddingOnParent then v53 else v53 + v63

	local v69 = if textPaddingOnParent then state5 else state5 + v63

	local v70 = if v64 then math.max(v68, v69) else v68

	local v71 = if v66 then v70 + v63 else v70

	local udim = UDim2.new(1, 0, 0, v70)
	local udim2 = UDim2.new(1, 0, 0, v68)

	React.useEffect(function()
		if v6.maxLines then
			composerDebug.log("layout", `lineCount={v25} borderFrameHeight={v61}`)
		end

		return function() end
	end, { v25, v61, v6.maxLines })

	local v72 = React.useMemo(function()
		if not v26 then
			return nil
		end

		local v73 = {
			FillDirection = Enum.FillDirection.Vertical,
			ItemLineAlignment = 0
		}
		local v74 = if v6.maxLines == nil then Enum.ItemLineAlignment.Center else Enum.ItemLineAlignment.Start
		v73.ItemLineAlignment = v74
		return v73
	end, { v26, v6.maxLines })

	local v73 = React.useMemo(function()
		if v26 then
			return {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromOffset(0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y,
				VerticalScrollBarInset = Enum.ScrollBarInset.Always
			}
		end

		return nil
	end, { v26 })

	local v74 = React.useCallback(function(p4)
		local current = ref4.current
		local current2 = ref3.current

		if current == nil or current2 == nil then
			return
		end

		local v75 = p4.TextSize * p4.LineHeight
		local y = current.CanvasPosition.Y

		current2.Text = truncateTextToCursor(p4)
		local y2 = current2.TextBounds.Y

		local v76 = y - v60.top.Offset + v60.bottom.Offset

		local v77 = y + current.AbsoluteSize.Y - v60.top.Offset - v60.bottom.Offset

		if y2 - v75 < v76 then
			current.CanvasPosition += Vector2.new(0, y2 - v75 - v76)
		end

		if v77 < y2 then
			current.CanvasPosition += Vector2.new(0, y2 - v77)
		end
	end, { v60 })
	local v75

	if defineFastFlag then
		v75 = React.useCallback(function(object)
			if not object:IsFocused() then
				return
			end

			object.CursorPosition = object.CursorPosition
			v74(object)
		end, { v74 })
	end

	local v76 = React.useCallback(function(current)
		if current == nil then
			return
		end

		ref4.current = current
		current.ClipsDescendants = true
		current.CanvasPosition = ref8.current
	end, {})

	local v77 = React.useCallback(function(object)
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

	local v78 = React.useCallback(function(p4)
		ref8.current = p4.CanvasPosition
	end, {})

	local v79 = React.useMemo(function()
		if not (v6.onDragStarted or v6.onDrag or v6.onDragEnded) then
			return nil
		end

		return React.createElement("UIDragDetector", {
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			[React.Event.DragStart] = v49,
			[React.Event.DragContinue] = v50,
			[React.Event.DragEnd] = v51,
			Enabled = not (state2 or isDisabled)
		})
	end, {
		v49,
		v50,
		v51,
		state2,
		isDisabled,
		v6.onDragStarted,
		v6.onDrag,
		v6.onDragEnded
	})
	local v81

	if v6.horizontalPadding then
		v81 = v6.horizontalPadding.left or UDim.new(0, 0)
	else
		v81 = UDim.new(0, 0)
	end

	local v82 = useBindable(v81)
	local v84

	if v6.horizontalPadding then
		v84 = v6.horizontalPadding.right or UDim.new(0, 0)
	else
		v84 = UDim.new(0, 0)
	end

	local v85 = useBindable(v84)

	local v86 = React.useMemo(function()
		if v6.hasClearButton then
			return (UDim2.fromOffset(0, (container.minHeight - v7.Stroke.Standard) / 2))
		end

		return nil
	end, { v6.hasClearButton, container.minHeight, v7.Stroke.Standard })

	local v87 = ReactUtils.useComposedRef(ref2, v77)

	local v88 = v11 ~= nil
		and {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, v11),
			SortOrder = Enum.SortOrder.LayoutOrder
		}
		or nil

	local createElement = React.createElement

	local v91 = {
		Size = UDim2.new(1, 0, 0, v61),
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
	local v92 = if fFlagComposerFooter then Enum.AutomaticSize.Y else nil
	v91.AutomaticSize = v92
	v91.selection = {
		Selectable = v6.Selectable and not isDisabled,
		NextSelectionUp = v6.NextSelectionUp,
		NextSelectionDown = v6.NextSelectionDown,
		NextSelectionLeft = v6.NextSelectionLeft,
		NextSelectionRight = v6.NextSelectionRight
	}

	v91.cursor = v56
	local v93

	if v13 and container.strokeThickness then
		v93 = {
			Color = v13.Color3,
			Transparency = 0,
			Thickness = 0,
			BorderStrokePosition = 0
		}

		local v94 = if isDisabled then blendTransparencies(
			v13.Transparency,
			Constants.DISABLED_TRANSPARENCY
		) else v13.Transparency
		v93.Transparency = v94

		v93.Thickness = container.strokeThickness

		local v95 = if state2 or state then Enum.BorderStrokePosition.Center else Enum.BorderStrokePosition.Inner
		v93.BorderStrokePosition = v95
	end

	v91.stroke = v93
	local v94

	if fFlagComposerFooter and not v55 then
		local newUDim = UDim.new

		local v96 = if v6.radius then v7.Radius[v6.radius] else container.radius
		v94 = newUDim(0, v96)
	else
		v94 = v55
	end

	v91.cornerRadius = v94
	local v95

	if fFlagComposerFooter then
		v95 = {
			left = UDim.new(0, standard),
			right = UDim.new(0, standard),
			top = UDim.new(0, standard),
			bottom = UDim.new(0, standard)
		}
	else
		v95 = {
			left = v82:map(function(p4)
				return UDim.new(0, standard) + p4
			end),
			right = 0,
			top = 0,
			bottom = 0
		}
		local v96

		if v6.trailingElement == nil and v6.hasClearButton then
			v96 = UDim.new(0, standard)
		else
			v96 = v85:map(function(p4)
				return UDim.new(0, standard) + p4
			end)
		end

		v95.right = v96

		v95.top = UDim.new(0, standard)
		v95.bottom = UDim.new(0, standard)
	end

	v91.padding = v95

	v91.onActivated = if not isDisabled then v31 else nil
	v91.onStateChanged = v48
	v91.isDisabled = v15
	local v97 = if container.bgStyle then getDisabledStyle({
		Color3 = container.bgStyle.Color3,
		Transparency = v6.backgroundGradient and 0 or container.bgStyle.Transparency
	}, v15) else nil
	v91.backgroundStyle = v97

	v91.stateLayer = { affordance = StateLayerAffordance.None }
	v91.layout = fFlagComposerFooter
		and {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		}
		or v88

	v91.tag = fFlagComposerFooter and "col" or v12
	v91.testId = `{v6.testId}--outer-container`
	local v98 = withCommonProps(v6, v91)

	local v99 = {
		DragDetector = v79,
		Background = v6.backgroundGradient,
		Header = 0,
		InputRow = 0,
		Footer = 0
	}

	local v100 = if v9 then React.createElement(React.Fragment, nil, {
		Content = React.createElement(
			View,
			{
				LayoutOrder = -1,
				tag = "size-full-0 auto-y",
				testId = `{v6.testId}--header`
			},
			v6.headerElement
		),
		Divider = React.createElement(Divider, {
			LayoutOrder = 0,
			testId = `{v6.testId}--header-divider`
		})
	}) else nil
	v99.Header = v100

	local createElement2 = React.createElement
	local v101 = if fFlagComposerFooter then View else React.Fragment
	local v102

	if fFlagComposerFooter then
		v102 = {
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, v62),
			layout = v88,
			padding = 0,
			tag = 0,
			testId = 0
		}

		if v6.trailingElement == nil and v6.hasClearButton then
			v85 = UDim.new(0, 0)
		end

		v102.padding = { left = v82, right = v85 }

		v102.tag = v12
		v102.testId = `{v6.testId}--input-row`
	end

	local v104

	if v6.leadingElement then
		local createElement3 = React.createElement
		local v107 = if v15 then Constants.DISABLED_TRANSPARENCY else nil
		v104 = createElement3(
			View,
			{
				GroupTransparency = v107,
				LayoutOrder = 1,
				tag = "col align-y-bottom self-stretch size-0-full auto-x",
				testId = `{v6.testId}--leading`
			},
			v6.leadingElement
		)
	end

	local createElement3 = React.createElement
	local v105 = if v26 then ScrollView else View
	local v107 = if fFlagComposerFooter then `{v6.testId}--viewport` else nil
	local v106 = {
		LayoutOrder = 2,
		testId = v107,
		padding = if v65 then v60 else nil,
		selection = { Selectable = false },
		scroll = v73,
		layout = v72,
		onCanvasPositionChanged = 0,
		scrollingFrameRef = 0,
		tag = "fill size-full clip"
	}

	if not v26 then
		v78 = nil
	end

	v106.onCanvasPositionChanged = v78

	if not v26 then
		v76 = nil
	end

	v106.scrollingFrameRef = v76

	local createElement4 = React.createElement

	local v112 = if v64 then UDim2.new(1, 0, 0, v71) else nil
	local v111 = {
		Size = v112,
		tag = {
			["fill size-full"] = not v64
		},
		padding = if v66 then v60 else nil,
		selection = { Selectable = false },
		onActivated = if not isDisabled then v31 else nil,
		stateLayer = { affordance = StateLayerAffordance.None }
	}
	local v116

	if not state3 then
		local createElement5 = React.createElement
		local v118 = {
			text = v23,
			placeholder = v6.placeholder,
			textInputType = v6.textInputType,
			fontStyle = fontStyle,
			textStyle = disabledStyle,
			isMultiLine = v26,
			isDisabled = isDisabled,
			ref = ref,
			tag = `{v14 or ""} data-testid={v6.testId}--textbox`,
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

		if not v26 then
			udim = nil
		end

		v118.Size = udim
		local v119

		if not v6.maxLines then
			if v20 then
				if v26 and not state3 and state6 ~= "" then
					v119 = Enum.AutomaticSize.Y
				end
			else
				v119 = mapBindable(v6.text, function(p4)
					if v26 and not state3 and p4 ~= "" then
						return Enum.AutomaticSize.Y
					end

					return nil
				end)
			end
		end

		v118.automaticSize = v119

		v118.padding = v67
		v118.onFocusGained = v45
		local v120 = if not (v26 and v17) then v47 else nil
		v118.onFocusLost = v120
		v118.onTextChanged = v37
		v118.onCursorPositionChanged = if v26 then v74 else nil

		if not (defineFastFlag and v26) then
			v75 = nil
		end

		v118.onAbsoluteSizeChanged = v75

		v118.onInputChanged = v38
		v118.onInputEnded = v46

		local v122 = if v17 then v6.manualFocusRelease else nil
		v118.manualFocusRelease = v122

		v118.shouldEmitReturnEvents = v17
			and v6.manualFocusRelease == true
			and v6.alwaysMultiLine == true
			and true
			or nil
		local v124

		if v26 then
			local createElement6 = React.createElement
			local v126 = {
				isBoundsChecker = true,
				fontStyle = fontStyle,
				textStyle = disabledStyle,
				Size = 0,
				ref = 0
			}

			local v127 = if textPaddingOnParent then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 1, v63)
			v126.Size = v127

			v126.ref = ref3
			v124 = createElement6(memo, v126)
		end

		v116 = createElement5(memo, v118, { DragDetector = v79, BoundsChecker = v124 })
	end

	local v117 = if v26 and v17 and not (state3 or isDisabled) then React.createElement(View, {
		onActivated = v31,
		selection = { Selectable = false },
		stateLayer = { affordance = StateLayerAffordance.None },
		tag = "size-full",
		testId = `{v6.testId}--mobile-focus-target`,
		ZIndex = 2
	}) else nil
	local v118

	if v26 and state3 then
		local createElement5 = React.createElement
		local v120 = {
			text = v23,
			placeholder = v6.placeholder,
			textInputType = v6.textInputType,
			fontStyle = fontStyle,
			textStyle = disabledStyle,
			isMultiLine = v26,
			isDisabled = isDisabled,
			padding = v67,
			ref = v87,
			tag = `{v14 or ""} data-testid={v6.testId}--mobile-textbox`,
			Size = udim2,
			onFocusGained = v45,
			onFocusLost = 0,
			onTextChanged = 0,
			onCursorPositionChanged = 0,
			onInputEnded = 0,
			manualFocusRelease = 0,
			shouldEmitReturnEvents = 0,
			overlayNativeInput = nil
		}

		if not (v26 and v17) then
			v47 = nil
		end

		v120.onFocusLost = v47
		v120.onTextChanged = v37
		v120.onCursorPositionChanged = if v26 then v74 else nil
		v120.onInputEnded = v46

		local v122 = if v17 then v6.manualFocusRelease else nil
		v120.manualFocusRelease = v122

		v120.shouldEmitReturnEvents = v17
			and v6.manualFocusRelease == true
			and v6.alwaysMultiLine == true
			and true
			or nil
		v118 = createElement5(memo, v120)
	end

	local v103 = {
		Leading = v104,
		TextBoxWrapper = createElement3(v105, v106, {
			TextContent = createElement4(View, v111, {
				TextBox = v116,
				MobileFocusTarget = v117,
				MobileTextBox = v118
			})
		}),
		Clear = 0,
		Trailing = 0
	}
	local v119

	if v6.hasClearButton then
		local createElement5 = React.createElement
		local v121 = {
			isDisabled = isDisabled,
			GroupTransparency = 0,
			LayoutOrder = 3,
			Visible = 0,
			tag = 0
		}

		local v122 = if isDisabled then Constants.DISABLED_TRANSPARENCY else nil
		v121.GroupTransparency = v122

		v121.Visible = mapBindable(v6.text, function(p4): boolean
			return p4 ~= ""
		end)

		v121.tag = v10.clearButton.tag
		v119 = createElement5(View, v121, {
			ClearButton = React.createElement(View, {
				onActivated = v36,
				padding = UDim.new(0, v10.clearButton.padding),
				Position = v86,
				stateLayer = { affordance = StateLayerAffordance.None },
				tag = "anchor-center-left auto-xy",
				testId = `{v6.testId}--clear-button`
			}, {
				Icon = React.createElement(Icon, { name = v10.clearButton.icon })
			})
		})
	end

	v103.Clear = v119
	local v120

	if v6.trailingElement then
		local createElement5 = React.createElement
		local v123 = if v15 then Constants.DISABLED_TRANSPARENCY else nil
		v120 = createElement5(View, {
			GroupTransparency = v123,
			LayoutOrder = 4,
			tag = {
				["col align-y-bottom self-stretch size-0-full auto-x"] = v6.trailingAlignBottom == true,
				["row align-y-center size-0-full auto-x"] = v6.trailingAlignBottom ~= true
			},
			testId = `{v6.testId}--trailing`
		}, v6.trailingElement)
	end

	v103.Trailing = v120
	v99.InputRow = createElement2(v101, v102, v103)

	local v121 = if v8 then React.createElement(
		View,
		{ LayoutOrder = 2, tag = "size-full-0 auto-y", testId = `{v6.testId}--footer` },
		v6.footerElement
	) else nil
	v99.Footer = v121
	return createElement(View, v98, v99)
end

return React.memo(React.forwardRef(InternalTextInput))
