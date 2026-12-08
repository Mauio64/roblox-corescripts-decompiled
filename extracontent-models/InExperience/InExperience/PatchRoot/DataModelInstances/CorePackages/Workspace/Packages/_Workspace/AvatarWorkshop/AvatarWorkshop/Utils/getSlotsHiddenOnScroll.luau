local GetSlotsHiddenOnScroll = {}
GetSlotsHiddenOnScroll.HIDE_DISTANCE = 8
GetSlotsHiddenOnScroll.SHOW_DISTANCE = 8

function GetSlotsHiddenOnScroll.getInitialState()
	return { isHidden = false, anchorY = nil }
end

function GetSlotsHiddenOnScroll.getNextState(p, value: number, p2: number, p3: number)
	local anchorY2 = math.clamp(value, 0, (math.max(p2, 0)))

	if anchorY2 <= p3 then
		if p.isHidden or p.anchorY ~= anchorY2 then
			return { isHidden = false, anchorY = anchorY2 }
		end

		return p
	else
		local anchorY = p.anchorY

		if anchorY == nil then
			return { isHidden = p.isHidden, anchorY = anchorY2 }
		end

		if p.isHidden then
			local anchorY3 = math.max(anchorY, anchorY2)

			if anchorY3 - anchorY2 >= 8 then
				return { isHidden = false, anchorY = anchorY2 }
			end

			if anchorY3 == anchorY then
				return p
			end

			return { isHidden = true, anchorY = anchorY3 }
		else
			local anchorY3 = math.min(anchorY, anchorY2)

			if anchorY2 - anchorY3 >= 8 then
				return { isHidden = true, anchorY = anchorY2 }
			end

			if anchorY3 == anchorY then
				return p
			end

			return { isHidden = false, anchorY = anchorY3 }
		end
	end
end

return GetSlotsHiddenOnScroll
