local TextService = game:GetService("TextService")

local function getHeight(text, data)
	local getTextBoundsParams = Instance.new("GetTextBoundsParams")
	getTextBoundsParams.Text = text
	getTextBoundsParams.Font = data.font
	getTextBoundsParams.Size = data.size
	getTextBoundsParams.Width = data.width
	local textBoundsAsync = TextService:GetTextBoundsAsync(getTextBoundsParams)
	getTextBoundsParams:Destroy()
	return textBoundsAsync.Y
end

local function clampToLines(text, text2, data)
	local getTextBoundsParams = Instance.new("GetTextBoundsParams")
	getTextBoundsParams.Text = text2
	getTextBoundsParams.Font = data.font
	getTextBoundsParams.Size = data.size
	getTextBoundsParams.Width = data.width
	local textBoundsAsync = TextService:GetTextBoundsAsync(getTextBoundsParams)
	getTextBoundsParams:Destroy()
	local y = textBoundsAsync.Y
	local getTextBoundsParams2 = Instance.new("GetTextBoundsParams")
	getTextBoundsParams2.Text = text
	getTextBoundsParams2.Font = data.font
	getTextBoundsParams2.Size = data.size
	getTextBoundsParams2.Width = data.width
	local textBoundsAsync2 = TextService:GetTextBoundsAsync(getTextBoundsParams2)
	getTextBoundsParams2:Destroy()

	if textBoundsAsync2.Y <= y then
		return text
	end

	local v5 = {}

	for k, v6 in utf8.codes(text) do
		table.insert(v5, k + #utf8.char(v6) - 1)
	end

	local function candidate(p2)
		local v6 = string.sub(text, 1, not (p2 > 0) and 0 or v5[p2])
		return string.gsub(v6, "%s+$", "") .. "…"
	end

	local v6 = #v5 - 1
	local v7 = 0

	while v7 < v6 do
		local v8 = (v7 + v6 + 1) // 2
		local v9 = string.sub(text, 1, not (v8 > 0) and 0 or v5[v8])
		local v10 = string.gsub(v9, "%s+$", "") .. "…"
		local getTextBoundsParams3 = Instance.new("GetTextBoundsParams")
		getTextBoundsParams3.Text = v10
		getTextBoundsParams3.Font = data.font
		getTextBoundsParams3.Size = data.size
		getTextBoundsParams3.Width = data.width
		local textBoundsAsync3 = TextService:GetTextBoundsAsync(getTextBoundsParams3)
		getTextBoundsParams3:Destroy()

		if textBoundsAsync3.Y <= y then
			v7 = v8
		else
			v6 = v8 - 1
		end
	end

	local v8 = string.sub(text, 1, not (v7 > 0) and 0 or v5[v7])
	return string.gsub(v8, "%s+$", "") .. "…"
end

return clampToLines
