local function getButtonStackHeight(buttonStackProps) -- 1 equivalent call inferred from this helper
	if buttonStackProps == nil or buttonStackProps.buttons == nil then
		return 0
	end

	local count = #buttonStackProps.buttons

	if count == 0 then
		return 0
	end

	local buttonHeight = buttonStackProps.buttonHeight or 36
	local marginBetween = buttonStackProps.marginBetween or 12

	return count * buttonHeight + (count - 1) * marginBetween
end

return {
	getMaxMiddleHeight = function(p, p2: number?)
		local v = getButtonStackHeight(p.buttonStackProps) + 72 + 24 + 12 -- inferred equivalent call

		return (math.max((p2 or p.screenSize.Y) - v, 48))
	end,
	SCROLL_GAP = 12
}
