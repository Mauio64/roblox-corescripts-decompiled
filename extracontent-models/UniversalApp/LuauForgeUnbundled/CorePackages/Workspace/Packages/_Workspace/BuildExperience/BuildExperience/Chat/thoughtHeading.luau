local v5 = {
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

local function isWordCodepoint(p2): boolean
	if p2 < 128 then
		return string.find(string.char(p2), "[%w_]") ~= nil
	end

	if p2 == 215 or p2 == 247 then
		return false
	end

	for k, v6 in v5 do
		if v6[1] <= p2 and p2 <= v6[2] then
			return true
		end
	end

	return false
end

local function isWordBefore(value, p2, p3)
	if p2 <= 1 then
		return false
	end

	if not p3 then
		return string.find(string.sub(value, p2 - 1, p2 - 1), "[%w_]") ~= nil
	end

	local v6 = utf8.offset(value, -1, p2)
	return v6 ~= nil and isWordCodepoint(utf8.codepoint(value, v6))
end

local function isWordAt(value, p2, p3)
	if #value < p2 then
		return false
	end

	if p3 then
		return isWordCodepoint(utf8.codepoint(value, p2))
	end

	return string.find(string.sub(value, p2, p2), "[%w_]") ~= nil
end

local function stripEmphasis(value, p2)
	local v6 = utf8.len(value) ~= nil
	local formatted = `{p2}+([^{p2}%s][^{p2}]-){p2}+`
	local v7 = 1
	local v8 = {}

	while true do
		local v9, v10, v11 = string.find(value, formatted, v7)

		if v9 == nil or v10 == nil or v11 == nil then
			break
		end

		if isWordBefore(value, v9, v6) then
			table.insert(v8, (string.sub(value, v7, v9)))
			v7 = v9 + 1
		else
			local v12 = v10 + 1
			local v13

			if #value < v12 then
				v13 = false
			elseif v6 then
				v13 = isWordCodepoint(utf8.codepoint(value, v12))
			else
				v13 = string.find(string.sub(value, v12, v12), "[%w_]") ~= nil
			end

			if v13 then
				table.insert(v8, (string.sub(value, v7, v9)))
				v7 = v9 + 1
			else
				table.insert(v8, (string.sub(value, v7, v9 - 1)))
				table.insert(v8, v11)
				v7 = v10 + 1
			end
		end
	end

	table.insert(v8, (string.sub(value, v7)))
	return table.concat(v8)
end

local function cleanThoughtBody(value)
	local v6 = string.gsub(value, "\r\n", "\n")

	local v7 = {}
	local v8 = string.gsub(v6, "`([^`]+)`", function(p2)
		table.insert(v7, p2)
		return (("\1%*\2"):format(#v7))
	end)

	local v11 = stripEmphasis(stripEmphasis(string.gsub(v8, "%*%*", ""), "_"), "%*")
	local v12 = string.gsub(v11, "\1(%d+)\2", function(p2)
		return v7[tonumber(p2)]
	end)

	local v13 = string.gsub(v12, "`", "")
	local v14 = string.gsub(v13, "\n\n\n+", "\n\n")
	return string.match(v14, "^%s*(.-)%s*$")
end

return {
	getThoughtHeading = function(value)
		if typeof(value) ~= "string" then
			return nil
		end

		local v6 = string.match(value, "^%s*%*%*([^\r\n]-)%*%*")

		if v6 == nil then
			return nil
		end

		local v7 = string.match(v6, "^%s*(.-)%s*$")

		if v7 == "" then
			return nil
		end

		return (string.sub(v7, 1, (utf8.offset(v7, 81) or #v7 + 1) - 1))
	end,
	splitThought = function(value)
		local v6, v7 = string.match(value, "^%s*%*%*([^\r\n]-)%*%*(.*)$")
		local v8 = v6 == nil and "" or cleanThoughtBody(v6)

		if v7 == nil or v8 == "" then
			return { title = nil, body = cleanThoughtBody(value) }
		end

		return { title = v8, body = cleanThoughtBody(v7) }
	end
}
