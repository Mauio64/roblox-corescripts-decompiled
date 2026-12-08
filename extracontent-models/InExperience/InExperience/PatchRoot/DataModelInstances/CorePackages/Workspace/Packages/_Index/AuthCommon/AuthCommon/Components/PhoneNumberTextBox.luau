local AuthCommon = script:FindFirstAncestor("AuthCommon")
local parent = AuthCommon.Parent
local CoreGui = game:GetService("CoreGui")

local Roact = require(parent.Roact)
require(parent.React)
local UIBlox = require(parent.UIBlox)
local Foundation = require(parent.Foundation)
local Style = require(parent.Style)
local GetTextSize = Style.GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle

local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local RobloxAppAssets = require(parent.RobloxAppAssets)
local GetImageData = RobloxAppAssets.GetImageData
local CountryCodeSelector = require(AuthCommon.Components.CountryCodeSelector)
require(AuthCommon.Common.Types)

local extended = Roact.Component:extend("PhoneNumberTextBox")

local Portal = Roact.Portal

extended.defaultProps = { CountryCodeSize = 70, InnerPadding = 12 }

function extended:init()
	self:setState({ CountryCodeHover = false, CountryCodeSearchVisible = false })

	function self.CountryCodeMouseEnter()
		self:setState({ CountryCodeHover = true })
	end

	function self.CountryCodeMouseLeave()
		self:setState({ CountryCodeHover = false })
	end

	function self.OpenCountryCode()
		self:setState({ CountryCodeSearchVisible = true })

		local props = self.props

		if props.phoneCountryCodeSelectorCallback then
			props.phoneCountryCodeSelectorCallback(true)
		end
	end

	function self.CloseCountryCode()
		self:setState({ CountryCodeSearchVisible = false })

		local props = self.props

		if props.phoneCountryCodeSelectorCallback then
			props.phoneCountryCodeSelectorCallback(false)
		end
	end

	function self.SelectCountryCode(p)
		local props = self.props

		if props.SetCountryCode then
			props.SetCountryCode(p)
		end

		self.CloseCountryCode()
	end
end

function extended.render(data)
	local props = data.props
	return withStyle(function(props2)
		local color = props.Color
		local color2 = props2.Theme.BackgroundMuted.Color
		local transparency = props.Transparency
		local textSize = props2.Font.BaseSize * props2.Font.Body.RelativeSize
		local color3 = props2.Theme.TextDefault.Color
		local transparency2 = props2.Theme.TextDefault.Transparency
		local color4 = props2.Theme.UIDefault.Color
		local _placeholderText = props.PlaceholderText or ""
		local text = props.Text or ""
		local textInputTypeOverride = props.TextInputTypeOverride or Enum.TextInputType.Phone

		local v = " +" .. props.CountryCode.prefix
		local v2 = math.max(
			GetTextSize(v, textSize, props2.Tokens.Typography.BodyLarge.Font, Vector2.new(10000, 10000)).X + props.InnerPadding * 2,
			props.CountryCodeSize
		)

		return Roact.createElement("TextButton", {
			Size = props.Size,
			Position = props.Position,
			AnchorPoint = props.AnchorPoint,
			LayoutOrder = props.LayoutOrder,
			BackgroundTransparency = 1,
			Text = "",
			[Roact.Event.MouseEnter] = props.onMouseEnter,
			[Roact.Event.MouseLeave] = props.onMouseLeave
		}, {
			InputWrapper = Roact.createElement("Frame", {
				Size = UDim2.new(1, -v2 - 2, 1, 0),
				Position = UDim2.new(0, v2 + 2, 0, 0),
				BackgroundTransparency = 1,
				ClipsDescendants = true
			}, {
				Background = Roact.createElement(ImageSetLabel, {
					Size = UDim2.new(1, 18, 1, 0),
					Position = UDim2.new(0, -18, 0, 0),
					BackgroundTransparency = 1,
					Image = GetImageData("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
					ImageColor3 = color,
					ImageTransparency = transparency,
					BorderSizePixel = 0,
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(8, 8, 9, 9)
				}),
				InputField = Roact.createElement("TextBox", {
					BackgroundTransparency = 1,
					ZIndex = 2,
					Size = UDim2.new(1, -props.InnerPadding * 2, 1, 0),
					Position = UDim2.new(0, props.InnerPadding, 0, 0),
					PlaceholderColor3 = color4,
					PlaceholderText = props.PlaceholderText,
					Text = text,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = color3,
					TextSize = textSize,
					TextInputType = textInputTypeOverride,
					FontFace = normalizeFontFace(props2.Tokens.Typography.BodyLarge.Font),
					ClearTextOnFocus = false,
					[Roact.Event.Focused] = props.onFocused,
					[Roact.Event.FocusLost] = props.onFocusLost,
					[Roact.Change.Text] = props.onChangeText
				})
			}),
			CountryCodeButton = Roact.createElement("TextButton", {
				Size = UDim2.new(0, v2, 1, 0),
				ZIndex = 2,
				Text = "",
				BackgroundTransparency = 1,
				ClipsDescendants = true,
				[Roact.Event.MouseEnter] = data.CountryCodeMouseEnter,
				[Roact.Event.MouseLeave] = data.CountryCodeMouseLeave,
				[Roact.Event.Activated] = data.OpenCountryCode
			}, {
				Background = Roact.createElement(ImageSetLabel, {
					Size = UDim2.new(1, 18, 1, 0),
					BackgroundTransparency = 1,
					Image = GetImageData("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
					ImageColor3 = data.state.CountryCodeHover and color2 or color,
					ImageTransparency = transparency,
					BorderSizePixel = 0,
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(8, 8, 9, 9)
				}),
				Prefix = Roact.createElement("TextLabel", {
					Size = UDim2.new(1, -props.InnerPadding, 1, 0),
					TextXAlignment = Enum.TextXAlignment.Right,
					ZIndex = 2,
					FontFace = normalizeFontFace(props2.Tokens.Typography.BodyLarge.Font),
					Text = "<u>" .. v .. "</u>",
					TextSize = textSize,
					TextColor3 = color3,
					TextTransparency = transparency2,
					BackgroundTransparency = 1,
					RichText = true
				})
			}),
			Divider = Roact.createElement("Frame", {
				BackgroundColor3 = color2,
				Size = UDim2.new(0, 2, 1, 0),
				Position = UDim2.new(0, v2, 0, 0),
				BackgroundTransparency = transparency,
				BorderSizePixel = 0,
				ZIndex = 2
			}),
			CountryCodePortal = Roact.createElement(Portal, { target = CoreGui }, {
				CountryCodeSelectionGui = Roact.createElement(
					"ScreenGui",
					{
						Enabled = true,
						ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
						DisplayOrder = 13
					},
					{
						CountryCodeSelector = Roact.createElement(CountryCodeSelector, {
							WidgetVisible = data.state.CountryCodeSearchVisible,
							CloseCallback = data.CloseCountryCode,
							SelectionCallback = data.SelectCountryCode
						})
					}
				)
			})
		})
	end)
end

return extended
