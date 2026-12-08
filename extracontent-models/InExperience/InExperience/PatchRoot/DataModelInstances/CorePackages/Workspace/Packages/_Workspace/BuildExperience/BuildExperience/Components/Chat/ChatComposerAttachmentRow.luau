local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

require(BuildExperience.Chat.chatTypes)
local CaptureTile = require(script.Parent.ChatAttachmentTile.CaptureTile)

local ScrollView = Foundation.ScrollView
local View = Foundation.View
local Visibility = Foundation.Enums.Visibility

local function ChatComposerAttachmentRow(props)
	local testId = props.testId or "ChatComposerAttachmentRow"
	local onRetryImage = props.onRetryImage
	local children = {}

	for k, image in props.images do
		children[`Image-{k}`] = React.createElement(CaptureTile, {
			LayoutOrder = k,
			image = image,
			onRetry = onRetryImage ~= nil and function()
				onRetryImage(k)
			end or nil,
			onRemove = function()
				props.onRemoveImage(k)
			end,
			testId = `{testId}.Image.{k}`
		})
	end

	local createElement = React.createElement
	local v = {
		tag = "size-full-0 auto-y",
		scroll = {
			AutomaticSize = Enum.AutomaticSize.Y,
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			CanvasSize = UDim2.fromScale(0, 1),
			ScrollingDirection = Enum.ScrollingDirection.X,
			scrollBarVisibility = Visibility.None
		},
		selection = { Selectable = false },
		testId = testId
	}

	local createElement2 = React.createElement
	local resourceList

	if props.resourceList ~= nil then
		resourceList = React.createElement(View, { LayoutOrder = 1, tag = "auto-xy" }, props.resourceList)
	end

	local images

	if #props.images > 0 then
		images = React.createElement(View, { LayoutOrder = 2, tag = "row gap-small auto-xy" }, children)
	end

	return createElement(ScrollView, v, {
		Content = createElement2(View, {
			tag = "row align-y-center gap-small auto-xy padding-large"
		}, {
			ResourceList = resourceList,
			Images = images
		})
	})
end

return ChatComposerAttachmentRow
