local function fadeOpacity(value: number, p: number) -- 2 equivalent calls inferred from this helper
	return math.clamp(value, 0, 1) ^ p
end

local function buildTransparencySequence(fn)
	local numberSequenceKeypoints = {}

	for i = 0, 19 do
		local v = i / 19
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(v, 1 - fn(v)))
	end

	return NumberSequence.new(numberSequenceKeypoints)
end

local function resolveExponent(p: number?, p2: number)
	return if p == nil or p ~= p or p <= 0 or p == 1e999 then p2 else p
end

local function getSduiFullBleedHeroFades(p: number?, p2: number?)
	local v = (p == nil or p ~= p or p <= 0 or p == 1e999) and 2.5 or p
	local v2 = (p2 == nil or p2 ~= p2 or p2 <= 0 or p2 == 1e999) and 1.5 or p2

	return {
		bottomFadeTransparency = buildTransparencySequence(function(value: number)
			return fadeOpacity(value, v) -- inferred equivalent call
		end),
		cornerScrimTransparency = buildTransparencySequence(function(p3: number)
			return fadeOpacity(1 - p3, v2) -- inferred equivalent call
		end)
	}
end

return getSduiFullBleedHeroFades
