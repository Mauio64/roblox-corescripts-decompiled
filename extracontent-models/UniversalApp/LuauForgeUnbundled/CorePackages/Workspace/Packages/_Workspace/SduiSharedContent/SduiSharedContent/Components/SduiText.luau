local fFlagSduiTextEmptyFallback = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SharedFlags").FFlagSduiTextEmptyFallback
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/Foundation")
require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiCompat")
local fFlagSduiImageShare = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SharedFlags").FFlagSduiImageShare

local function SduiText(props)
	local createElement = React.createElement
	local text = Foundation.Text
	local v5 = {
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
	local v6 = if fFlagSduiTextEmptyFallback then props.text or "" else props.text
	v5.Text = v6
	local v7 = if fFlagSduiImageShare then props.textScaled else nil
	v5.TextScaled = v7
	v5.TextTruncate = props.textTruncate
	v5.TextWrapped = props.textWrapped
	v5.TextXAlignment = props.textXAlignment
	v5.TextYAlignment = props.textYAlignment
	v5.Visible = props.visible
	v5.ZIndex = props.zIndex
	v5.aspectRatio = props.aspectRatio
	v5.backgroundStyle = props.backgroundStyle
	v5.cornerRadius = props.cornerRadius
	v5.cursor = props.cursorType
	v5.fontStyle = props.fontStyle
	v5.isDisabled = props.isDisabled
	v5.onActivated = props.onActivated
	v5.onSecondaryActivated = props.onSecondaryActivated
	v5.padding = props.padding
	v5.scale = props.scale
	v5.selection = props.selectable ~= nil and { Selectable = props.selectable } or nil
	v5.tag = props.tag
	v5.testId = props.testId
	v5.textStyle = props.textStyle
	return createElement(text, v5, props.children)
end

return SduiText
