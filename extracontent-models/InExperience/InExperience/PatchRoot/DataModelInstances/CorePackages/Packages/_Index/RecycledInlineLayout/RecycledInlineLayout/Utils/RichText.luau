local parent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local MarkdownCore = require(parent.MarkdownCore)

local Escape = MarkdownCore.Utils.Escape

local function openTag(item)
	local attributes = item.attributes

	if attributes == nil or next(attributes) == nil then
		return `<{item.name}>`
	end

	local v = {}

	for k in attributes do
		table.insert(v, k)
	end

	table.sort(v)
	local v2 = { item.name }

	for _, v3 in v do
		local attribute = attributes[v3]
		local v4 = string.find(attribute, "\"", 1, true) and "'" or "\""
		table.insert(v2, `{v3}={v4}{attribute}{v4}`)
	end

	return `<{table.concat(v2, " ")}>`
end

local RichText = {}

function RichText:format(list)
	if list == nil or #list == 0 then
		return self
	end

	local escapeRichFormatting = Escape.escapeRichFormatting(self)

	for _, item in list do
		escapeRichFormatting = `{openTag(item)}{escapeRichFormatting}</{item.name}>`
	end

	return escapeRichFormatting
end

function RichText.hasTags(list): boolean
	return list ~= nil and #list > 0
end

function RichText.escape(p: string)
	return Escape.escapeRichFormatting(p)
end

RichText.openTag = openTag
return RichText
