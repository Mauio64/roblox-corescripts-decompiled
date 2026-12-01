local v5 = {}

return {
	register = function(p2)
		v5[p2] = true
		return function()
			v5[p2] = nil
		end
	end,
	isBlocked = function(p2): boolean
		for k in v5 do
			local absolutePosition = k.AbsolutePosition
			local absoluteSize = k.AbsoluteSize

			if
				p2.X >= absolutePosition.X
				and p2.X <= absolutePosition.X + absoluteSize.X
				and p2.Y >= absolutePosition.Y
				and p2.Y <= absolutePosition.Y + absoluteSize.Y
			then
				return true
			end
		end

		return false
	end
}
