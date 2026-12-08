local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local ChatAttachmentTile = require(script.Parent.ChatAttachmentTile)
local TileAspectRatio = require(script.Parent.TileAspectRatio)

local Image = Foundation.Image

local function ImageTile(props)
	local testId = props.testId or "ImageTile"

	local createElement = React.createElement
	local aspectRatio

	if props.imageAspectRatio == nil then
		aspectRatio = TileAspectRatio.Square
	else
		aspectRatio = TileAspectRatio.fit(props.imageAspectRatio)
	end

	return createElement(
		ChatAttachmentTile,
		{ aspectRatio = aspectRatio, isMedia = true, tile = props, testId = testId },
		{
			Content = React.createElement(Image, {
				ImageContent = props.image,
				ScaleType = Enum.ScaleType.Crop,
				tag = "size-full radius-medium",
				testId = `{testId}.Image`
			})
		}
	)
end

return ImageTile
