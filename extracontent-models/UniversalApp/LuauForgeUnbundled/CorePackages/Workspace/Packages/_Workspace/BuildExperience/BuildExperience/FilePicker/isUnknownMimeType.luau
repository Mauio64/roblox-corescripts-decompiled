local function isUnknownMimeType(p2): boolean
	return p2 == "application/octet-stream" or p2 == ""
end

return isUnknownMimeType
