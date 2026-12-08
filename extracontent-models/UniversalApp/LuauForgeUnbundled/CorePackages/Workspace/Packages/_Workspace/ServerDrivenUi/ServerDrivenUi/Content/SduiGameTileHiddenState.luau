local GuiService = game:GetService("GuiService")

local Display = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Display")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/React")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ReactFocusNavigation")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Responsive")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SignalsReact")

local view = Foundation.View
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject

local fFlagLuaAppNotInterestedTileFeedbackButton = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppNotInterestedTileFeedbackButton
local fFlagLuaAppNotInterestedMobileSnackbar = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppNotInterestedMobileSnackbar

local function SduiGameTileHiddenState(props)
	local ref = React.useRef(nil)
	local v5 = useFocusGuiObject()
	local v6

	if fFlagLuaAppNotInterestedMobileSnackbar then
		local v7 = React.useMemo(function()
			return Signals.createComputed(function(p2)
				local viewportSize = Display.GetDisplayStore(p2).getViewportSize(p2)
				local preferredInputType = Responsive.GetInputModeStore(p2).getPreferredInputType(p2)
				return Responsive.getIsCompactTouch(viewportSize, preferredInputType)
			end)
		end, {})

		v6 = SignalsReact.useSignalState(v7)
	end

	local v7 = React.useCallback(function()
		if not props.onUndoActivated then
			return
		end

		local v8 = GuiService.SelectedCoreObject == ref.current

		props.onUndoActivated()

		if v8 then
			task.defer(function()
				local current = if props.parentRef then props.parentRef.current else nil

				if current then
					v5(current)
				end
			end)
		end
	end, { v5, props.onUndoActivated, props.parentRef })
	local v8

	if props.undoButtonComponent and props.onUndoActivated then
		v8 = React.createElement(getSduiComponentWrapper(props.undoButtonComponent), {
			componentConfig = props.undoButtonComponent,
			debugName = "SduiGameTileHiddenState.UndoButton",
			extraLocalProps = {
				buttonRef = ref,
				onActivated = v7,
				testId = "--sdui-game-tile-undo"
			},
			sduiContext = props.sduiContext
		})
	end

	local v9

	if
		fFlagLuaAppNotInterestedTileFeedbackButton
		and props.canGiveFeedback
		and props.feedbackButtonComponent
		and props.onFeedbackActivated
	then
		v9 = React.createElement(getSduiComponentWrapper(props.feedbackButtonComponent), {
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
	local v11 = {
		tag = props.containerTag or "col align-x-center align-y-center gap-small size-full padding-medium radius-medium bg-surface-100"
	}

	local v13 = if not (fFlagLuaAppNotInterestedMobileSnackbar and v6) then props.messageComponent else nil

	if not fFlagLuaAppNotInterestedTileFeedbackButton then
		v9 = nil
	end

	return createElement(view, v11, {
		Message = v13,
		UndoButton = v8,
		GiveFeedbackButton = v9
	})
end

return React.memo(SduiGameTileHiddenState)
