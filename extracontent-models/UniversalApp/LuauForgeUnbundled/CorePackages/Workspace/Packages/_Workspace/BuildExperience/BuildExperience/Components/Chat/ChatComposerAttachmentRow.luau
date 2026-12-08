local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local CaptureTile = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/CaptureTile")

local scrollView = Foundation.ScrollView
local view = Foundation.View
local visibility = Foundation.Enums.Visibility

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
	local v6 = {
		tag = "size-full-0 auto-y",
		scroll = {
			AutomaticSize = Enum.AutomaticSize.Y,
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			CanvasSize = UDim2.fromScale(0, 1),
			ScrollingDirection = Enum.ScrollingDirection.X,
			scrollBarVisibility = visibility.None
		},
		selection = { Selectable = false },
		testId = testId
	}

	local createElement2 = React.createElement

	local v11 = if props.resourceList ~= nil then React.createElement(
		view,
		{ LayoutOrder = 1, tag = "auto-xy" },
		props.resourceList
	) else nil

	local v12 = if #props.images > 0 then React.createElement(
		view,
		{ LayoutOrder = 2, tag = "row gap-small auto-xy" },
		children
	) else nil
	return createElement(scrollView, v6, {
		Content = createElement2(view, {
			tag = "row align-y-center gap-small auto-xy padding-large"
		}, {
			ResourceList = v11,
			Images = v12
		})
	})
end

return ChatComposerAttachmentRow
