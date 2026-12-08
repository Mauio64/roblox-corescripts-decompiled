local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local ChatAttachmentTile = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/ChatAttachmentTile")
local TileAspectRatio = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/TileAspectRatio")

local image = Foundation.Image

local function ImageTile(props)
	local testId = props.testId or "ImageTile"

	local createElement = React.createElement
	local v7 = if props.imageAspectRatio == nil then TileAspectRatio.Square else TileAspectRatio.fit(props.imageAspectRatio)
	return createElement(ChatAttachmentTile, {
		aspectRatio = v7,
		isMedia = true,
		tile = props,
		testId = testId
	}, {
		Content = React.createElement(image, {
			ImageContent = props.image,
			ScaleType = Enum.ScaleType.Crop,
			tag = "size-full radius-medium",
			testId = `{testId}.Image`
		})
	})
end

return ImageTile
