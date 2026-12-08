local module = require("@luauforge/bundled/gzZ")
local module2 = require("@luauforge/bundled/gDR")
local module3 = require("@luauforge/bundled/gAe")

require("@luauforge/bundled/gHK")

local authenticationMethod = module3.Components.AuthenticationMethod
local needHelpButton = module3.Components.NeedHelpButton
local authenticationMethodType = module3.Enums.AuthenticationMethodType

local view = module2.View
local text = module2.Text
local button = module2.Button
local divider = module2.Divider
local buttonVariant = module2.Enums.ButtonVariant
local inputSize = module2.Enums.InputSize
local orientation = module2.Enums.Orientation

local function noop() end

local function renderOption(props, isPending, p2)
	return module.createElement(button, {
		text = props.text,
		icon = props.icon,
		variant = buttonVariant.Standard,
		size = inputSize.Medium,
		width = UDim.new(1, 0),
		isLoading = props.isLoading,
		isDisabled = isPending and not props.isLoading,
		onActivated = props.onActivated,
		LayoutOrder = p2,
		testId = `sso-account-link-step-up-{props.type}`
	})
end

local function renderDividerLine(p2)
	return module.createElement(view, { LayoutOrder = p2, tag = "grow auto-y" }, {
		Line = module.createElement(divider, { orientation = orientation.Horizontal })
	})
end

local function renderDivider(orText, p2)
	return module.createElement(
		view,
		{
			LayoutOrder = p2,
			tag = "row align-y-center gap-medium size-full-0 auto-y",
			testId = "sso-account-link-step-up-divider"
		},
		{
			Left = renderDividerLine(1),
			Label = module.createElement(text, {
				LayoutOrder = 2,
				Text = orText,
				tag = "auto-xy text-caption-small content-muted"
			}),
			Right = renderDividerLine(3)
		}
	)
end

local function StepUpContent(props)
	local model = props.model
	local password = model.password
	local primaryOption = model.primaryOption

	local v5 = nil

	if password then
		v5 = module.createElement(
			view,
			{
				tag = "col size-full-0 auto-y",
				LayoutOrder = 2,
				testId = "sso-account-link-step-up-password"
			},
			{
				Password = module.createElement(authenticationMethod, {
					layoutOrder = 1,
					isFirstItemInList = true,
					authMethod = authenticationMethodType.Password,
					onSubmit = password.onSubmit,
					isLoginInProgress = props.isPending,
					setIsLoginInProgress = noop,
					password = password.value,
					onPasswordChanged = password.onChanged,
					passwordErrorKey = password.errorKey,
					useFoundation = true,
					eventContext = model.analyticsContext,
					eventOrigin = model.analyticsOrigin
				}),
				ForgotPassword = module.createElement(needHelpButton, {
					layoutOrder = 2,
					textKey = password.forgotPasswordKey,
					isDisabled = props.isPending,
					onBeforeActivated = password.onForgotPasswordActivated,
					useFoundation = true,
					openAccountRecovery = password.openAccountRecovery,
					openWebView = password.openWebView,
					eventOrigin = model.analyticsOrigin
				})
			}
		)
	elseif primaryOption then
		v5 = renderOption(primaryOption, props.isPending, 2)
	end

	local v6 = {}

	for k, otherOption in model.otherOptions do
		v6[otherOption.type] = renderOption(otherOption, props.isPending, k)
	end

	local createElement = module.createElement
	local v8 = {
		LayoutOrder = props.layoutOrder,
		tag = "col gap-large size-full-0 auto-y",
		testId = "sso-account-link-step-up"
	}

	local v9 = {
		Body = module.createElement(text, {
			Text = model.body,
			RichText = true,
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
			LayoutOrder = 1,
			testId = "sso-account-link-body"
		}),
		Primary = v5,
		Divider = 0,
		Others = 0,
		Error = 0
	}

	local v10 = if v5 ~= nil and #model.otherOptions > 0 then renderDivider(model.orText, 3) else nil
	v9.Divider = v10
	local v11 = if #model.otherOptions > 0 then module.createElement(
		view,
		{ tag = "col gap-small size-full-0 auto-y", LayoutOrder = 4 },
		v6
	) else nil
	v9.Others = v11

	local v12 = if model.errorText then module.createElement(text, {
		Text = model.errorText,
		tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert",
		LayoutOrder = 5,
		testId = "sso-account-link-error"
	}) else nil
	v9.Error = v12
	return createElement(view, v8, v9)
end

return StepUpContent
