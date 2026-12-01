local parent = script:FindFirstAncestor("Moments").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Button = Foundation.Button
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View

local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

local function ThumbnailToast(props)
	local v

	if props.text == nil then
		v = false
	else
		v = props.text ~= ""
	end

	local actions = props.actions or {}
	local v2 = math.min(#actions, 2)
	local children = {}

	for i = 1, v2 do
		local action = actions[i]
		children[`Action{i}`] = React.createElement(Button, {
			text = action.text,
			onActivated = action.onActivated,
			variant = ButtonVariant.Standard,
			size = InputSize.Medium,
			fillBehavior = FillBehavior.Fill,
			LayoutOrder = v2 - i
		})
	end

	local createElement = React.createElement
	local v3 = {
		Size = UDim2.new(props.width, UDim.new()),
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-small auto-y padding-medium radius-medium bg-over-media-0",
		testId = "--moments-thumbnail-toast"
	}

	local createElement2 = React.createElement

	local v5 = {
		Thumbnail = React.createElement(Image, {
			LayoutOrder = 1,
			Image = props.thumbnail,
			ScaleType = Enum.ScaleType.Crop,
			tag = "size-1200-1200 radius-small bg-shift-200",
			testId = "--moments-thumbnail-toast--thumbnail"
		}),
		Content = 0
	}

	local createElement3 = React.createElement

	local v6 = {
		Header = React.createElement(Text, {
			LayoutOrder = 1,
			Text = props.title,
			tag = "size-full-0 auto-y text-title-small text-align-x-left text-truncate-end content-emphasis"
		}),
		Body = 0
	}
	local body

	if v then
		body = React.createElement(Text, {
			LayoutOrder = 2,
			Text = props.text,
			tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default"
		})
	end

	v6.Body = body
	v5.Content = createElement3(View, { LayoutOrder = 2, tag = "fill auto-y col gap-xxsmall" }, v6)
	local v4 = {
		Summary = createElement2(View, {
			LayoutOrder = 1,
			tag = "row gap-small align-y-top size-full-0 auto-y"
		}, v5),
		Actions = 0
	}
	local actions2

	if v2 > 0 then
		actions2 = React.createElement(View, {
			LayoutOrder = 2,
			tag = "row gap-small size-full-0 auto-y"
		}, children)
	end

	v4.Actions = actions2
	return createElement(View, v3, v4)
end

return ThumbnailToast
