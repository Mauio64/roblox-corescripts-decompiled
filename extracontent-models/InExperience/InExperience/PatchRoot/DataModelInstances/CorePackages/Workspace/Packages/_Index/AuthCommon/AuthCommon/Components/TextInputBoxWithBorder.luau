local AuthCommon = script:FindFirstAncestor("AuthCommon")
local parent = AuthCommon.Parent

local Roact = require(parent.Roact)
require(parent.React)

local UIBlox = require(parent.UIBlox)
local Foundation = require(parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle

local PasswordBox = require(AuthCommon.Components.PasswordBox)
local GenericTextBox = require(AuthCommon.Components.GenericTextBox)
local AuthStatefulRoundCornerBorder = require(AuthCommon.Components.AuthStatefulRoundCornerBorder)

local SharedFlags = require(parent.SharedFlags)
local GetFFlagEnableAuthStatefulTextInputUpdates = SharedFlags.GetFFlagEnableAuthStatefulTextInputUpdates
local FFlagPasswordFieldPlaceholderColor = require(AuthCommon.Flags.FFlagPasswordFieldPlaceholderColor)

local SharedFlags2 = require(parent.SharedFlags)
local FFlagAuthTextInputHideEmptyErrorLabel = SharedFlags2.FFlagAuthTextInputHideEmptyErrorLabel

local extended = Roact.PureComponent:extend(script.Name)

extended.defaultProps = {
	text = "",
	textInputType = Enum.TextInputType.NoSuggestions,
	textInputHeight = 30,
	textInputListPadding = 12,
	borderState = AuthStatefulRoundCornerBorder.BorderState.Default
}

function extended.render(p)
	local props = p.props
	local text = props.text
	local textInputType = props.textInputType
	local textInputHeight = props.textInputHeight
	local v = not GetFFlagEnableAuthStatefulTextInputUpdates() and 12 or props.textInputListPadding

	local layoutOrder = props.layoutOrder
	local borderState = props.borderState
	local placeholderText = props.placeholderText
	local onChangeTextCallback = props.onChangeTextCallback
	local onFocused = props.onFocused
	local onFocusLost = props.onFocusLost
	local labelText = props.labelText
	local errorText = props.errorText

	if FFlagAuthTextInputHideEmptyErrorLabel and errorText == "" then
		errorText = nil
	end

	local maxLength = props.maxLength
	local v2 = props.textInputType == Enum.TextInputType.Password

	return withStyle(function(props2)
		local font = props2.Font.Body.Font
		local textSize = props2.Font.BaseSize * props2.Font.Body.RelativeSize
		local color = props2.Theme.TextDefault.Color
		local transparency = props2.Theme.TextDefault.Transparency
		local color2 = props2.Theme.BackgroundUIContrast.Color
		local transparency2 = props2.Theme.BackgroundUIContrast.Transparency
		local placeholderColor = props2.Theme.UIDefault.Color
		local textColor = props2.Theme.TextEmphasis.Color

		if props.placeholderTextColor then
			placeholderColor = props.placeholderTextColor
		end

		if props.labelTextColor then
			textColor = props.labelTextColor
		end

		if props.textBarColor then
			color2 = props.textBarColor
		end

		local createElement = Roact.createElement
		local v3 = {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = layoutOrder,
			Size = UDim2.new(1, 0, 0, 0)
		}
		local v4 = {
			ListLayout = Roact.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				Padding = UDim.new(0, v)
			}),
			TextBoxLabel = labelText and Roact.createElement("TextLabel", {
				LayoutOrder = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Text = labelText,
				TextWrapped = true,
				FontFace = normalizeFontFace(props2.Tokens.Typography.CaptionLarge.Font),
				TextSize = props2.Font.BaseSize * props2.Font.CaptionHeader.RelativeSize,
				TextColor3 = textColor,
				TextTransparency = props2.Theme.TextEmphasis.Transparency,
				TextXAlignment = Enum.TextXAlignment.Left
			}),
			TextBox = 0,
			ErrorText = 0
		}

		local createElement2 = Roact.createElement
		local v5 = {
			size = UDim2.new(1, 0, 0, textInputHeight),
			layoutOrder = GetFFlagEnableAuthStatefulTextInputUpdates() and 2 or layoutOrder,
			borderState = borderState
		}

		local passwordBox = v2

		if passwordBox then
			local createElement3 = Roact.createElement
			local v6 = {
				LayoutOrder = not GetFFlagEnableAuthStatefulTextInputUpdates() and 2 or nil,
				Size = UDim2.new(1, 0, 1, 0),
				Color = color2,
				Transparency = transparency2,
				TextSize = textSize,
				TextColor = color,
				TextTransparency = transparency,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = text,
				PlaceholderText = placeholderText,
				PlaceholderColor3 = 0,
				PlaceholderColor = 0,
				ManualFocusRelease = false,
				CaptureFocusOnTapStart = true,
				onChangeText = 0
			}
			local placeholderColor2

			if not FFlagPasswordFieldPlaceholderColor then
				placeholderColor2 = placeholderColor
			end

			v6.PlaceholderColor3 = placeholderColor2
			local placeholderColor3

			if FFlagPasswordFieldPlaceholderColor then
				placeholderColor3 = placeholderColor
			end

			v6.PlaceholderColor = placeholderColor3

			v6.onChangeText = onChangeTextCallback
			passwordBox = createElement3(PasswordBox, v6)
		end

		local genericTextBox = not v2

		if genericTextBox then
			local createElement3 = Roact.createElement
			local v6 = {
				LayoutOrder = not GetFFlagEnableAuthStatefulTextInputUpdates() and 2 or nil,
				Size = UDim2.new(1, 0, 1, 0),
				Text = text,
				Font = font,
				TextSize = textSize,
				TextColor = color,
				TextTransparency = transparency,
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				Color = color2,
				Transparency = transparency2,
				TextInputType = textInputType,
				onChangeText = onChangeTextCallback,
				PlaceholderText = placeholderText,
				PlaceholderColor = placeholderColor,
				PaddingX = 12,
				onFocused = onFocused,
				onFocusLost = onFocusLost,
				TextBoxRef = 0,
				maxLength = 0
			}
			local textBoxRef

			if GetFFlagEnableAuthStatefulTextInputUpdates then
				textBoxRef = props.textBoxRef
			end

			v6.TextBoxRef = textBoxRef
			v6.maxLength = maxLength
			genericTextBox = createElement3(GenericTextBox, v6)
		end

		v4.TextBox = createElement2(AuthStatefulRoundCornerBorder, v5, {
			PasswordBox = passwordBox,
			GenericTextBox = genericTextBox
		})

		v4.ErrorText = errorText and Roact.createElement("TextLabel", {
			LayoutOrder = 3,
			BackgroundTransparency = 1,
			Text = errorText,
			TextSize = props2.Font.CaptionBody.RelativeSize * props2.Font.BaseSize,
			FontFace = normalizeFontFace(props2.Tokens.Typography.TitleLarge.Font),
			TextColor3 = props2.Theme.Alert.Color,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			TextWrapped = true,
			Size = UDim2.new(1, 0, 0, 0)
		})
		return createElement("Frame", v3, v4)
	end)
end

return extended
