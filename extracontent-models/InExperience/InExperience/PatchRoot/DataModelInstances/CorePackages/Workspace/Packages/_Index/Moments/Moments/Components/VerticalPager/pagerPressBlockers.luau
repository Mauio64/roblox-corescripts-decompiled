local v = {}
local PagerPressBlockers = {}

function PagerPressBlockers.register(p)
	v[p] = true
	return function()
		v[p] = nil
	end
end

function PagerPressBlockers.isBlocked(p): boolean
	for k in v do
		local absolutePosition = k.AbsolutePosition
		local absoluteSize = k.AbsoluteSize

		if
			p.X >= absolutePosition.X
			and p.X <= absolutePosition.X + absoluteSize.X
			and p.Y >= absolutePosition.Y
			and p.Y <= absolutePosition.Y + absoluteSize.Y
		then
			return true
		end
	end

	return false
end

return PagerPressBlockers
