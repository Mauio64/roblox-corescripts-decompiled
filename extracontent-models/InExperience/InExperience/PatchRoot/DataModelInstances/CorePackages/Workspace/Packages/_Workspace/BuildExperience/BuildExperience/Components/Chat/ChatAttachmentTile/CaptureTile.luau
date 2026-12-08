local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

require(BuildExperience.Chat.chatTypes)
local ChatAttachmentTileStatus = require(script.Parent.ChatAttachmentTileStatus)
local ImageTile = require(script.Parent.ImageTile)

local v = {
	uploading = ChatAttachmentTileStatus.Loading,
	uploaded = ChatAttachmentTileStatus.Ready,
	failed = ChatAttachmentTileStatus.Error
}

local function CaptureTile(props)
	local image = props.image
	local status

	if image.uploadStatus == nil then
		status = ChatAttachmentTileStatus.Ready
	else
		status = v[image.uploadStatus]
	end

	if status == nil then
		error(`CaptureTile cannot show uploadStatus {image.uploadStatus}`)
	end

	local image2

	if typeof(image.capture) == "Object" then
		image2 = Content.fromObject(image.capture)
	else
		image2 = image.uri
	end

	if image2 == nil then
		error("CaptureTile needs a capture object or a uri")
	end

	return React.createElement(ImageTile, {
		image = image2,
		status = status,
		onRetry = props.onRetry,
		onRemove = props.onRemove,
		LayoutOrder = props.LayoutOrder,
		testId = props.testId or "CaptureTile"
	})
end

return CaptureTile
