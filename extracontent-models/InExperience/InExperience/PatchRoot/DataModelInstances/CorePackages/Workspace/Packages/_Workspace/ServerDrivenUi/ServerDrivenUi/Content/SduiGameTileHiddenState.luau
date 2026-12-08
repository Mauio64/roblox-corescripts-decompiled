local GuiService = game:GetService("GuiService")

local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local Display = require(parent.Display)
local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local Responsive = require(parent.Responsive)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local View = Foundation.View
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton
local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlags2.FFlagLuaAppNotInterestedMobileSnackbar

local function SduiGameTileHiddenState(props)
	local ref = React.useRef(nil)
	local v = useFocusGuiObject()
	local v2

	if FFlagLuaAppNotInterestedMobileSnackbar then
		local v3 = React.useMemo(function()
			return Signals.createComputed(function(p)
				local viewportSize = Display.GetDisplayStore(p).getViewportSize(p)
				local preferredInputType = Responsive.GetInputModeStore(p).getPreferredInputType(p)
				return Responsive.getIsCompactTouch(viewportSize, preferredInputType)
			end)
		end, {})

		v2 = SignalsReact.useSignalState(v3)
	end

	local onActivated = React.useCallback(function()
		if not props.onUndoActivated then
			return
		end

		local v3 = GuiService.SelectedCoreObject == ref.current

		props.onUndoActivated()

		if v3 then
			task.defer(function()
				local current

				if props.parentRef then
					current = props.parentRef.current
				end

				if current then
					v(current)
				end
			end)
		end
	end, { v, props.onUndoActivated, props.parentRef })
	local undoButton

	if props.undoButtonComponent and props.onUndoActivated then
		undoButton = React.createElement(getSduiComponentWrapper(props.undoButtonComponent), {
			componentConfig = props.undoButtonComponent,
			debugName = "SduiGameTileHiddenState.UndoButton",
			extraLocalProps = {
				buttonRef = ref,
				onActivated = onActivated,
				testId = "--sdui-game-tile-undo"
			},
			sduiContext = props.sduiContext
		})
	end

	local giveFeedbackButton

	if
		FFlagLuaAppNotInterestedTileFeedbackButton
		and props.canGiveFeedback
		and props.feedbackButtonComponent
		and props.onFeedbackActivated
	then
		giveFeedbackButton = React.createElement(getSduiComponentWrapper(props.feedbackButtonComponent), {
			componentConfig = props.feedbackButtonComponent,
			debugName = "SduiGameTileHiddenState.GiveFeedbackButton",
			extraLocalProps = {
				onActivated = props.onFeedbackActivated,
				testId = "--sdui-game-tile-give-feedback"
			},
			sduiContext = props.sduiContext
		})
	end

	local createElement = React.createElement
	local v3 = {
		tag = props.containerTag or "col align-x-center align-y-center gap-small size-full padding-medium radius-medium bg-surface-100"
	}
	local message

	if not (FFlagLuaAppNotInterestedMobileSnackbar and v2) then
		message = props.messageComponent
	end

	if not FFlagLuaAppNotInterestedTileFeedbackButton then
		giveFeedbackButton = nil
	end

	return createElement(View, v3, {
		Message = message,
		UndoButton = undoButton,
		GiveFeedbackButton = giveFeedbackButton
	})
end

return React.memo(SduiGameTileHiddenState)
