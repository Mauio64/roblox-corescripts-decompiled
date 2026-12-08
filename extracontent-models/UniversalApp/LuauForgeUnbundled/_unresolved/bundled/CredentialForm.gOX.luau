local module = require("@luauforge/bundled/gwp")
local module2 = require("@luauforge/bundled/gAm")
local useLocalization = require("@luauforge/bundled/gAk").Hooks.useLocalization
local useFocusOnMount = require("@luauforge/bundled/gOT").useFocusOnMount

local module3 = require("@luauforge/bundled/gOY")
require("@luauforge/bundled/gOV")

local button = module2.Button
local buttonVariant = module2.Enums.ButtonVariant
local inputSize = module2.Enums.InputSize
local textInput = module2.TextInput
local view = module2.View

local function CredentialForm(props)
	local v5 = {
		identifierLabel = "Authentication.Login.Label.UsernameEmailOrPhone",
		enterHere = "Authentication.Login.Label.EnterHere",
		passwordLabel = "Authentication.Login.Label.Password",
		enterPassword = "Authentication.Login.Label.EnterPassword",
		signIn = "Authentication.Login.Action.SignInSentenceCase",
		forgotCredentials = "Authentication.Login.Action.ForgotUsernameOrPassword"
	}

	if props.errorKey ~= nil then
		v5.error = props.errorKey
	end

	local v6 = useLocalization(v5)
	local v7 = useFocusOnMount(props.selectionRef)
	local v8 = not (props.identifier == "") and props.password ~= ""

	return module.createElement(
		view,
		{ Position = props.Position, Size = props.Size, tag = "col gap-large" },
		{
			Identifier = module.createElement(textInput, {
				LayoutOrder = 1,
				hasError = v6.error ~= nil,
				inputRef = v7,
				label = v6.identifierLabel,
				onChanged = props.onIdentifierChanged,
				onFocusGained = props.onFieldFocused,
				placeholder = v6.enterHere,
				text = props.identifier,
				textInputType = Enum.TextInputType.Username,
				width = UDim.new(1, 0),
				testId = "CrossDeviceMagicSignInIdentifier"
			}),
			Password = module.createElement(textInput, {
				LayoutOrder = 2,
				hasError = v6.error ~= nil,
				hint = v6.error,
				label = v6.passwordLabel,
				onChanged = props.onPasswordChanged,
				onFocusGained = props.onFieldFocused,
				onReturnPressed = props.onSubmit,
				placeholder = v6.enterPassword,
				text = props.password,
				textInputType = Enum.TextInputType.Password,
				width = UDim.new(1, 0),
				testId = "CrossDeviceMagicSignInPassword"
			}),
			Actions = module.createElement(
				view,
				{ LayoutOrder = 3, tag = "col gap-small size-full-0 auto-y" },
				{
					SignIn = module.createElement(module3, {
						LayoutOrder = 1,
						isDisabled = not v8,
						isLoading = props.isSubmitting,
						onActivated = props.onSubmit,
						size = inputSize.Large,
						text = v6.signIn,
						width = UDim.new(1, 0),
						testId = "CrossDeviceMagicSignInSignIn"
					}),
					ForgotCredentials = module.createElement(button, {
						LayoutOrder = 2,
						NextSelectionDown = props.nextSelectionDown,
						onActivated = props.onForgotCredentials,
						ref = props.bottomControlRef,
						size = inputSize.Large,
						text = v6.forgotCredentials,
						variant = buttonVariant.Utility,
						width = UDim.new(1, 0),
						testId = "CrossDeviceMagicSignInForgotCredentials"
					})
				}
			)
		}
	)
end

return CredentialForm
