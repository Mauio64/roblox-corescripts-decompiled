local React = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/React")

local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/UIBlox")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/Foundation")
local checkbox = Foundation.Checkbox

local text = Foundation.Text
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local withStyle = UIBlox.Style.withStyle
local withLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/Localization").withLocalization
local buttonType = UIBlox.App.Button.Enum.ButtonType
local partialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local getPartialPageModalMiddleContentWidth = UIBlox.App.Dialog.Modal.getPartialPageModalMiddleContentWidth

local AuthCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/AuthCommon")
local textBoxStateWrapper = AuthCommon.Components.TextBoxStateWrapper
local phoneNumberTextBox = AuthCommon.Components.PhoneNumberTextBox
local v5 = AuthCommon.Components.ScrollablePartialPageModal

if not require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/SharedFlags").FFlagScrollVerificationUpsellModalContent then
	v5 = partialPageModal
end

local linkButton = UIBlox.App.Button.LinkButton
local mergeProps = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/PhoneUpsell/Utils/mergeProps")

local fFlagHomePhoneVerificationUpsellNewCopy = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/SharedFlags").FFlagHomePhoneVerificationUpsellNewCopy
local FFlagPhoneUpsellFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/PhoneUpsell/PhoneUpsell/Flags/FFlagPhoneUpsellFocusNavigation")

local v6 = {
	alwaysShowLegalText = false,
	requireLegalTextCheckbox = false,
	buttonKey = "Feature.VerificationUpsell.Action.Continue",
	legalTextKey = "Feature.VerificationUpsell.Description.ShortCodeLegalDisclaimerUA",
	shouldShowVerificationText = if fFlagHomePhoneVerificationUpsellNewCopy then false else nil
}

