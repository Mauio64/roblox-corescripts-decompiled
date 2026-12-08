local unescapeRichText = require(script.Parent.unescapeRichText)

local function stripRichText(value: string)
	return unescapeRichText((string.gsub(value, "<[^>]*>", "")))
end

return stripRichText
