local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local ChatAttachmentTile = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/ChatAttachmentTile")
local IconTextTileContent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/IconTextTileContent")
local TileAspectRatio = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/TileAspectRatio")
local truncateWithEllipsis = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/truncateWithEllipsis")

local iconName = Foundation.Enums.IconName

local function splitFileName(value)
	local v5 = truncateWithEllipsis(value, 20)
	local v6, v7 = string.match(value, "^(.+)%.([^.]+)$")

	if v5 == value or not (v6 and v7 and #v7 <= 6) then
		return v5, nil
	end

	return truncateWithEllipsis(v6, 12), `.{v7}`
end

local function TextFileTile(p2)
	local testId = p2.testId or "TextFileTile"
	local fileName = p2.fileName
	local v5 = truncateWithEllipsis(fileName, 20)
	local v6, v7 = string.match(fileName, "^(.+)%.([^.]+)$")
	local v8

	if not (v5 == fileName or not (v6 and v7 and #v7 <= 6)) then
		v5 = truncateWithEllipsis(v6, 12)
		v8 = `.{v7}`
	end

	return React.createElement(
		ChatAttachmentTile,
		{ aspectRatio = TileAspectRatio.Square, isMedia = false, tile = p2, testId = testId },
		{
			Content = React.createElement(IconTextTileContent, {
				iconName = iconName.TextTSerif,
				text = v5,
				suffix = v8,
				testId = `{testId}.Content`
			})
		}
	)
end

return TextFileTile
