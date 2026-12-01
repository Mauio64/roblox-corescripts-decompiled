local function getTrackWidth(data, flag: boolean)
	if not data.isSides then
		return data.width
	end

	local width = data.width

	for _, accessory in data.accessories do
		local v

		if accessory.hasIcon and (flag or not accessory.hasText) then
			v = data.iconWidth
		else
			v = accessory.textWidth
		end

		if v == nil then
			return nil
		end

		width -= v + data.gap
	end

	return width
end

local function getDataSliderAccessoryForm(p): string
	local trackWidth = getTrackWidth(p, false)

	if trackWidth == nil or p.textMinTrackWidth <= trackWidth then
		return "Text"
	end

	local trackWidth2 = getTrackWidth(p, true)

	if trackWidth2 and p.accessoryMinTrackWidth <= trackWidth2 then
		return "Icon"
	end

	return "Hidden"
end

return getDataSliderAccessoryForm