local function getButtonStackProps(buttonKey, onActivated, isDisabled, extraButtonKey, onActivated2, p2)
	local v8 = {
		{
			buttonType = buttonType.PrimarySystem,
			props = {
				onActivated = onActivated,
				text = buttonKey,
				isDisabled = isDisabled
			}
		}
	}

	if extraButtonKey and extraButtonKey ~= "" then
		table.insert(v8, 1, {
			buttonType = buttonType.Secondary,
			props = {
				onActivated = onActivated2,
				text = extraButtonKey,
				isDisabled = false
			}
		})
	end

	local buttonStackProps = {
		buttonHeight = 48,
		forcedFillDirection = Enum.FillDirection.Vertical,
		buttons = v8
	}

	if p2 then
		buttonStackProps.disableRoactGamepadButtonSelection = true
		v8[#v8].props.NextSelectionUp = p2.NextSelectionUp
	end

	return buttonStackProps
end

local function AddPhoneView(p2)
	local v8 = mergeProps(v6, p2)

	local function noOp() end

	local state, setState = React.useState(false)

	local ref = React.useRef(nil)

	local partialPageModalMiddleContentWidth = getPartialPageModalMiddleContentWidth(v8.screenSize.X)

	local v9 = {
		phoneNumberKey = "Feature.VerificationUpsell.Label.PhoneNumber",
		phonePrivacyDisclaimerKey = "Feature.VerificationUpsell.Description.PhoneNumberNeverPublic",
		termsOfUseKey = "Feature.VerificationUpsell.Action.TermsOfUse",
		privacyPolicyKey = "Feature.VerificationUpsell.Action.PrivacyPolicy",
		titleKey = v8.titleKey,
		descriptionKey = v8.descriptionKey,
		buttonKey = v8.buttonKey,
		legalTextKey = v8.legalTextKey,
		verificationKey = fFlagHomePhoneVerificationUpsellNewCopy and "Feature.VerificationUpsell.Description.AddPhoneBody" or nil
	}

	if v8.extraButtonKey and v8.extraButtonKey ~= "" then
		v9.extraButtonKey = v8.extraButtonKey
	end

	return withStyle(function(data)
		return withLocalization(v9)(function(props)
			local baseSize = data.Font.BaseSize
			local relativeSize = data.Font.Body.RelativeSize
			local relativeSize2 = data.Font.CaptionHeader.RelativeSize
			local isDisabled = v8.isDisabled or v8.requireLegalTextCheckbox and not state
			local v10 = v8.countryCode.prefix == "1" and not v8.disableLegalText

			local createElement = React.createElement
			local v12 = {
				title = props.titleKey,
				screenSize = v8.screenSize,
				buttonStackProps = getButtonStackProps(
					props.buttonKey,
					v8.onSetPhoneNumber,
					isDisabled,
					props.extraButtonKey,
					v8.onExtraButtonClick,
					FFlagPhoneUpsellFocusNavigation and v10 and { NextSelectionUp = ref } or nil
				),
				onCloseClicked = v8.onClose,
				position = v8.isKeyboardShowing and UDim2.new(0.5, 0, 1, -v8.keyboardHeight) or nil,
				anchorPoint = v8.isKeyboardShowing and Vector2.new(0.5, 1) or nil
			}

			local createElement2 = React.createElement
			local v15 = {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0)
			}
			local v16 = {
				ContentPadding = React.createElement("UIPadding", {
					PaddingTop = UDim.new(0, 12),
					PaddingBottom = UDim.new(0, 24)
				}),
				ListLayout = React.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					Padding = UDim.new(0, 6)
				}),
				BodyText = React.createElement("TextLabel", {
					LayoutOrder = 0,
					BackgroundTransparency = 1,
					Text = props.descriptionKey,
					TextSize = baseSize,
					TextColor3 = data.Theme.TextDefault.Color,
					TextTransparency = data.Theme.TextDefault.Transparency,
					FontFace = normalizeFontFace(data.Tokens.Typography.BodyLarge.Font),
					TextXAlignment = Enum.TextXAlignment.Left,
					TextWrapped = true,
					Size = UDim2.new(0, partialPageModalMiddleContentWidth, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}),
				PhoneInput = React.createElement(textBoxStateWrapper, {
					ChildClass = phoneNumberTextBox,
					ErrorState = v8.errorMessage ~= "",
					ErrorText = v8.errorMessage,
					Size = UDim2.new(1, 0, 0, 36),
					LayoutOrder = 1,
					ChildProps = {
						CountryCode = v8.countryCode,
						SetCountryCode = v8.setCountryCode,
						Text = v8.phoneNumber,
						PlaceholderText = props.phoneNumberKey,
						Font = data.Font.Body.Font,
						TextSize = baseSize * relativeSize,
						TextXAlignment = Enum.TextXAlignment.Left,
						Color = data.Theme.BackgroundUIContrast.Color,
						Transparency = data.Theme.BackgroundUIContrast.Transparency,
						TextColor = data.Theme.TextDefault.Color,
						PlaceholderColor = data.Theme.UIDefault.Color,
						TextTransparency = data.Theme.TextDefault.Transparency,
						ClearTextOnFocus = false,
						PaddingX = 12,
						TextInputTypeOverride = v8.usePhoneNumberTextType and Enum.TextInputType.Phone or Enum.TextInputType.Number,
						onChangeText = v8.onPhoneNumberTextChange,
						onFocused = v8.onPhoneInputFocus,
						onFocusLost = noOp,
						phoneCountryCodeSelectorCallback = v8.onCountryCodeSelectorClick
					}
				}),
				PrivacyText = React.createElement("TextLabel", {
					LayoutOrder = 2,
					BackgroundTransparency = 1,
					Text = props.phonePrivacyDisclaimerKey,
					TextSize = baseSize * relativeSize2,
					TextColor3 = data.Theme.TextEmphasis.Color,
					TextTransparency = data.Theme.TextEmphasis.Transparency,
					FontFace = normalizeFontFace(data.Tokens.Typography.BodyLarge.Font),
					TextXAlignment = Enum.TextXAlignment.Left,
					TextWrapped = true,
					Size = UDim2.new(0, partialPageModalMiddleContentWidth, 0, 24)
				}),
				VerificationText = 0,
				LegalTextContainer = 0,
				LegalButtonsContainer = 0
			}

			local v17 = if fFlagHomePhoneVerificationUpsellNewCopy and v8.shouldShowVerificationText then React.createElement(text, {
				tag = "auto-y size-full-0 text-wrap text-body-small text-align-x-left",
				Text = props.verificationKey,
				LayoutOrder = 2
			}) else nil
			v16.VerificationText = v17

			local v18 = not v8.disableLegalText

			if v18 then
				if v8.requireLegalTextCheckbox then
					v18 = React.createElement(
						"Frame",
						{
							LayoutOrder = 3,
							BackgroundTransparency = 1,
							Size = UDim2.new(0, partialPageModalMiddleContentWidth, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y
						},
						{
							UIListLayout = React.createElement("UIListLayout", {
								FillDirection = Enum.FillDirection.Horizontal,
								HorizontalAlignment = Enum.HorizontalAlignment.Center,
								VerticalAlignment = Enum.VerticalAlignment.Center,
								Padding = UDim.new(0, 6)
							}),
							LegalCheckbox = React.createElement(checkbox, {
								onActivated = setState,
								isChecked = state,
								label = ""
							}),
							LegalText = React.createElement("TextLabel", {
								BackgroundTransparency = 1,
								Text = props.legalTextKey,
								TextSize = baseSize * relativeSize2,
								TextColor3 = data.Theme.TextDefault.Color,
								TextTransparency = data.Theme.TextDefault.Transparency,
								FontFace = normalizeFontFace(data.Tokens.Typography.BodyLarge.Font),
								TextXAlignment = Enum.TextXAlignment.Left,
								TextWrapped = true,
								Size = UDim2.new(1, -32, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y
							})
						}
					)
				elseif v8.alwaysShowLegalText or v8.countryCode.prefix == "1" then
					v18 = React.createElement("TextLabel", {
						LayoutOrder = 3,
						BackgroundTransparency = 1,
						Text = props.legalTextKey,
						TextSize = baseSize * relativeSize2,
						TextColor3 = data.Theme.TextDefault.Color,
						TextTransparency = data.Theme.TextDefault.Transparency,
						FontFace = normalizeFontFace(data.Tokens.Typography.BodyLarge.Font),
						TextXAlignment = Enum.TextXAlignment.Left,
						TextWrapped = true,
						Size = UDim2.new(0, partialPageModalMiddleContentWidth, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y
					})
				else
					v18 = nil
				end
			end

			v16.LegalTextContainer = v18
			local v19

			if v8.countryCode.prefix == "1" then
				v19 = not v8.disableLegalText

				if v19 then
					v19 = React.createElement(
						"Frame",
						{
							LayoutOrder = 4,
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y
						},
						{
							UIListLayout = React.createElement("UIListLayout", {
								FillDirection = Enum.FillDirection.Horizontal,
								SortOrder = Enum.SortOrder.LayoutOrder,
								HorizontalAlignment = Enum.HorizontalAlignment.Center,
								VerticalAlignment = Enum.VerticalAlignment.Center,
								Padding = UDim.new(0, 5)
							}),
							TermsOfUseButton = React.createElement(linkButton, {
								text = props.termsOfUseKey,
								onActivated = v8.onTermsOfUseClick,
								layoutOrder = 5,
								fontStyle = "CaptionBody",
								size = UDim2.fromScale(0.2, 0.2),
								buttonRef = if FFlagPhoneUpsellFocusNavigation then ref else nil
							}),
							TextButtonDivider = React.createElement("TextLabel", {
								LayoutOrder = 6,
								BackgroundTransparency = 1,
								Text = "-",
								TextSize = baseSize * relativeSize2,
								TextColor3 = data.Theme.TextDefault.Color,
								TextTransparency = data.Theme.TextDefault.Transparency,
								FontFace = normalizeFontFace(data.Tokens.Typography.BodyLarge.Font),
								TextXAlignment = Enum.TextXAlignment.Center,
								TextWrapped = true,
								AutomaticSize = Enum.AutomaticSize.XY
							}),
							PrivacyPolicyButton = React.createElement(linkButton, {
								text = props.privacyPolicyKey,
								onActivated = v8.onPrivacyPolicyClick,
								layoutOrder = 7,
								fontStyle = "CaptionBody"
							})
						}
					)
				end
			else
				v19 = false
			end

			v16.LegalButtonsContainer = v19
			return createElement(v5, v12, {
				Middle = createElement2("Frame", v15, v16)
			})
		end)
	end)
end

return AddPhoneView
