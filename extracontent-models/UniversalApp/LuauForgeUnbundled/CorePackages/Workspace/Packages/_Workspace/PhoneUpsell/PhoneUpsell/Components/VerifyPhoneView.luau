local React = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/React")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/UIBlox")
local normalizeFontFace = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/Foundation").Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/Localization").Hooks.useLocalization

local buttonType = UIBlox.App.Button.Enum.ButtonType
local AuthCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/AuthCommon")
local textInputBoxWithBorder = AuthCommon.Components.TextInputBoxWithBorder
local partialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local getPartialPageModalMiddleContentWidth = UIBlox.App.Dialog.Modal.getPartialPageModalMiddleContentWidth
local v5 = AuthCommon.Components.ScrollablePartialPageModal

if not require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/SharedFlags").FFlagScrollVerificationUpsellModalContent then
	v5 = partialPageModal
end

local linkButton = UIBlox.App.Button.LinkButton

local GetFFlagDisableVerifyPhoneViewOnSuccess = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/PhoneUpsell/Flags/GetFFlagDisableVerifyPhoneViewOnSuccess")

local function VerifyPhoneView(props)
	local v6 = useStyle()
	local v7 = {
		titleKey = "Feature.VerificationUpsell.Heading.VerifyYourPhone",
		verificationCodeKey = "Feature.VerificationUpsell.Heading.VerificationCode",
		placeholderKey = "Feature.VerificationUpsell.Label.SixDigitCode",
		descriptionKey = "Feature.VerificationUpsell.Label.EnterCode",
		buttonKey = "Feature.VerificationUpsell.Action.ResendCode",
		buttonDisabledKey = "Feature.VerificationUpsell.Action.CodeResent",
		changePhoneNumberKey = "Feature.VerificationUpsell.Action.ChangePhoneNumber"
	}

	if props.extraButtonKey and props.extraButtonKey ~= "" then
		v7.extraButtonKey = props.extraButtonKey
	end

	local v8 = useLocalization(v7)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(0)

	local function getButtonStackProps(buttonKey, buttonDisabledKey, p2, onResendPhoneCode, extraButtonKey, onActivated)
		local function handleButtonClick()
			onResendPhoneCode()
			setState(true)
			setState2(p2)
			local lastTime = tick()
			local function countDown()
				local v10 = p2 - (tick() - lastTime)

				if v10 > 0 then
					setState2((math.round(v10)))
					task.delay(1, countDown)
				else
					setState2(0)
					setState(false)
				end
			end
			countDown()
		end

		local function getButtonText()
			if state then
				return buttonDisabledKey .. " (" .. state2 .. ")"
			end

			return buttonKey
		end

		local v10 = { buttonType = buttonType.PrimarySystem, props = 0 }
		local v12 = if state then buttonDisabledKey .. " (" .. state2 .. ")" else buttonKey

		v10.props = {
			onActivated = handleButtonClick,
			text = v12,
			isDisabled = state or GetFFlagDisableVerifyPhoneViewOnSuccess() and props.isDisabled
		}
		local v9 = { v10 }

		if onActivated and extraButtonKey and extraButtonKey ~= "" then
			table.insert(v9, 1, {
				buttonType = buttonType.Secondary,
				props = {
					onActivated = onActivated,
					text = extraButtonKey,
					isDisabled = GetFFlagDisableVerifyPhoneViewOnSuccess() and props.isDisabled
				}
			})
		end

		return {
			buttonHeight = 48,
			forcedFillDirection = Enum.FillDirection.Vertical,
			buttons = v9
		}
	end

	local function getBodyText(value)
		return value:gsub("{phoneNumber}", "+" .. props.prefix .. props.phoneNumber)
	end

	local partialPageModalMiddleContentWidth = getPartialPageModalMiddleContentWidth(props.screenSize.X)

	local createElement = React.createElement
	local v10 = {
		title = v8.titleKey,
		screenSize = props.screenSize,
		buttonStackProps = getButtonStackProps(
			v8.buttonKey,
			v8.buttonDisabledKey,
			10,
			props.onResendPhoneCode,
			v8.extraButtonKey,
			props.onExtraButtonClick
		),
		onCloseClicked = props.onClose,
		position = 0,
		anchorPoint = 0
	}
	local v11 = if props.isKeyboardShowing then UDim2.new(0.5, 0, 1, -props.keyboardHeight) or nil else nil
	v10.position = v11
	v10.anchorPoint = props.isKeyboardShowing and Vector2.new(0.5, 1) or nil
	return createElement(v5, v10, {
		Middle = React.createElement(
			"Frame",
			{
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0)
			},
			{
				ContentPadding = React.createElement("UIPadding", {
					PaddingTop = UDim.new(0, 24),
					PaddingBottom = UDim.new(0, 24)
				}),
				ListLayout = React.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					HorizontalAlignment = Enum.HorizontalAlignment.Left,
					Padding = UDim.new(0, 12)
				}),
				BodyText = React.createElement("TextLabel", {
					LayoutOrder = 1,
					BackgroundTransparency = 1,
					Text = v8.descriptionKey:gsub("{phoneNumber}", "+" .. props.prefix .. props.phoneNumber),
					TextSize = v6.Font.BaseSize,
					TextColor3 = v6.Theme.TextDefault.Color,
					TextTransparency = v6.Theme.TextDefault.Transparency,
					FontFace = normalizeFontFace(v6.Tokens.Typography.BodyLarge.Font),
					TextXAlignment = Enum.TextXAlignment.Left,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextWrapped = true,
					Size = UDim2.new(0, partialPageModalMiddleContentWidth, 0, 0)
				}),
				TextBox = React.createElement(textInputBoxWithBorder, {
					text = props.code,
					textInputType = props.useOTPInputType and Enum.TextInputType.OneTimePassword or Enum.TextInputType.Number,
					textInputHeight = 36,
					layoutOrder = 2,
					placeholderText = v8.placeholderKey,
					errorText = props.errorMessage,
					onChangeTextCallback = props.onCodeTextChange,
					Size = UDim2.new(1, 0, 0, 0),
					onFocused = props.onCodeInputFocus,
					maxLength = 6
				}),
				ChangePhoneButton = React.createElement(linkButton, {
					text = v8.changePhoneNumberKey,
					onActivated = props.returnToAddPhone,
					layoutOrder = 3,
					fontStyle = "CaptionBody",
					minPaddingX = 0,
					minPaddingY = 0
				})
			}
		)
	})
end

return VerifyPhoneView
