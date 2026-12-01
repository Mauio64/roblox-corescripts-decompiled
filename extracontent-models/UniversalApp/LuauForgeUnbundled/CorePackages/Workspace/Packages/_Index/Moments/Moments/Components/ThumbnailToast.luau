local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local button = Foundation.Button
local image = Foundation.Image
local text = Foundation.Text
local view = Foundation.View

local buttonVariant = Foundation.Enums.ButtonVariant
local fillBehavior = Foundation.Enums.FillBehavior
local inputSize = Foundation.Enums.InputSize

local function ThumbnailToast(props)
	local v5 = not (props.text == nil) and props.text ~= ""

	local actions = props.actions or {}
	local v6 = math.min(#actions, 2)
	local children = {}

	for i = 1, v6 do
		local action = actions[i]
		children[`Action{i}`] = React.createElement(button, {
			text = action.text,
			onActivated = action.onActivated,
			variant = buttonVariant.Standard,
			size = inputSize.Medium,
			fillBehavior = fillBehavior.Fill,
			LayoutOrder = v6 - i
		})
	end

	local createElement = React.createElement
	local v8 = {
		Size = UDim2.new(props.width, UDim.new()),
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-small auto-y padding-medium radius-medium bg-over-media-0",
		testId = "--moments-thumbnail-toast"
	}

	local createElement2 = React.createElement

	local v12 = {
		Thumbnail = React.createElement(image, {
			LayoutOrder = 1,
			Image = props.thumbnail,
			ScaleType = Enum.ScaleType.Crop,
			tag = "size-1200-1200 radius-small bg-shift-200",
			testId = "--moments-thumbnail-toast--thumbnail"
		}),
		Content = 0
	}

	local createElement3 = React.createElement

	local v15 = {
		Header = React.createElement(text, {
			LayoutOrder = 1,
			Text = props.title,
			tag = "size-full-0 auto-y text-title-small text-align-x-left text-truncate-end content-emphasis"
		}),
		Body = 0
	}

	local v16 = if v5 then React.createElement(text, {
		LayoutOrder = 2,
		Text = props.text,
		tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default"
	}) else nil
	v15.Body = v16
	v12.Content = createElement3(view, {
		LayoutOrder = 2,
		tag = "fill auto-y col gap-xxsmall"
	}, v15)
	local v9 = {
		Summary = createElement2(
			view,
			{ LayoutOrder = 1, tag = "row gap-small align-y-top size-full-0 auto-y" },
			v12
		),
		Actions = 0
	}

	local v17 = if v6 > 0 then React.createElement(
		view,
		{ LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y" },
		children
	) else nil
	v9.Actions = v17
	return createElement(view, v8, v9)
end

return ThumbnailToast
