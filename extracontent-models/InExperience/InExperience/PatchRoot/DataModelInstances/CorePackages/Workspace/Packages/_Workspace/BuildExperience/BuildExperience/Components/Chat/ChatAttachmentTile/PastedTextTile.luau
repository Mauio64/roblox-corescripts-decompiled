local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local ChatAttachmentTile = require(script.Parent.ChatAttachmentTile)
local IconTextTileContent = require(script.Parent.IconTextTileContent)
local TileAspectRatio = require(script.Parent.TileAspectRatio)
local truncateWithEllipsis = require(script.Parent.truncateWithEllipsis)

local IconName = Foundation.Enums.IconName

local v = {
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	["　"] = " ",
	[" "] = " ",
	[" "] = " "
}

local function getSnippet(text: string)
	local v2 = string.gsub(text, utf8.charpattern, v)

	return truncateWithEllipsis(string.match(string.gsub(v2, "%s+", " "), "^ ?(.-) ?$"), 27)
end

local function PastedTextTile(tile)
	local testId = tile.testId or "PastedTextTile"

	return React.createElement(
		ChatAttachmentTile,
		{ aspectRatio = TileAspectRatio.Landscape, isMedia = false, tile = tile, testId = testId },
		{
			Content = React.createElement(IconTextTileContent, {
				iconName = IconName.ClipboardPencil,
				text = getSnippet(tile.text),
				testId = `{testId}.Content`
			})
		}
	)
end

return PastedTextTile
