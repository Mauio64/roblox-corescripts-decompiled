local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local ChatAttachmentTile = require(script.Parent.ChatAttachmentTile)
local IconTextTileContent = require(script.Parent.IconTextTileContent)
local TileAspectRatio = require(script.Parent.TileAspectRatio)
local truncateWithEllipsis = require(script.Parent.truncateWithEllipsis)

local IconName = Foundation.Enums.IconName

local function splitFileName(fileName: string) -- 1 equivalent call inferred from this helper
	local v = truncateWithEllipsis(fileName, 20)
	local v2, v3 = string.match(fileName, "^(.+)%.([^.]+)$")

	if v == fileName or not (v2 and v3 and #v3 <= 6) then
		return v, nil
	end

	return truncateWithEllipsis(v2, 12), `.{v3}`
end

local function TextFileTile(tile)
	local testId = tile.testId or "TextFileTile"
	local text, suffix = splitFileName(tile.fileName) -- inferred equivalent call

	return React.createElement(
		ChatAttachmentTile,
		{ aspectRatio = TileAspectRatio.Square, isMedia = false, tile = tile, testId = testId },
		{
			Content = React.createElement(IconTextTileContent, {
				iconName = IconName.TextTSerif,
				text = text,
				suffix = suffix,
				testId = `{testId}.Content`
			})
		}
	)
end

return TextFileTile
