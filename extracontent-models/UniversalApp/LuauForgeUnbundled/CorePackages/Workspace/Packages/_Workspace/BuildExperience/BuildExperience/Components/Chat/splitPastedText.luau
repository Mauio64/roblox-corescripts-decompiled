local FIntBuildChatPasteAttachmentMinCharacters = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildChatPasteAttachmentMinCharacters")

local FIntBuildChatPasteAttachmentMaxUtf16CodeUnits = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildChatPasteAttachmentMaxUtf16CodeUnits")
local getUtf16Length = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/getUtf16Length")

local function getByteOffsetFromUtf16(value, p2)
	local total = 1

	for k, v5 in utf8.codes(value) do
		if total == p2 then
			return k
		end

		total += v5 > 65535 and 2 or 1
	end

	if total == p2 then
		return #value + 1
	end

	return nil
end

local function splitPastedText(list, value, p2)
	local v5 = #value - #list

	if v5 < FIntBuildChatPasteAttachmentMinCharacters or p2 < 1 then
		return nil
	end

	local function getInsertionStart(p3)
		if p3 >= 1 and string.sub(value, 1, p3 - 1) .. string.sub(value, p3 + v5) == list then
			return p3
		end

		return nil
	end

	local function getPastedText(p3)
		return (string.sub(value, p3, p3 + v5 - 1))
	end

	local v6 = getByteOffsetFromUtf16(value, p2) or 0

	if not (v6 >= 1) or string.sub(value, 1, v6 - 1) .. string.sub(value, v6 + v5) ~= list then
		v6 = nil
	end

	local v7 = p2 - v5

	if not (v7 >= 1) or string.sub(value, 1, v7 - 1) .. string.sub(value, v7 + v5) ~= list then
		v7 = nil
	end

	local v8 = v7 or v6

	if v8 == nil then
		return nil
	end

	local v9 = string.sub(value, v8, v8 + v5 - 1)

	if v6 ~= nil and string.sub(value, v6, v6 + v5 - 1) ~= v9 then
		return nil
	end

	local v10 = utf8.len(v9)

	if v10 ~= nil and not (v10 < FIntBuildChatPasteAttachmentMinCharacters) and not (FIntBuildChatPasteAttachmentMaxUtf16CodeUnits < getUtf16Length(v9)) then
		return { pastedText = v9, cursorPosition = v8 }
	end

	return nil
end

return splitPastedText
