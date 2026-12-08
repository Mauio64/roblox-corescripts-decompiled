local v = {
	["&amp;"] = "&",
	["&lt;"] = "<",
	["&gt;"] = ">",
	["&quot;"] = "\"",
	["&apos;"] = "'"
}

local function unescapeRichText(value: string)
	return (string.gsub(value, "&%a+;", function(p)
		return v[p] or p
	end))
end

return unescapeRichText
