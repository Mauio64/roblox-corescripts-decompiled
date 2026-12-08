local module = require("@luauforge/bundled/gwp")
local module2 = require("@luauforge/bundled/gAi")
local module3 = require("@luauforge/bundled/gAj")
local useLocalization = require("@luauforge/bundled/gAk").Hooks.useLocalization
local useDesignTokens = require("@luauforge/bundled/gAl").useDesignTokens

local useStyle = module2.Core.Style.useStyle
local styledTextLabel = module2.App.Text.StyledTextLabel
local button = module2.App.Button.Button
local buttonType = module2.App.Button.Enum.ButtonType
local images = module2.App.ImageSet.Images
local standardButtonSize = module2.App.Button.Enum.StandardButtonSize

local module4 = require("@luauforge/bundled/gAm")

local textInput = module4.TextInput
local text = module4.Text
local button2 = module4.Button
local buttonVariant = module4.Enums.ButtonVariant
local inputSize = module4.Enums.InputSize
local iconName = module4.Enums.IconName

local module5 = require("@luauforge/bundled/gwi")
local module6 = require("@luauforge/bundled/gAn")
local module7 = require("@luauforge/bundled/gwh")
local module8 = require("@luauforge/bundled/gwg")
local module9 = require("@luauforge/bundled/gwn")
local module10 = require("@luauforge/bundled/gAp")
local module11 = require("@luauforge/bundled/gAq")
local module12 = require("@luauforge/bundled/gAr")
local fFlagEnableLoginV2Modalization = module12.FFlagEnableLoginV2Modalization
local fFlagLoginV2SubmitOnKeyboardReturn = module12.FFlagLoginV2SubmitOnKeyboardReturn
local module13 = require("@luauforge/bundled/gAs")
local module14 = require("@luauforge/bundled/gAt")

local authFormInteraction = module3.Events.authFormInteraction
local authButtonClick = module3.Events.authButtonClick
local eventStreamConstants = module3.EventStreamConstants

local uiConstants = require("@luauforge/bundled/gwc").Common.UIConstants

