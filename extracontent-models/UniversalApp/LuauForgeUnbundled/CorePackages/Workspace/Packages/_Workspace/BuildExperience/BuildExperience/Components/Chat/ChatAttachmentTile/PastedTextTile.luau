local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local ChatAttachmentTile = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/ChatAttachmentTile")
local IconTextTileContent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/IconTextTileContent")
local TileAspectRatio = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/TileAspectRatio")
local truncateWithEllipsis = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/truncateWithEllipsis")

local iconName = Foundation.Enums.IconName

local v5 = {
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	["　"] = " ",
	[" "] = " ",
	[" "] = " "
}

local function getSnippet(text)
	local v6 = string.gsub(text, utf8.charpattern, v5)

	return truncateWithEllipsis(string.match(string.gsub(v6, "%s+", " "), "^ ?(.-) ?$"), 27)
end

local function PastedTextTile(p2)
	local testId = p2.testId or "PastedTextTile"

	return React.createElement(
		ChatAttachmentTile,
		{ aspectRatio = TileAspectRatio.Landscape, isMedia = false, tile = p2, testId = testId },
		{
			Content = React.createElement(IconTextTileContent, {
				iconName = iconName.ClipboardPencil,
				text = getSnippet(p2.text),
				testId = `{testId}.Content`
			})
		}
	)
end

return PastedTextTile
