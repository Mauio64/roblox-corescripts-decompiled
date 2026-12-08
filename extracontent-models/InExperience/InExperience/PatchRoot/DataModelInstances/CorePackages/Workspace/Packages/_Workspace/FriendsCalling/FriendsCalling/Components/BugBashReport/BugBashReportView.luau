local parent = script:FindFirstAncestor("FriendsCalling").Parent

local GuiService = game:GetService("GuiService")

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local InputHandlers = require(parent.InputHandlers)
local React = require(parent.React)
require(parent.ReactFocusNavigation)

local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local Checkbox = Foundation.Checkbox
local InputSize = Foundation.Enums.InputSize
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local TextArea = Foundation.TextArea
local View = Foundation.View
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

local vector2 = Vector2.new(420, 560)

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function renderParticipants(props)
	if #props.participants == 0 then
		return React.createElement(Text, {
			tag = "auto-xy text-body-medium content-muted",
			Text = props.recentCallCount == 0 and "No recent calls" or "No one listed in the recent calls",
			LayoutOrder = 2
		})
	end

	local children = {}

	for k, participant in props.participants do
		children[`Participant{participant.userId}`] = React.createElement(Checkbox, {
			label = participant.label,
			hint = participant.hint,
			isChecked = participant.isChecked,
			onActivated = participant.onToggled,
			size = InputSize.Small,
			testId = `friends-calling-bug-bash-participant-{participant.userId}`,
			LayoutOrder = k
		})
	end

	return React.createElement(View, { tag = "col gap-small size-full-0 auto-y", LayoutOrder = 2 }, children)
end

local function renderForm(props)
	local createElement = React.createElement
	local fragment = React.Fragment
	local v = {
		Summary = React.createElement(Text, {
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
			Text = `Sends your last {props.recentCallCount} calls and your last 2 client logs to Backtrace.`,
			LayoutOrder = 2
		}),
		Description = React.createElement(TextArea, {
			label = "What went wrong?",
			placeholder = "What you did, what you expected, and what happened",
			text = props.description,
			onChanged = props.onDescriptionChanged,
			numLines = 4,
			width = UDim.new(1, 0),
			testId = "friends-calling-bug-bash-description",
			LayoutOrder = 3
		}),
		Participants = React.createElement(View, {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = 4
		}, {
			Heading = React.createElement(Text, {
				tag = "auto-xy text-title-small content-emphasis",
				Text = "Who had trouble?",
				LayoutOrder = 1
			}),
			List = renderParticipants(props)
		}),
		Error = 0,
		Actions = 0
	}
	local err

	if props.errorText then
		err = React.createElement(Text, {
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-system-alert",
			Text = props.errorText,
			LayoutOrder = 5
		})
	end

	v.Error = err

	v.Actions = React.createElement(View, {
		tag = "row gap-medium size-full-0 auto-y",
		LayoutOrder = 6
	}, {
		Cancel = React.createElement(Button, {
			text = "Cancel",
			variant = ButtonVariant.Standard,
			onActivated = props.onClose,
			fillBehavior = Foundation.Enums.FillBehavior.Fill,
			testId = "friends-calling-bug-bash-cancel",
			LayoutOrder = 1
		}),
		Submit = React.createElement(Button, {
			text = "Submit",
			variant = ButtonVariant.Emphasis,
			onActivated = props.onSubmit,
			isDisabled = props.isSubmitDisabled,
			fillBehavior = Foundation.Enums.FillBehavior.Fill,
			testId = "friends-calling-bug-bash-submit",
			LayoutOrder = 2
		})
	})
	return createElement(fragment, nil, v)
end

local function renderSubmitted(props, submittedReportId: string)
	return React.createElement(React.Fragment, nil, {
		Sent = React.createElement(Text, {
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
			Text = `Sent! Report ID: {submittedReportId}`,
			testId = "friends-calling-bug-bash-sent",
			LayoutOrder = 2
		}),
		Done = React.createElement(Button, {
			text = "Done",
			variant = ButtonVariant.Emphasis,
			onActivated = props.onClose,
			fillBehavior = Foundation.Enums.FillBehavior.Fill,
			testId = "friends-calling-bug-bash-done",
			LayoutOrder = 3
		})
	})
end

local function getIsSelectionEmpty(): boolean -- 2 equivalent calls inferred from this helper
	local selectedCoreObject = GuiService.SelectedCoreObject
	return selectedCoreObject == nil or not selectedCoreObject:IsDescendantOf(game)
end

local function BugBashReportPanel(props)
	local onClose = props.onClose
	local eventHandlers = React.useMemo(function()
		local v = {}
		v[FocusNavigationEventNameEnum.NavigateBack] = {
			handler = InputHandlers.onRelease(function(object)
				onClose()
				object:cancel()
			end)
		}

		return v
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

			setState(getIsSelectionEmpty()) -- inferred equivalent call
		end

		if ancestryChangedConnection then
			ancestryChangedConnection:Disconnect()
			ancestryChangedConnection = nil
		end

		local selectedCoreObject = GuiService.SelectedCoreObject

		if selectedCoreObject then
			ancestryChangedConnection = selectedCoreObject.AncestryChanged:Connect(update)
		end

		setState(getIsSelectionEmpty()) -- inferred equivalent call

		local selectedCoreObjectChangedConnection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(update)
		return function()
			selectedCoreObjectChangedConnection:Disconnect()

			if ancestryChangedConnection then
				ancestryChangedConnection:Disconnect()
			end
		end
	end, {})

	local ref = FocusNavigationUtils.useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isAutoFocusRoot = props.isAutoFocusRoot and state,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})

	local createElement = React.createElement
	local v = {
		ref = ref,
		tag = "size-full",
		selectionGroup = {
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		},
		testId = "friends-calling-bug-bash-focus-root"
	}

	local v2 = {
		Backdrop = React.createElement(View, {
			tag = "size-full bg-over-media-300",
			selection = { Selectable = false },
			onActivated = onClose,
			testId = "friends-calling-bug-bash-backdrop"
		}),
		Panel = 0
	}

	local createElement2 = React.createElement
	local v3 = {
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

	local v4 = {
		Title = React.createElement(Text, {
			tag = "auto-xy text-title-large content-emphasis",
			Text = "Report a calling bug",
			LayoutOrder = 1
		}),
		Body = 0
	}
	local body

	if props.submittedReportId then
		body = renderSubmitted(props, props.submittedReportId)
	else
		body = renderForm(props)
	end

	v4.Body = body
	v2.Panel = createElement2(ScrollView, v3, v4)
	return createElement(View, v, v2)
end

local function BugBashReportView(props)
	local createElement = React.createElement
	local v = {
		DisplayOrder = props.displayOrder,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		[React.Tag] = "data-testid=friends-calling-bug-bash-screen"
	}
	local openButton

	if not props.isOpen then
		openButton = React.createElement(Button, {
			text = "Report bug",
			icon = "bug",
			variant = ButtonVariant.Utility,
			size = InputSize.Small,
			onActivated = props.onOpen,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 8, 0.5, 0),
			testId = "friends-calling-bug-bash-open"
		})
	end

	local panel

	if props.isOpen then
		panel = React.createElement(BugBashReportPanel, props)
	end

	return createElement("ScreenGui", v, { OpenButton = openButton, Panel = panel })
end

return BugBashReportView
