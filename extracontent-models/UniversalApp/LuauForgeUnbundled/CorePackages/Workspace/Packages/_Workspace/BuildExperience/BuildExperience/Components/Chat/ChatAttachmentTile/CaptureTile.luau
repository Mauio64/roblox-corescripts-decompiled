local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local ChatAttachmentTileStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/ChatAttachmentTileStatus")
local ImageTile = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/ImageTile")

local v5 = {
	uploading = ChatAttachmentTileStatus.Loading,
	uploaded = ChatAttachmentTileStatus.Ready,
	failed = ChatAttachmentTileStatus.Error
}

local function CaptureTile(props)
	local image = props.image
	local v6 = if image.uploadStatus == nil then ChatAttachmentTileStatus.Ready else v5[image.uploadStatus]

	if v6 == nil then
		error(`CaptureTile cannot show uploadStatus {image.uploadStatus}`)
	end

	local v7 = if typeof(image.capture) == "Object" then Content.fromObject(image.capture) else image.uri

	if v7 == nil then
		error("CaptureTile needs a capture object or a uri")
	end

	return React.createElement(ImageTile, {
		image = v7,
		status = v6,
		onRetry = props.onRetry,
		onRemove = props.onRemove,
		LayoutOrder = props.LayoutOrder,
		testId = props.testId or "CaptureTile"
	})
end

return CaptureTile
