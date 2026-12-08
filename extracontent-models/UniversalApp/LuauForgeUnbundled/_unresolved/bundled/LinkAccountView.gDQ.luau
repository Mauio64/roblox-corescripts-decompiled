local module = require("@luauforge/bundled/gzZ")
local module2 = require("@luauforge/bundled/gDR")
local module3 = require("@luauforge/bundled/gDS")
local fullscreenPageWithSafeArea = require("@luauforge/bundled/gDT").FullscreenPageWithSafeArea
local useSignUpPageNavigationBindings = require("@luauforge/bundled/gAa").Hooks.useSignUpPageNavigationBindings
local closeConfirmationDialog = require("@luauforge/bundled/gDU").Components.CloseConfirmationDialog
local enterCodeView = require("@luauforge/bundled/gHJ").EnterCodeView

require("@luauforge/bundled/gHK")
local module4 = require("@luauforge/bundled/gHM")
local module5 = require("@luauforge/bundled/gIB")

local focusNavigableSurfaceIdentifierEnum = module3.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = module3.useFocusRoot
local useLastInputMode = module3.useLastInputMode

local view = module2.View
local text = module2.Text
local loading = module2.Loading
local scrollView = module2.ScrollView
local headerBar = module2.HeaderBar
local iconName = module2.Enums.IconName
local iconSize = module2.Enums.IconSize
local scrollBarVisibility = module2.Enums.ScrollBarVisibility

local function renderHeader(props, p2, p3, p4)
	local v5

	if props.screen == "done" or props.screen == "exit" or props.screen == "twoStep" then
		v5 = false
	else
		v5 = not p4
	end

	local createElement = module.createElement
	local root = headerBar.Root

	local createElement2 = module.createElement
	local leading = headerBar.Leading

	local v9 = if p3 then module.createElement(headerBar.Actions, {
		actions = {
			{
				id = "back",
				icon = iconName.ChevronLargeLeft,
				onActivated = props.onBack
			}
		}
	}) else nil
	local children = {
		Leading = createElement2(leading, nil, { Actions = v9 }),
		Content = 0,
		Trailing = 0
	}

	local createElement3 = module.createElement
	local content = headerBar.Content

	local v12 = if p2 then module.createElement(text, {
		Text = p2,
		tag = "auto-xy text-heading-small content-emphasis",
		testId = "sso-account-link-title"
	}) else nil
	children.Content = createElement3(content, nil, { Title = v12 })

	local createElement4 = module.createElement
	local trailing = headerBar.Trailing

	local v15 = if v5 then module.createElement(headerBar.Actions, {
		actions = {
			{ id = "close", icon = iconName.X, onActivated = props.onClose }
		}
	}) else nil
	children.Trailing = createElement4(trailing, nil, { Actions = v15 })
	return createElement(root, { LayoutOrder = 1, testId = "sso-account-link-header" }, children)
end

local function renderBody(props)
	local chooseAccount = props.chooseAccount
	local stepUp = props.stepUp

	if chooseAccount then
		return
			chooseAccount.title,
			false,
			module.createElement(module4, {
				model = chooseAccount,
				isPending = props.isPending
			})
	end

	if stepUp then
		return
			stepUp.title,
			true,
			module.createElement(module5, {
				model = stepUp,
				isPending = props.isPending
			})
	end

	return
		nil,
		false,
		module.createElement(
			view,
			{
				tag = "size-full-0 auto-y padding-y-xxlarge",
				testId = "sso-account-link-loading"
			},
			{
				Spinner = module.createElement(loading, {
					size = iconSize.Medium,
					Position = UDim2.fromScale(0.5, 0),
					AnchorPoint = Vector2.new(0.5, 0)
				})
			}
		)
end

local function LinkAccountView(props)
	local v5 = module2.Hooks.useTokens()
	local model = props.model
	local v6 = useLastInputMode() == "Focus"

	local v10 = useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isFocusable = model.leaveWarning == nil and model.screen ~= "twoStep",
		isAutoFocusRoot = true
	})

	local v11 = useSignUpPageNavigationBindings(model.onSystemBack)

	local emailOtp = model.emailOtp
	local leaveWarning = model.leaveWarning
	local v12, v13, v14 = renderBody(model)

	local createElement = module.createElement
	local v16 = {
		includeStatusBar = true,
		BackgroundTransparency = 0,
		BackgroundColor3 = v5.Color.Surface.Surface_0.Color3
	}

	local createElement2 = module.createElement
	local v19 = {
		ref = v10,
		tag = "size-full bg-surface-0",
		selectionGroup = {
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		},
		testId = "sso-account-link-page"
	}

	local createElement3 = module.createElement
	local v24

	if not emailOtp then
		local createElement4 = module.createElement

		local v27 = {
			Header = renderHeader(model, v12, v13, v6),
			Scroll = 0
		}
		local createElement5 = module.createElement
		local v29 = {
			tag = "fill size-full-0",
			LayoutOrder = 2,
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromScale(1, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y,
				scrollBarVisibility = scrollBarVisibility.Auto
			},
			testId = "sso-account-link-scroll"
		}

		local createElement6 = module.createElement

		local v34 = if props.isKeyboardShowing then module.createElement(view, {
			Size = UDim2.new(1, 0, 0, props.keyboardHeight),
			LayoutOrder = 2,
			testId = "sso-account-link-keyboard-spacer"
		}) else nil
		v27.Scroll = createElement5(scrollView, v29, {
			Content = createElement6(
				view,
				{ tag = "col size-full-0 auto-y padding-x-large padding-y-medium" },
				{ Body = v14, KeyboardSpacer = v34 }
			)
		})
		v24 = createElement4(view, { tag = "col size-full" }, v27)
	end

	local v25 = if emailOtp then module.createElement(enterCodeView, {
		origin = emailOtp.analyticsOrigin,
		enterCodeTitle = emailOtp.title,
		enterCodeDescription = emailOtp.description,
		email = emailOtp.email,
		errorMessage = emailOtp.errorText,
		clearErrorMessage = emailOtp.onClearError,
		onResendCode = emailOtp.onResendCode,
		onSubmitCode = emailOtp.onSubmitCode,
		complianceCheckboxMessageKey = nil,
		returnToEnterEmail = emailOtp.onChangeEmail,
		navigateToHelp = emailOtp.onHelp,
		onClose = model.onClose,
		isDisabled = model.isPending,
		isKeyboardShowing = props.isKeyboardShowing,
		keyboardHeight = props.keyboardHeight,
		screenSize = props.screenSize
	}) else nil
	local v20 = {
		Content = createElement3(view, { ref = v11, tag = "size-full" }, {
			Screen = v24,
			EmailOtp = v25
		}),
		LeaveWarning = 0
	}

	local v26 = if leaveWarning then module.createElement(closeConfirmationDialog, {
		onBack = leaveWarning.onContinueSetup,
		onSignOut = leaveWarning.onLeave,
		titleText = leaveWarning.title,
		bodyText = leaveWarning.body,
		primaryText = leaveWarning.continueSetupText,
		secondaryText = leaveWarning.leaveText,
		icon = iconName.TriangleExclamation,
		testId = "sso-account-link-leave-dialog"
	}) else nil
	v20.LeaveWarning = v26
	return createElement(fullscreenPageWithSafeArea, v16, {
		Page = createElement2(view, v19, v20)
	})
end

return LinkAccountView
