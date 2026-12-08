local Roact = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Roact")
require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/React")

local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/UIBlox")
local normalizeFontFace = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Foundation").Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle

local module3 = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/PasswordBox")
local module4 = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/GenericTextBox")
local AuthStatefulRoundCornerBorder = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/AuthStatefulRoundCornerBorder")

local getFFlagEnableAuthStatefulTextInputUpdates = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/SharedFlags").GetFFlagEnableAuthStatefulTextInputUpdates
local FFlagPasswordFieldPlaceholderColor = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Flags/FFlagPasswordFieldPlaceholderColor")

local fFlagAuthTextInputHideEmptyErrorLabel = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/SharedFlags").FFlagAuthTextInputHideEmptyErrorLabel

local extended = Roact.PureComponent:extend("TextInputBoxWithBorder")

extended.defaultProps = {
	text = "",
	textInputType = Enum.TextInputType.NoSuggestions,
	textInputHeight = 30,
	textInputListPadding = 12,
	borderState = AuthStatefulRoundCornerBorder.BorderState.Default
}

function extended.render(p2)
	local props = p2.props
	local text = props.text
	local textInputType = props.textInputType
	local textInputHeight = props.textInputHeight
	local v5 = not getFFlagEnableAuthStatefulTextInputUpdates() and 12 or props.textInputListPadding

	local layoutOrder = props.layoutOrder
	local borderState = props.borderState
	local placeholderText = props.placeholderText
	local onChangeTextCallback = props.onChangeTextCallback
	local onFocused = props.onFocused
	local onFocusLost = props.onFocusLost
	local labelText = props.labelText
	local errorText = props.errorText

	if fFlagAuthTextInputHideEmptyErrorLabel and errorText == "" then
		errorText = nil
	end

	local maxLength = props.maxLength
	local v6 = props.textInputType == Enum.TextInputType.Password

	return withStyle(function(props2)
		local font = props2.Font.Body.Font
		local v7 = props2.Font.BaseSize * props2.Font.Body.RelativeSize
		local color = props2.Theme.TextDefault.Color
		local transparency = props2.Theme.TextDefault.Transparency
		local v8 = props2.Theme.BackgroundUIContrast.Color
		local transparency2 = props2.Theme.BackgroundUIContrast.Transparency
		local v9 = props2.Theme.UIDefault.Color
		local v10 = props2.Theme.TextEmphasis.Color

		if props.placeholderTextColor then
			v9 = props.placeholderTextColor
		end

		if props.labelTextColor then
			v10 = props.labelTextColor
		end

		if props.textBarColor then
			v8 = props.textBarColor
		end

		local createElement = Roact.createElement
		local v12 = {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = layoutOrder,
			Size = UDim2.new(1, 0, 0, 0)
		}
		local v13 = {
			ListLayout = Roact.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				Padding = UDim.new(0, v5)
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
				TextColor3 = v10,
				TextTransparency = props2.Theme.TextEmphasis.Transparency,
				TextXAlignment = Enum.TextXAlignment.Left
			}),
			TextBox = 0,
			ErrorText = 0
		}

		local createElement2 = Roact.createElement
		local v15 = {
			size = UDim2.new(1, 0, 0, textInputHeight),
			layoutOrder = getFFlagEnableAuthStatefulTextInputUpdates() and 2 or layoutOrder,
			borderState = borderState
		}

		local v17 = v6

		if v17 then
			v17 = Roact.createElement(module3, {
				LayoutOrder = not getFFlagEnableAuthStatefulTextInputUpdates() and 2 or nil,
				Size = UDim2.new(1, 0, 1, 0),
				Color = v8,
				Transparency = transparency2,
				TextSize = v7,
				TextColor = color,
				TextTransparency = transparency,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = text,
				PlaceholderText = placeholderText,
				PlaceholderColor3 = if not FFlagPasswordFieldPlaceholderColor then v9 else nil,
				PlaceholderColor = if FFlagPasswordFieldPlaceholderColor then v9 else nil,
				ManualFocusRelease = false,
				CaptureFocusOnTapStart = true,
				onChangeText = onChangeTextCallback
			})
		end

		local v18 = not v6

		if v18 then
			local createElement3 = Roact.createElement
			local v20 = {
				LayoutOrder = not getFFlagEnableAuthStatefulTextInputUpdates() and 2 or nil,
				Size = UDim2.new(1, 0, 1, 0),
				Text = text,
				Font = font,
				TextSize = v7,
				TextColor = color,
				TextTransparency = transparency,
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				Color = v8,
				Transparency = transparency2,
				TextInputType = textInputType,
				onChangeText = onChangeTextCallback,
				PlaceholderText = placeholderText,
				PlaceholderColor = v9,
				PaddingX = 12,
				onFocused = onFocused,
				onFocusLost = onFocusLost,
				TextBoxRef = 0,
				maxLength = 0
			}

			local v21 = if getFFlagEnableAuthStatefulTextInputUpdates then props.textBoxRef else nil
			v20.TextBoxRef = v21
			v20.maxLength = maxLength
			v18 = createElement3(module4, v20)
		end

		v13.TextBox = createElement2(AuthStatefulRoundCornerBorder, v15, {
			PasswordBox = v17,
			GenericTextBox = v18
		})

		v13.ErrorText = errorText and Roact.createElement("TextLabel", {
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
		return createElement("Frame", v12, v13)
	end)
end

return extended
