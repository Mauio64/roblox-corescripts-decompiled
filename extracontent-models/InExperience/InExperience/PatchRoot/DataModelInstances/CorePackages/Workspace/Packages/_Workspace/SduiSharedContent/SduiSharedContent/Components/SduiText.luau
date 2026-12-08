local parent = script:FindFirstAncestor("SduiSharedContent").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagSduiTextEmptyFallback = SharedFlags.FFlagSduiTextEmptyFallback
local React = require(parent.React)
local Foundation = require(parent.Foundation)
require(parent.SduiCompat)
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSduiImageShare = SharedFlags2.FFlagSduiImageShare

local function SduiText(props)
	local createElement = React.createElement
	local text = Foundation.Text
	local v = {
		AnchorPoint = props.anchorPoint,
		AutomaticSize = props.automaticSize,
		LayoutOrder = props.layoutOrder,
		Position = props.position,
		RichText = props.richText,
		Rotation = props.rotation,
		Size = props.size,
		SizeConstraint = props.sizeConstraint,
		Text = 0,
		TextScaled = 0,
		TextTruncate = 0,
		TextWrapped = 0,
		TextXAlignment = 0,
		TextYAlignment = 0,
		Visible = 0,
		ZIndex = 0,
		aspectRatio = 0,
		backgroundStyle = 0,
		cornerRadius = 0,
		cursor = 0,
		fontStyle = 0,
		isDisabled = 0,
		onActivated = 0,
		onSecondaryActivated = 0,
		padding = 0,
		scale = 0,
		selection = 0,
		tag = 0,
		testId = 0,
		textStyle = 0
	}
	local text2

	if FFlagSduiTextEmptyFallback then
		text2 = props.text or ""
	else
		text2 = props.text
	end

	v.Text = text2
	local textScaled

	if FFlagSduiImageShare then
		textScaled = props.textScaled
	end

	v.TextScaled = textScaled
	v.TextTruncate = props.textTruncate
	v.TextWrapped = props.textWrapped
	v.TextXAlignment = props.textXAlignment
	v.TextYAlignment = props.textYAlignment
	v.Visible = props.visible
	v.ZIndex = props.zIndex
	v.aspectRatio = props.aspectRatio
	v.backgroundStyle = props.backgroundStyle
	v.cornerRadius = props.cornerRadius
	v.cursor = props.cursorType
	v.fontStyle = props.fontStyle
	v.isDisabled = props.isDisabled
	v.onActivated = props.onActivated
	v.onSecondaryActivated = props.onSecondaryActivated
	v.padding = props.padding
	v.scale = props.scale
	v.selection = props.selectable ~= nil and { Selectable = props.selectable } or nil
	v.tag = props.tag
	v.testId = props.testId
	v.textStyle = props.textStyle
	return createElement(text, v, props.children)
end

return SduiText
