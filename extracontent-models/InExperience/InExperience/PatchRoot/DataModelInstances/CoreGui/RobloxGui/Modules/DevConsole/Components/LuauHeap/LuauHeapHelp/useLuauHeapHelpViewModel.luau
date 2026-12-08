local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local Packages = CorePackages.Packages
local React = require(Packages.React)
local Foundation = require(Packages.Foundation)
local ReactFocusNavigation = require(Packages.ReactFocusNavigation)
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local InputHandlers = require(Packages.InputHandlers)

require(script.Parent.LuauHeapHelpView)

local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local navigateBacks = {
	[Enum.KeyCode.Escape] = NavigateBack,
	[Enum.KeyCode.ButtonB] = NavigateBack
}

local function useLuauHeapHelpViewModel(data)
	local state, setState = React.useState(false)
	local ref = React.useRef(nil)
	local v = Foundation.Hooks.useTokens()
	local v2 = FocusNavigationUtils.useLastInputMode()
	local v3 = ReactFocusNavigation.useFocusGuiObject()

	local onClose = React.useCallback(function()
		setState(false)
	end, {})

	local ref2 = React.useRef(false)
	React.useEffect(function()
		if ref2.current and not state and v2 == "Focus" and ref.current then
			v3(ref.current)
		end

		ref2.current = state
	end, { state, v2, v3 })

	local onToggle = React.useCallback(function()
		setState(function(p): boolean
			return not p
		end)
	end, {})

	local eventHandlers = React.useMemo(function()
		return {
			[NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					onClose()
					object:cancel()
				end)
			}
		}
	end, { onClose })

	local v4 = FocusNavigationUtils.useFocusRoot({
		surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		isFocusable = state,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})

	local v5, focusRef = ReactFocusNavigation.useDefaultFocusBehavior(v4)
	local state2, setState2 = React.useState(nil)
	local scrollRef = React.useCallback(function(p)
		if type(v5) == "function" then
			v5(p)
		end

		setState2(p)
	end, { v5 })

	React.useEffect(function()
		if state and v2 == "Focus" and state2 then
			v3(state2)
		end
	end, { state, v2, state2, v3 })

	React.useEffect(function()
		if not state then
			return
		end

		ContextActionService:BindCoreActionAtPriority("LuauHeapHelpBack", function(_, p)
			if p == Enum.UserInputState.End then
				onClose()
			end

			return Enum.ContextActionResult.Sink
		end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.Escape, Enum.KeyCode.ButtonB)
		return function()
			ContextActionService:UnbindCoreAction("LuauHeapHelpBack")
		end
	end, { state, onClose })

	local width = math.min(v.Size.Size_2400 * 4, data.viewportSize.X)
	local v6 = math.max(1, width - v.Padding.Medium * 2)
	local bodySmall = v.Typography.BodySmall
	local v7 = Foundation.Hooks.useTextSize(data.text, bodySmall, Vector2.new(v6, 1e999))
	local contentHeight

	if v7 then
		contentHeight = math.ceil(v7.Y * bodySmall.LineHeight)
	else
		contentHeight = bodySmall.FontSize
	end

	local labelSmall = v.Typography.LabelSmall
	local v8 = Foundation.Hooks.useTextSize(
		data.title,
		labelSmall,
		Vector2.new(math.max(1, v6 - v.Size.Size_600 - v.Gap.Small), 1e999)
	)

	local size_600 = v.Size.Size_600
	local v9

	if v8 then
		v9 = math.ceil(v8.Y * labelSmall.LineHeight)
	else
		v9 = labelSmall.FontSize
	end

	local v10 = math.max(size_600, v9)

	return {
		title = data.title,
		text = data.text,
		isOpen = state,
		onToggle = onToggle,
		onClose = onClose,
		anchorRef = ref,
		focusRef = focusRef,
		scrollRef = scrollRef,
		showClose = v2 ~= "Focus",
		width = width,
		contentHeight = contentHeight,
		textHeight = math.min(
			contentHeight,
			(math.max(0, data.viewportSize.Y - v.Padding.Medium * 2 - v10 - v.Gap.Small))
		)
	}
end

return useLuauHeapHelpViewModel
