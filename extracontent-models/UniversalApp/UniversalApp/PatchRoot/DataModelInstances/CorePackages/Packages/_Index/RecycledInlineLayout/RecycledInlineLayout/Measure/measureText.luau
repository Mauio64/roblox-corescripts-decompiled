local parent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local MarkdownCore = require(parent.MarkdownCore)

local TextService = game:GetService("TextService")

local v = {}
local count = 0

local function fontKey(data) -- 1 equivalent call inferred from this helper
	if data == nil then
		return ""
	end

	return `{data.Family}|{data.Weight.Value}|{data.Style.Value}`
end

local function approximate(text: string, size: number, flag: boolean?)
	if flag then
		text = string.gsub(string.gsub(text, "<[^>]*>", ""), "&#?%w+;", "x")
	end

	return Vector2.new((utf8.len(text) or #text) * size * 0.5, size)
end

local function measure(text: string, font, size: number, flag: boolean?)
	if MarkdownCore.Utils.isCli() then
		return approximate(text, size, flag)
	end

	local getTextBoundsParams = Instance.new("GetTextBoundsParams")
	getTextBoundsParams.Text = text
	getTextBoundsParams.Size = size
	getTextBoundsParams.RichText = flag == true

	if font ~= nil then
		getTextBoundsParams.Font = font
	end

	local success, textBoundsAsync = pcall(TextService.GetTextBoundsAsync, TextService, getTextBoundsParams)

	if success then
		return textBoundsAsync
	end

	getTextBoundsParams.RichText = false
	return TextService:GetTextBoundsAsync(getTextBoundsParams)
end

local function measureText(text: string, p, size: number, flag: boolean?)
	if typeof(p) == "EnumItem" then
		p = Font.fromEnum(p)
	end

	local formatted = `{size}|{flag and 1 or 0}|{fontKey(p)}|{text}` -- inferred equivalent call
	local v2 = v[formatted]

	if v2 then
		return v2
	end

	if count >= 4096 then
		table.clear(v)
		count = 0
	end

	local v3 = measure(text, p, size, flag)
	v[formatted] = v3
	count += 1
	return v3
end

return measureText
