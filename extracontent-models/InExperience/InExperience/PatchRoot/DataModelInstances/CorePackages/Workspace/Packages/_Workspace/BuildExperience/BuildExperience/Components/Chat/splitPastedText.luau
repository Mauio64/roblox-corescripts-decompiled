local BuildExperience = script:FindFirstAncestor("BuildExperience")

local FIntBuildChatPasteAttachmentMinCharacters = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMinCharacters)

local FIntBuildChatPasteAttachmentMaxUtf16CodeUnits = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMaxUtf16CodeUnits)
local getUtf16Length = require(BuildExperience.utils.getUtf16Length)

local function getByteOffsetFromUtf16(value: string, p: number)
	local total = 1

	for k, v in utf8.codes(value) do
		if total == p then
			return k
		end

		total += v > 65535 and 2 or 1
	end

	if total == p then
		return #value + 1
	end

	return nil
end

local function splitPastedText(list: string, value: string, p: number)
	local v = #value - #list

	if v < FIntBuildChatPasteAttachmentMinCharacters or p < 1 then
		return nil
	end

	local function getInsertionStart(p2: number) -- 2 equivalent calls inferred from this helper
		if p2 >= 1 and string.sub(value, 1, p2 - 1) .. string.sub(value, p2 + v) == list then
			return p2
		end

		return nil
	end

	local function getPastedText(p2: number) -- 2 equivalent calls inferred from this helper
		return (string.sub(value, p2, p2 + v - 1))
	end

	local insertionStart = getInsertionStart(getByteOffsetFromUtf16(value, p) or 0) -- inferred equivalent call
	local cursorPosition = getInsertionStart(p - v) or insertionStart -- inferred equivalent call

	if cursorPosition == nil then
		return nil
	end

	local pastedText = getPastedText(cursorPosition) -- inferred equivalent call

	if insertionStart ~= nil and getPastedText(insertionStart) ~= pastedText then -- inferred equivalent call
		return nil
	end

	local v2 = utf8.len(pastedText)

	if
		v2 ~= nil
		and not (v2 < FIntBuildChatPasteAttachmentMinCharacters)
		and not (FIntBuildChatPasteAttachmentMaxUtf16CodeUnits < getUtf16Length(pastedText))
	then
		return { pastedText = pastedText, cursorPosition = cursorPosition }
	end

	return nil
end

return splitPastedText
