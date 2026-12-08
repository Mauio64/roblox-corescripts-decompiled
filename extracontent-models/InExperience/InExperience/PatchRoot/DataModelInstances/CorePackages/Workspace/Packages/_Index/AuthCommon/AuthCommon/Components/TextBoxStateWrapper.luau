local parent = script:FindFirstAncestor("AuthCommon").Parent

local Cryo = require(parent.Cryo)
local UIBlox = require(parent.UIBlox)
local Foundation = require(parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local Roact = require(parent.Roact)
require(parent.React)

local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local RobloxAppAssets = require(parent.RobloxAppAssets)
local GetImageData = RobloxAppAssets.GetImageData
local withStyle = UIBlox.Style.withStyle

local SharedFlags = require(parent.SharedFlags)
local FFlagAuthTextInputHideEmptyErrorLabel = SharedFlags.FFlagAuthTextInputHideEmptyErrorLabel

local extended = Roact.Component:extend("TextBoxStateWrapper")

extended.defaultProps = {
	IconSize = UDim2.new(1, 0, 1, 0),
	TextBoxLabelPadding = 12,
	InnerSidePadding = 0
}

function extended:init()
	self:setState({ Focused = false, Hover = false })

	function self.onMouseEnter()
		self:setState({ Hover = true })
	end

	function self.onMouseLeave()
		self:setState({ Hover = false })
	end

	function self.onFocused(...)
		self:setState({ Focused = true })

		local props = self.props

		if props.ChildProps.onFocused then
			props.ChildProps.onFocused(...)
		end
	end

	function self.onFocusLost(...)
		self:setState({ Focused = false })

		local props = self.props

		if props.ChildProps.onFocusLost then
			props.ChildProps.onFocusLost(...)
		end
	end
end

function extended.render(data)
	local props = data.props
	local helpComponent = props.HelpComponent
	local errorText = props.ErrorText

	if FFlagAuthTextInputHideEmptyErrorLabel and errorText == "" then
		errorText = nil
	end

	local labelText = props.LabelText

	return withStyle(function(props2)
		local color = props2.Theme.UIDefault.Color
		local transparency = props2.Theme.UIDefault.Transparency

		if props.ErrorState then
			color = props2.Theme.Alert.Color
			transparency = props2.Theme.Alert.Transparency
		elseif data.state.Focused then
			color = props2.Theme.IconEmphasis.Color
			transparency = props2.Theme.IconEmphasis.Transparency
		elseif data.state.Hover then
			color = props2.Theme.IconDefault.Color
			transparency = props2.Theme.IconDefault.Transparency
		end

		local createElement = Roact.createElement
		local onPositionChangedCallbacksByAbsolutePosition = {
			AnchorPoint = props.AnchorPoint,
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = props.LayoutOrder,
			Position = props.Position,
			Size = UDim2.fromScale(1, 0),
			[Roact.Change.AbsolutePosition] = props.onPositionChangedCallback
		}
		local v = {
			ListLayout = Roact.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				Padding = UDim.new(0, props.TextBoxLabelPadding)
			}),
			TextBoxLabel = labelText and Roact.createElement("TextLabel", {
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				FontFace = normalizeFontFace(props2.Tokens.Typography.CaptionLarge.Font),
				LayoutOrder = 1,
				Size = UDim2.fromScale(1, 0),
				Text = labelText,
				TextColor3 = props2.Theme.TextEmphasis.Color,
				TextSize = props.TextBoxLabelTextSize,
				TextTransparency = props2.Theme.TextEmphasis.Transparency,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left
			}),
			TextBox = Roact.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 2,
				Size = props.Size,
				[Roact.Ref] = props.buttonRef
			}, {
				Border = Roact.createElement(ImageSetLabel, {
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 2,
					BackgroundTransparency = 1,
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(9, 9, 9, 9),
					Image = GetImageData("LuaApp/buttons/buttonStroke") or "LuaApp/buttons/buttonStroke",
					ImageColor3 = color,
					ImageTransparency = transparency
				}),
				TextBox = Roact.createElement(props.ChildClass, Cryo.Dictionary.join(props.ChildProps, {
					Size = UDim2.new(1, 0, 1, 0),
					onMouseEnter = data.onMouseEnter,
					onMouseLeave = data.onMouseLeave,
					onFocused = data.onFocused,
					onFocusLost = data.onFocusLost
				})),
				IconWrapper = props.Icon and Roact.createElement("Frame", {
					Size = UDim2.new(1, 0, 1, 0),
					Position = UDim2.new(1, -2, 0, 0),
					AnchorPoint = Vector2.new(1, 0),
					BackgroundTransparency = 1,
					ZIndex = 2
				}, {
					AspectRatio = Roact.createElement("UIAspectRatioConstraint", { AspectRatio = 1 }),
					Icon = Roact.createElement(ImageSetLabel, {
						Size = props.IconSize,
						Position = UDim2.new(0.5, 0, 0.5, 0),
						AnchorPoint = Vector2.new(0.5, 0.5),
						BackgroundTransparency = 1,
						Image = props.Icon,
						ImageColor3 = color,
						ImageTransparency = transparency
					})
				})
			}),
			ErrorText = 0,
			HelpComponentWrapper = 0
		}

		local errorText2 = errorText

		if errorText2 then
			errorText2 = Roact.createElement("TextLabel", {
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				FontFace = normalizeFontFace(props2.Tokens.Typography.BodySmall.Font),
				LayoutOrder = 3,
				Size = UDim2.fromScale(1, 0),
				Text = errorText,
				TextColor3 = props2.Theme.Alert.Color,
				TextSize = props2.Font.CaptionBody.RelativeSize * props2.Font.BaseSize,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left
			}, {
				Padding = props.InnerSidePadding ~= 0 and Roact.createElement("UIPadding", {
					PaddingRight = UDim.new(0, props.InnerSidePadding),
					PaddingLeft = UDim.new(0, props.InnerSidePadding)
				})
			})
		end

		v.ErrorText = errorText2

		local helpComponentWrapper = not errorText and helpComponent

		if helpComponentWrapper then
			helpComponentWrapper = Roact.createElement("Frame", {
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 4,
				Size = UDim2.fromScale(1, 0)
			}, {
				Padding = props.InnerSidePadding ~= 0 and Roact.createElement("UIPadding", {
					PaddingRight = UDim.new(0, props.InnerSidePadding),
					PaddingLeft = UDim.new(0, props.InnerSidePadding)
				}),
				HelpComponent = helpComponent
			})
		end

		v.HelpComponentWrapper = helpComponentWrapper
		return createElement("Frame", onPositionChangedCallbacksByAbsolutePosition, v)
	end)
end

return extended
