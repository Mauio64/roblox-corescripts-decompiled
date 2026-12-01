local function getButtonStackHeight(data)
	if data == nil or data.buttons == nil then
		return 0
	end

	local count = #data.buttons

	if count == 0 then
		return 0
	end

	local buttonHeight = data.buttonHeight or 36
	local marginBetween = data.marginBetween or 12

	return count * buttonHeight + (count - 1) * marginBetween
end

return {
	getMaxMiddleHeight = function(p2, p3)
		local buttonStackProps = p2.buttonStackProps
		local v6

		if buttonStackProps == nil or buttonStackProps.buttons == nil then
			v6 = 0
		else
			local count = #buttonStackProps.buttons

			if count == 0 then
				v6 = 0
			else
				local buttonHeight = buttonStackProps.buttonHeight or 36
				local marginBetween = buttonStackProps.marginBetween or 12

				v6 = count * buttonHeight + (count - 1) * marginBetween
			end
		end

		local v7 = 72 + v6 + 24 + 12

		return (math.max((p3 or p2.screenSize.Y) - v7, 48))
	end,
	SCROLL_GAP = 12
}
