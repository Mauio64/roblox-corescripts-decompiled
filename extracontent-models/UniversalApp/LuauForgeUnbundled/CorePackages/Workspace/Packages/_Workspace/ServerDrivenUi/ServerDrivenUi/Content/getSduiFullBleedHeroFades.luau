local function fadeOpacity(value, p2)
	return math.clamp(value, 0, 1) ^ p2
end

local function buildTransparencySequence(fn)
	local numberSequenceKeypoints = {}

	for i = 0, 19 do
		local v5 = i / 19
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(v5, 1 - fn(v5)))
	end

	return NumberSequence.new(numberSequenceKeypoints)
end

local function resolveExponent(p2, p3)
	if p2 == nil or p2 ~= p2 or p2 <= 0 or p2 == 1e999 then
		return p3
	end

	return p2
end

local function getSduiFullBleedHeroFades(p2, p3)
	local v5 = (p2 == nil or p2 ~= p2 or p2 <= 0 or p2 == 1e999) and 2.5 or p2
	local v6 = (p3 == nil or p3 ~= p3 or p3 <= 0 or p3 == 1e999) and 1.5 or p3

	return {
		bottomFadeTransparency = buildTransparencySequence(function(value)
			return math.clamp(value, 0, 1) ^ v5
		end),
		cornerScrimTransparency = buildTransparencySequence(function(p4)
			local v7 = 1 - p4
			return math.clamp(v7, 0, 1) ^ v6
		end)
	}
end

return getSduiFullBleedHeroFades
