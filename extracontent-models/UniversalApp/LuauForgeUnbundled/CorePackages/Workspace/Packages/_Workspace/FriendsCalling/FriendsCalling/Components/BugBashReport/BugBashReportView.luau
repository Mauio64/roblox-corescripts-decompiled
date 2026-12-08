local GuiService = game:GetService("GuiService")

local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FocusNavigationUtils")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Foundation")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/InputHandlers")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/ReactFocusNavigation")

local button = Foundation.Button
local buttonVariant = Foundation.Enums.ButtonVariant
local checkbox = Foundation.Checkbox
local inputSize = Foundation.Enums.InputSize
local scrollView = Foundation.ScrollView
local text = Foundation.Text
local textArea = Foundation.TextArea
local view = Foundation.View
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

local vector2 = Vector2.new(420, 560)

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function renderParticipants(props)
	if #props.participants == 0 then
		return React.createElement(text, {
			tag = "auto-xy text-body-medium content-muted",
			Text = props.recentCallCount == 0 and "No recent calls" or "No one listed in the recent calls",
			LayoutOrder = 2
		})
	end

	local children = {}

	for k, participant in props.participants do
		children[`Participant{participant.userId}`] = React.createElement(checkbox, {
			label = participant.label,
			hint = participant.hint,
			isChecked = participant.isChecked,
			onActivated = participant.onToggled,
			size = inputSize.Small,
			testId = `friends-calling-bug-bash-participant-{participant.userId}`,
			LayoutOrder = k
		})
	end

	return React.createElement(
		view,
		{ tag = "col gap-small size-full-0 auto-y", LayoutOrder = 2 },
		children
	)
end

local function renderForm(props)
	local createElement = React.createElement
	local fragment = React.Fragment
	local v6 = {
		Summary = React.createElement(text, {
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
			Text = `Sends your last {props.recentCallCount} calls and your last 2 client logs to Backtrace.`,
			LayoutOrder = 2
		}),
		Description = React.createElement(textArea, {
			label = "What went wrong?",
			placeholder = "What you did, what you expected, and what happened",
			text = props.description,
			onChanged = props.onDescriptionChanged,
			numLines = 4,
			width = UDim.new(1, 0),
			testId = "friends-calling-bug-bash-description",
			LayoutOrder = 3
		}),
		Participants = React.createElement(
			view,
			{ tag = "col gap-small size-full-0 auto-y", LayoutOrder = 4 },
			{
				Heading = React.createElement(text, {
					tag = "auto-xy text-title-small content-emphasis",
					Text = "Who had trouble?",
					LayoutOrder = 1
				}),
				List = renderParticipants(props)
			}
		),
		Error = 0,
		Actions = 0
	}

	local v7 = if props.errorText then React.createElement(text, {
		tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-system-alert",
		Text = props.errorText,
		LayoutOrder = 5
	}) else nil
	v6.Error = v7

	v6.Actions = React.createElement(
		view,
		{ tag = "row gap-medium size-full-0 auto-y", LayoutOrder = 6 },
		{
			Cancel = React.createElement(button, {
				text = "Cancel",
				variant = buttonVariant.Standard,
				onActivated = props.onClose,
				fillBehavior = Foundation.Enums.FillBehavior.Fill,
				testId = "friends-calling-bug-bash-cancel",
				LayoutOrder = 1
			}),
			Submit = React.createElement(button, {
				text = "Submit",
				variant = buttonVariant.Emphasis,
				onActivated = props.onSubmit,
				isDisabled = props.isSubmitDisabled,
				fillBehavior = Foundation.Enums.FillBehavior.Fill,
				testId = "friends-calling-bug-bash-submit",
				LayoutOrder = 2
			})
		}
	)
	return createElement(fragment, nil, v6)
end

local function renderSubmitted(props, submittedReportId)
	return React.createElement(React.Fragment, nil, {
		Sent = React.createElement(text, {
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
			Text = `Sent! Report ID: {submittedReportId}`,
			testId = "friends-calling-bug-bash-sent",
			LayoutOrder = 2
		}),
		Done = React.createElement(button, {
			text = "Done",
			variant = buttonVariant.Emphasis,
			onActivated = props.onClose,
			fillBehavior = Foundation.Enums.FillBehavior.Fill,
			testId = "friends-calling-bug-bash-done",
			LayoutOrder = 3
		})
	})
