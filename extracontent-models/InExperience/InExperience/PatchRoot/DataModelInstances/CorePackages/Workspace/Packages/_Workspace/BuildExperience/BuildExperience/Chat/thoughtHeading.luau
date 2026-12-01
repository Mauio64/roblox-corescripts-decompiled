local v = {
	{ 192, 591 },
	{ 880, 1023 },
	{ 1024, 1327 },
	{ 1424, 1535 },
	{ 1536, 1791 },
	{ 3584, 3711 },
	{ 12352, 12543 },
	{ 13312, 19903 },
	{ 19968, 40959 },
	{ 44032, 55215 }
}

local function isWordCodepoint(p: number): boolean
	if p < 128 then
		return string.find(string.char(p), "[%w_]") ~= nil
	end

	if p == 215 or p == 247 then
		return false
	end

	for _, v2 in v do
		if v2[1] <= p and p <= v2[2] then
			return true
		end
	end

	return false
end

local function isWordBefore(value: string, p: number, flag: boolean)
	if p <= 1 then
		return false
	end

	if not flag then
		return string.find(string.sub(value, p - 1, p - 1), "[%w_]") ~= nil
	end

	local v2 = utf8.offset(value, -1, p)
	return v2 ~= nil and isWordCodepoint(utf8.codepoint(value, v2))
end

local function isWordAt(value: string, p: number, flag: boolean) -- 1 equivalent call inferred from this helper
	if #value < p then
		return false
	end

	if flag then
		return isWordCodepoint(utf8.codepoint(value, p))
	end

	return string.find(string.sub(value, p, p), "[%w_]") ~= nil
end

local function stripEmphasis(value: string, p: string)
	local v2 = utf8.len(value) ~= nil
	local formatted = `{p}+([^{p}%s][^{p}]-){p}+`
	local v3 = 1
	local v4 = {}

	while true do
		local v5, v6, v7 = string.find(value, formatted, v3)

		if v5 == nil or v6 == nil or v7 == nil then
			break
		end

		if isWordBefore(value, v5, v2) then
			table.insert(v4, (string.sub(value, v3, v5)))
			v3 = v5 + 1
		elseif isWordAt(value, v6 + 1, v2) then -- inferred equivalent call
			table.insert(v4, (string.sub(value, v3, v5)))
			v3 = v5 + 1
		else
			table.insert(v4, (string.sub(value, v3, v5 - 1)))
			table.insert(v4, v7)
			v3 = v6 + 1
		end
	end

	table.insert(v4, (string.sub(value, v3)))
	return table.concat(v4)
end

local function cleanThoughtBody(value: string)
	local v2 = string.gsub(value, "\r\n", "\n")

	local v3 = {}
	local v4 = string.gsub(v2, "`([^`]+)`", function(p: string)
		table.insert(v3, p)
		return (("\1%*\2"):format(#v3))
	end)

	local v5 = stripEmphasis(stripEmphasis(string.gsub(v4, "%*%*", ""), "_"), "%*")
	local v6 = string.gsub(v5, "\1(%d+)\2", function(p: string)
		return v3[tonumber(p)]
	end)

	local v7 = string.gsub(v6, "`", "")
	local v8 = string.gsub(v7, "\n\n\n+", "\n\n")
	return (string.match(v8, "^%s*(.-)%s*$"))
end

local ThoughtHeading = {}

function ThoughtHeading.getThoughtHeading(value)
	if typeof(value) ~= "string" then
		return nil
	end

	local v2 = string.match(value, "^%s*%*%*([^\r\n]-)%*%*")

	if v2 == nil then
		return nil
	end

	local v3 = string.match(v2, "^%s*(.-)%s*$")

	if v3 == "" then
		return nil
	end

	return (string.sub(v3, 1, (utf8.offset(v3, 81) or #v3 + 1) - 1))
end

function ThoughtHeading.splitThought(value: string)
	local v2, v3 = string.match(value, "^%s*%*%*([^\r\n]-)%*%*(.*)$")
	local title = v2 == nil and "" or cleanThoughtBody(v2)

	if v3 == nil or title == "" then
		return { title = nil, body = cleanThoughtBody(value) }
	end

	return { title = title, body = cleanThoughtBody(v3) }
end

return ThoughtHeading
