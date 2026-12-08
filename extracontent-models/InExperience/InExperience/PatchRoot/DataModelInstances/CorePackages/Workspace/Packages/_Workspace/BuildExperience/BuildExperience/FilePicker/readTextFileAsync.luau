local BuildExperience = script:FindFirstAncestor("BuildExperience")

local FIntBuildChatTextAttachmentMaxUtf16CodeUnits = require(BuildExperience.Flags.FIntBuildChatTextAttachmentMaxUtf16CodeUnits)
local getUtf16Length = require(BuildExperience.utils.getUtf16Length)

local v = {
	TooLarge = "TooLarge",
	Unavailable = "Unavailable",
	InsufficientStorage = "InsufficientStorage",
	PlatformError = "PlatformError",
	Cancelled = "Cancelled"
}

local function readTextFileAsync(object)
	local async = object:LoadAsync({
		MaxSizeBytes = 3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnits + 3
	})
	local file = async.File

	if async.Status ~= "Success" or file == nil then
		return {
			status = v[async.Status] or "PlatformError"
		}
	end

	local sizeBytes = file:GetSizeBytes()

	if sizeBytes == 0 then
		file:Destroy()
		return { status = "Empty" }
	end

	local success, result = pcall(function()
		return file:ReadBytesAsync(0, sizeBytes)
	end)

	file:Destroy()

	if not success or result == nil then
		return { status = "ReadFailed" }
	end

	local text = buffer.tostring(result)

	if string.sub(text, 1, 3) == "﻿" then
		text = string.sub(text, 4)
	end

	if text == "" then
		return { status = "Empty" }
	end

	if utf8.len(text) == nil or string.find(text, "\0", 1, true) ~= nil then
		return { status = "NotText" }
	end

	if FIntBuildChatTextAttachmentMaxUtf16CodeUnits < getUtf16Length(text) then
		return { status = "TooLarge" }
	end

	return { status = "Success", text = text }
end

return readTextFileAsync
