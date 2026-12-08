local v = {
	{ 9, 13 },
	{ 32, 32 },
	{ 133, 133 },
	{ 160, 160 },
	{ 5760, 5760 },
	{ 8192, 8202 },
	{ 8232, 8233 },
	{ 8239, 8239 },
	{ 8287, 8287 },
	{ 12288, 12288 }
}

local v2 = {
	{ 65, 90, 32 },
	{ 192, 214, 32 },
	{ 216, 222, 32 },
	{ 902, 902, 38 },
	{ 904, 906, 37 },
	{ 908, 908, 64 },
	{ 910, 911, 63 },
	{ 913, 929, 32 },
	{ 931, 939, 32 },
	{ 962, 962, 1 },
	{ 1024, 1039, 80 },
	{ 1040, 1071, 32 },
	{ 1168, 1168, 1 }
}

local v3 = {
	{ 34, 34 },
	{ 39, 41 },
	{ 42, 42 },
	{ 60, 60 },
	{ 62, 62 },
	{ 91, 91 },
	{ 93, 93 },
	{ 95, 95 },
	{ 96, 96 },
	{ 123, 123 },
	{ 124, 124 },
	{ 125, 125 },
	{ 126, 126 },
	{ 8216, 8217 },
	{ 8220, 8221 }
}

local v4 = {
	{ 0, 8 },
	{ 14, 31 },
	{ 127, 132 },
	{ 134, 159 },
	{ 173, 173 },
	{ 1536, 1541 },
	{ 1564, 1564 },
	{ 1757, 1757 },
	{ 1807, 1807 },
	{ 6158, 6158 },
	{ 8203, 8207 },
	{ 8234, 8238 },
	{ 8288, 8292 },
	{ 8294, 8303 },
	{ 65279, 65279 },
	{ 65529, 65531 }
}

local v5 = {
	{ 48, 57 },
	{ 97, 122 },
	{ 192, 214 },
	{ 216, 246 },
	{ 248, 591 },
	{ 880, 884 },
	{ 886, 887 },
	{ 890, 893 },
	{ 895, 895 },
	{ 902, 902 },
	{ 904, 906 },
	{ 908, 908 },
	{ 910, 929 },
	{ 931, 1013 },
	{ 1015, 1023 },
	{ 1024, 1153 },
	{ 1162, 1327 },
	{ 1568, 1610 },
	{ 1632, 1641 },
	{ 1646, 1647 },
	{ 1649, 1747 },
	{ 1749, 1749 },
	{ 1765, 1766 },
	{ 1774, 1788 },
	{ 1791, 1791 },
	{ 1872, 1919 },
	{ 2208, 2249 },
	{ 3585, 3632 },
	{ 3634, 3635 },
	{ 3648, 3654 },
	{ 3664, 3673 },
	{ 4352, 4607 },
	{ 7680, 7935 },
	{ 12353, 12438 },
	{ 12445, 12447 },
	{ 12449, 12538 },
	{ 12540, 12543 },
	{ 12593, 12686 },
	{ 12784, 12799 },
	{ 13312, 19903 },
	{ 19968, 40959 },
	{ 44032, 55203 },
	{ 63744, 64109 },
	{ 64112, 64217 },
	{ 65382, 65470 },
	{ 65474, 65479 },
	{ 65482, 65487 },
	{ 65490, 65495 },
	{ 65498, 65500 },
	{ 1328, 1423 },
	{ 1488, 1522 },
	{ 2304, 3455 },
	{ 3712, 3839 },
	{ 4096, 4255 },
	{ 4256, 4351 },
	{ 4608, 4991 },
	{ 6016, 6143 },
	{ 131072, 173791 },
	{ 173824, 177983 },
	{ 177984, 178207 },
	{ 178208, 183983 },
	{ 183984, 191471 },
	{ 196608, 201551 },
	{ 201552, 205743 }
}

local function inRanges(p: number, items): boolean -- 6 equivalent calls inferred from this helper
	for _, item in items do
		if item[1] <= p and p <= item[2] then
			return true
		end
	end

	return false
end

local function fold(p: number)
	if p >= 65281 and p <= 65374 then
		p -= 65248
	end

	for _, v6 in v2 do
		if v6[1] <= p and p <= v6[2] then
			return p + v6[3]
		end
	end

	return p
end

local function codepointsOf(p: string) -- 1 equivalent call inferred from this helper
	local result = {}

	for _, v6 in utf8.codes(p) do
		table.insert(result, v6)
	end

	return result
end

local function fromCodepoints(list)
	local v6 = table.create(#list)

	for k, item in list do
		v6[k] = utf8.char(item)
	end

	return table.concat(v6)
end

local function collapseWhitespace(items)
	local result = {}
	local v6 = false

	for _, item in items do
		if inRanges(item, v) then -- inferred equivalent call
			v6 = #result > 0
		else
			if v6 then
				table.insert(result, 32)
				v6 = false
			end

			table.insert(result, item)
		end
	end

	return result
end

local function sameCodepoints(list, list2): boolean -- 1 equivalent call inferred from this helper
	if #list ~= #list2 then
		return false
	end

	for k, item in list do
		if item ~= list2[k] then
			return false
		end
	end

	return true
end

local function trimDecorativeBoundaries(list)
	local count = #list
	local v6 = 1

	while v6 <= count do
		if not inRanges(list[v6], v3) then -- inferred equivalent call
			break
		end

		v6 += 1
	end

	while v6 <= count do
		if not inRanges(list[count], v3) then -- inferred equivalent call
			break
		end

		count -= 1
	end

	return collapseWhitespace(table.move(list, v6, count, 1, {}))
end

local MarketplaceQueryNormalizer = {}
MarketplaceQueryNormalizer.specVersion = "marketplace-query-v2"

function MarketplaceQueryNormalizer.normalizeQueryWhitespace(p: string?)
	if p == nil or utf8.len(p) == nil then
		return nil
	end

	return fromCodepoints(collapseWhitespace(codepointsOf(p))) -- inferred equivalent call
end

function MarketplaceQueryNormalizer.canonicalizeMarketplaceQuery(p: string?)
	if p == nil or utf8.len(p) == nil then
		return nil
	end

	local v6 = {}
	local v7 = false

	for _, v8 in utf8.codes(p) do
		local v9 = fold(v8)

		if inRanges(v9, v) then -- inferred equivalent call
			v7 = #v6 > 0
		elseif not inRanges(v9, v4) then -- inferred equivalent call
			if v7 then
				table.insert(v6, 32)
				v7 = false
			end

			table.insert(v6, v9)
		end
	end

	local v8 = trimDecorativeBoundaries(v6)

	while not sameCodepoints(v8, v6) do -- inferred equivalent call
		v6 = v8
		v8 = trimDecorativeBoundaries(v8)
	end

	for _, v9 in v6 do
		if inRanges(v9, v5) then -- inferred equivalent call
			return fromCodepoints(v6)
		end
	end

	return nil
end

return MarketplaceQueryNormalizer
