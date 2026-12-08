local FIntBuildChatTextAttachmentMaxUtf16CodeUnits = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildChatTextAttachmentMaxUtf16CodeUnits")
local getUtf16Length = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/getUtf16Length")

local v5 = {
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
			status = v5[async.Status] or "PlatformError"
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

	local v6 = buffer.tostring(result)

	if string.sub(v6, 1, 3) == "﻿" then
		v6 = string.sub(v6, 4)
	end

	if v6 == "" then
		return { status = "Empty" }
	end

	if utf8.len(v6) == nil or string.find(v6, "\0", 1, true) ~= nil then
		return { status = "NotText" }
	end

	if FIntBuildChatTextAttachmentMaxUtf16CodeUnits < getUtf16Length(v6) then
		return { status = "TooLarge" }
	end

	return { status = "Success", text = v6 }
end

return readTextFileAsync
