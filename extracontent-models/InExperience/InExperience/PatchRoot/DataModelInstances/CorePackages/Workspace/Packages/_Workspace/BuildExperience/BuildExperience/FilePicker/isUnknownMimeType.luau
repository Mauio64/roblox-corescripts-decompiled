local function isUnknownMimeType(p: string): boolean
	return p == "application/octet-stream" or p == ""
end

return isUnknownMimeType