function LUAUWEAVE_MODULE_GLOBALS_gAh_AuthenticationMethod(props)
	local v5 = module.useContext(module6)
	local v6 = useStyle()
	local v7 = useDesignTokens()
	local v8

	if module14 and props.eventContext then
		v8 = props.eventContext
	else
		v8 = eventStreamConstants.Context.LoginFormV2Auth
	end

	local eventOrigin = if module14 and props.eventOrigin then props.eventOrigin else v5.eventOrigin

	local function reportAuthFormInteraction(p2, p3, p4, p5, p6)
		authFormInteraction(p2, p3, p4, p5 or eventOrigin, p6)
	end

	local v9 = if fFlagEnableLoginV2Modalization then module10() else false

	local v10 = module14 and props.useFoundation == true and true or v9

	local state = v5.state
	local v11 = module14 and props.password ~= nil

	local function fn(p2)
		v5.dispatch({
			type = module5.SetComponentState,
			data = { component = module7.AuthenticationScreen, payload = p2 }
		})
	end

	local password

	if v11 then
		password = props.password
	else
		password = state and state.componentState[module7.AuthenticationScreen].password or ""
	end

	local state2, setState = module.useState(false)
	local v12

	if v11 then
		v12 = props.passwordErrorKey or ""
	else
		v12 = state and state.componentState[module7.AuthenticationScreen].errorKey or ""
	end

	local v13

	if v11 then
		v13 = module8.Password
	else
		v13 = state and state.componentState[module7.AuthenticationScreen].errorType or ""
	end

	local v16 = if v12 ~= "" and v13 == module8.Password and not not v12 then v12 else nil
	local v17 = useLocalization({
		passwordLabelText = "Authentication.Login.Label.Password",
		enterPasswordPlaceholderText = "Authentication.Login.Label.EnterPassword",
		nextActionText = "Authentication.Login.Action.Next",
		signInActionText = "Authentication.Login.Action.SignInSentenceCase",
		usePasskeyActionText = "Authentication.Login.Action.UsePasskey",
		emailOneTimeCodeActionText = v10 and "Authentication.Login.Action.EmailMeCode" or "Authentication.Login.Action.EmailACode",
		passwordErrorText = v16
	})

	local function onActivated()
		if password == "" or props.isLoginInProgress then
			return
		end

		props.onSubmit(password)
	end

	local v18, v19 = module11(function()
		if password ~= "" then
			if props.isLoginInProgress then
				return
			end

			props.onSubmit(password)
		end
	end, fFlagLoginV2SubmitOnKeyboardReturn and v10, props.inputRef)
	local v20

	if v10 and props.authMethod == module8.Password then
		v20 = 0
	else
		v20 = if v10 then props.dialogBottomPadding or v7.Size.Size_300 else v7.Size.Size_200
	end

	if props.authMethod == module8.Password then
		local createElement = module.createElement
		local v22 = {
			LayoutOrder = props.layoutOrder,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0)
		}
		local children = {
			UIPadding = module.createElement("UIPadding", {
				PaddingBottom = UDim.new(0, v20)
			}),
			UIListLayout = module.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, v10 and 0 or v7.Size.Size_50)
			}),
			PasswordLabel = 0,
			PasswordField = 0,
			ErrorTextSpacing = 0,
			ErrorTextLabel = 0,
			SubmitButtonSpacing = 0,
			SubmitButton = 0
		}

		local v23 = if not v10 then module.createElement(styledTextLabel, {
			layoutOrder = 1,
			text = v17.passwordLabelText,
			fontStyle = v6.Font.Body,
			colorStyle = v6.Theme.TextEmphasis,
			richText = true
		}) else nil
		children.PasswordLabel = v23

		local createElement2 = module.createElement
		local v25 = {
			LayoutOrder = 2,
			text = not v11 and "" or password,
			label = not v10 and "" or v17.passwordLabelText,
			placeholder = 0,
			size = 0,
			textInputType = 0,
			width = 0,
			onChanged = 0,
			onFocusGained = 0,
			iconTrailing = 0,
			onReturnPressed = 0,
			isDisabled = 0,
			textBoxRef = 0,
			inputRef = 0
		}
		local v26 = if v10 then v17.enterPasswordPlaceholderText else nil
		v25.placeholder = v26
		local v27 = if v10 then inputSize.Medium else nil
		v25.size = v27

		local v28 = if state2 then Enum.TextInputType.PasswordShown else Enum.TextInputType.Password
		v25.textInputType = v28

		v25.width = UDim.new(1, 0)
		function v25.onChanged(p2)
			if v12 ~= "" and v13 == module8.Password and not v11 then
				fn({ errorKey = "" })
			end

			if v11 then
				if props.onPasswordChanged then
					props.onPasswordChanged(p2)
				end
			else
				fn({ password = p2 })
			end
		end
		function v25.onFocusGained()
			local password2 = eventStreamConstants.Field.Password
			local v30 = if module13 then eventStreamConstants.ActionType.Focus else nil
			authFormInteraction(v8, password2, v30, eventOrigin, nil)
		end

		local v30 = if state2 then uiConstants.SHOW_PASSWORD_ICON else uiConstants.HIDE_PASSWORD_ICON
		v25.iconTrailing = {
			name = v30,
			onActivated = function()
				if module13 then
					local v33 = if state2 then eventStreamConstants.Button.HidePassword else eventStreamConstants.Button.ShowPassword
					authButtonClick(v8, v33, state2 and "hide" or "show", nil, nil, eventOrigin)
				end

				setState(not state2)
			end
		}

		if not fFlagLoginV2SubmitOnKeyboardReturn then
			v19 = if v10 then onActivated else nil
		end

		v25.onReturnPressed = v19

		v25.isDisabled = props.isLoginInProgress
		v25.textBoxRef = props.textBoxRef

		if not fFlagLoginV2SubmitOnKeyboardReturn then
			v18 = props.inputRef
		end

		v25.inputRef = v18
		children.PasswordField = createElement2(textInput, v25)

		children.ErrorTextSpacing = v17.passwordErrorText
			and module.createElement("Frame", {
				LayoutOrder = 3,
				Size = UDim2.new(1, 0, 0, v7.Size.Size_100),
				BackgroundTransparency = 1
			})

		local v31 = v17.passwordErrorText

		if v31 then
			if v10 then
				v31 = module.createElement(text, {
					LayoutOrder = 4,
					Text = v17.passwordErrorText,
					tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert"
				})
			else
				v31 = module.createElement(styledTextLabel, {
					layoutOrder = 4,
					text = v17.passwordErrorText,
					fontStyle = v6.Font.BodySmall,
					colorStyle = v6.Theme.Alert,
					automaticSize = Enum.AutomaticSize.XY,
					textWrapped = true
				})
			end
		end

		children.ErrorTextLabel = v31

		children.SubmitButtonSpacing = module.createElement("Frame", {
			LayoutOrder = 5,
			Size = UDim2.new(1, 0, 0, v7.Size.Size_400),
			BackgroundTransparency = 1
		})
		local v32

		if v10 then
			v32 = module.createElement(button2, {
				LayoutOrder = 6,
				text = v17.signInActionText,
				variant = buttonVariant.Emphasis,
				size = inputSize.Medium,
				width = UDim.new(1, 0),
				onActivated = onActivated,
				isLoading = props.isLoginInProgress,
				isDisabled = password == ""
			})
		else
			v32 = module.createElement(button, {
				layoutOrder = 6,
				text = v17.nextActionText,
				buttonTextOverride = module9.getButtonTextOverrideConfig(),
				onActivated = function()
					props.onSubmit(password)
				end,
				standardSize = standardButtonSize.Regular,
				buttonType = buttonType.PrimaryContextual,
				isLoading = props.isLoginInProgress,
				isDisabled = password == ""
			})
		end

		children.SubmitButton = v32
		return createElement("Frame", v22, children)
	elseif props.authMethod == module8.Passkey then
		local createElement = module.createElement
		local v22 = {
			LayoutOrder = props.layoutOrder,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0)
		}
		local v23 = {
			UIPadding = module.createElement("UIPadding", {
				PaddingBottom = UDim.new(0, v20)
			}),
			UIListLayout = module.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, v7.Size.Size_50)
			}),
			PasskeyButton = 0
		}
		local v24

		if v10 then
			local createElement2 = module.createElement
			local v26 = {
				LayoutOrder = 1,
				text = v17.usePasskeyActionText,
				variant = 0,
				size = 0,
				width = 0,
				onActivated = 0,
				isLoading = 0,
				icon = 0
			}
			local v27 = if props.isFirstItemInList then buttonVariant.Emphasis else buttonVariant.Standard
			v26.variant = v27
			v26.size = inputSize.Medium
			v26.width = UDim.new(1, 0)
			function v26.onActivated()
				props.onSubmit(nil)
			end
			v26.isLoading = props.isLoginInProgress
			v26.icon = iconName.Key
			v24 = createElement2(button2, v26)
		else
			local createElement2 = module.createElement
			local v26 = {
				layoutOrder = 1,
				text = v17.usePasskeyActionText,
				buttonTextOverride = module9.getButtonTextOverrideConfig(),
				onActivated = function()
					props.onSubmit(nil)
				end,
				standardSize = standardButtonSize.Regular,
				buttonType = 0,
				isLoading = 0,
				icon = 0
			}
			local v27 = if props.isFirstItemInList then buttonType.PrimaryContextual else buttonType.Secondary
			v26.buttonType = v27
			v26.isLoading = props.isLoginInProgress
			v26.icon = images["icons/menu/passkey"]
			v24 = createElement2(button, v26)
		end

		v23.PasskeyButton = v24
		return createElement("Frame", v22, v23)
	else
		if props.authMethod ~= module8.EmailOtp then
			error("Invalid auth method")

			return module.createElement("Frame", {
				LayoutOrder = props.layoutOrder,
				Size = UDim2.new(0, 0, 0, 0),
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.Y
			})
		end

		local createElement = module.createElement
		local v22 = {
			LayoutOrder = props.layoutOrder,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0)
		}
		local v23 = {
			UIPadding = module.createElement("UIPadding", {
				PaddingBottom = UDim.new(0, v20)
			}),
			UIListLayout = module.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, v7.Size.Size_50)
			}),
			EmailOtpButton = 0
		}
		local v24

		if v10 then
			local createElement2 = module.createElement
			local v26 = {
				LayoutOrder = 1,
				text = v17.emailOneTimeCodeActionText,
				variant = 0,
				size = 0,
				width = 0,
				onActivated = 0,
				isLoading = 0,
				icon = 0
			}
			local v27 = if props.isFirstItemInList then buttonVariant.Emphasis else buttonVariant.Standard
			v26.variant = v27
			v26.size = inputSize.Medium
			v26.width = UDim.new(1, 0)
			function v26.onActivated()
				props.onSubmit(nil)
			end
			v26.isLoading = props.isLoginInProgress
			v26.icon = iconName.Envelope
			v24 = createElement2(button2, v26)
		else
			local createElement2 = module.createElement
			local v26 = {
				layoutOrder = 1,
				text = v17.emailOneTimeCodeActionText,
				buttonTextOverride = module9.getButtonTextOverrideConfig(),
				onActivated = function()
					props.onSubmit(nil)
				end,
				standardSize = standardButtonSize.Regular,
				buttonType = 0,
				isLoading = 0,
				icon = 0
			}
			local v27 = if props.isFirstItemInList then buttonType.PrimaryContextual else buttonType.Secondary
			v26.buttonType = v27
			v26.isLoading = props.isLoginInProgress
			v26.icon = images["icons/menu/email"]
			v24 = createElement2(button, v26)
		end

		v23.EmailOtpButton = v24
		return createElement("Frame", v22, v23)
	end
end

return LUAUWEAVE_MODULE_GLOBALS_gAh_AuthenticationMethod