end

local function getIsSelectionEmpty(): boolean
	local selectedCoreObject = GuiService.SelectedCoreObject
	return selectedCoreObject == nil or not selectedCoreObject:IsDescendantOf(game)
end

local function BugBashReportPanel(props)
	local onClose = props.onClose
	local v5 = React.useMemo(function()
		local v6 = {}
		v6[focusNavigationEventNameEnum.NavigateBack] = {
			handler = InputHandlers.onRelease(function(object)
				onClose()
				object:cancel()
			end)
		}

		return v6
	end, { onClose })

	local state, setState = React.useState(getIsSelectionEmpty)
	React.useEffect(function()
		local ancestryChangedConnection = nil
		local function update()
			if ancestryChangedConnection then
				ancestryChangedConnection:Disconnect()
				ancestryChangedConnection = nil
			end

			local selectedCoreObject = GuiService.SelectedCoreObject

			if selectedCoreObject then
				ancestryChangedConnection = selectedCoreObject.AncestryChanged:Connect(update)
			end

			local selectedCoreObject2 = GuiService.SelectedCoreObject
			setState(selectedCoreObject2 == nil or not selectedCoreObject2:IsDescendantOf(game))
		end

		if ancestryChangedConnection then
			ancestryChangedConnection:Disconnect()
			ancestryChangedConnection = nil
		end

		local selectedCoreObject = GuiService.SelectedCoreObject

		if selectedCoreObject then
			ancestryChangedConnection = selectedCoreObject.AncestryChanged:Connect(update)
		end

		local selectedCoreObject2 = GuiService.SelectedCoreObject
		setState(selectedCoreObject2 == nil or not selectedCoreObject2:IsDescendantOf(game))

		local selectedCoreObjectChangedConnection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(update)
		return function()
			selectedCoreObjectChangedConnection:Disconnect()

			if ancestryChangedConnection then
				ancestryChangedConnection:Disconnect()
			end
		end
	end, {})

	local v6 = FocusNavigationUtils.useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isAutoFocusRoot = props.isAutoFocusRoot and state,
		eventMap = navigateBacks,
		eventHandlers = v5
	})

	local createElement = React.createElement
	local v8 = {
		ref = v6,
		tag = "size-full",
		selectionGroup = {
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		},
		testId = "friends-calling-bug-bash-focus-root"
	}

	local v9 = {
		Backdrop = React.createElement(view, {
			tag = "size-full bg-over-media-300",
			selection = { Selectable = false },
			onActivated = onClose,
			testId = "friends-calling-bug-bash-backdrop"
		}),
		Panel = 0
	}

	local createElement2 = React.createElement
	local v11 = {
		ZIndex = 2,
		tag = "position-center-center anchor-center-center padding-large radius-large bg-surface-100",
		Size = UDim2.fromScale(0.9, 0.8),
		sizeConstraint = { MinSize = nil, MaxSize = vector2 },
		scroll = {
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(),
			ScrollingDirection = Enum.ScrollingDirection.Y
		},
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, 12),
			SortOrder = Enum.SortOrder.LayoutOrder
		},
		testId = "friends-calling-bug-bash-panel"
	}

	local v12 = {
		Title = React.createElement(text, {
			tag = "auto-xy text-title-large content-emphasis",
			Text = "Report a calling bug",
			LayoutOrder = 1
		}),
		Body = 0
	}

	local v13 = if props.submittedReportId then renderSubmitted(props, props.submittedReportId) else renderForm(props)
	v12.Body = v13
	v9.Panel = createElement2(scrollView, v11, v12)
	return createElement(view, v8, v9)
end

local function BugBashReportView(props)
	local createElement = React.createElement
	local v6 = {
		DisplayOrder = props.displayOrder,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		[React.Tag] = "data-testid=friends-calling-bug-bash-screen"
	}

	local v8 = if not props.isOpen then React.createElement(button, {
		text = "Report bug",
		icon = "bug",
		variant = buttonVariant.Utility,
		size = inputSize.Small,
		onActivated = props.onOpen,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 8, 0.5, 0),
		testId = "friends-calling-bug-bash-open"
	}) else nil

	local v9 = if props.isOpen then React.createElement(BugBashReportPanel, props) else nil
	return createElement("ScreenGui", v6, { OpenButton = v8, Panel = v9 })
end

return BugBashReportView
