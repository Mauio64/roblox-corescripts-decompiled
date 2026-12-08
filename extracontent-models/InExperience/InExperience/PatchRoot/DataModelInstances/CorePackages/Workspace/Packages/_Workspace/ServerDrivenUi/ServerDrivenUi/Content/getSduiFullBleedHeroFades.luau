local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppSduiFullBleedHeroThemeBackground = SharedFlags.FFlagLuaAppSduiFullBleedHeroThemeBackground
local v = FFlagLuaAppSduiFullBleedHeroThemeBackground and 1 or nil

local function fadeOpacity(value: number, p: number) -- 3 equivalent calls inferred from this helper
	return math.clamp(value, 0, 1) ^ p
end

local function buildTransparencySequence(fn)
	local numberSequenceKeypoints = {}

	for i = 0, 19 do
		local v2 = i / 19
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(v2, 1 - fn(v2)))
	end

	return NumberSequence.new(numberSequenceKeypoints)
end

local function resolveExponent(p: number?, p2: number)
	return if p == nil or p ~= p or p <= 0 or p == 1e999 then p2 else p
end

local function getSduiFullBleedHeroFades(p: number?, p2: number?, p3: number?)
	local v2 = (p == nil or p ~= p or p <= 0 or p == 1e999) and 2.5 or p
	local v3 = (p2 == nil or p2 ~= p2 or p2 <= 0 or p2 == 1e999) and 1.5 or p2
	local v4

	if FFlagLuaAppSduiFullBleedHeroThemeBackground then
		v4 = v

		if p3 ~= nil and p3 == p3 and not (p3 <= 0) and p3 ~= 1e999 then
			v4 = p3
		end
	else
		v4 = nil
	end

	local sduiFullBleedHeroFades = {
		bottomFadeTransparency = buildTransparencySequence(function(value: number)
			return fadeOpacity(value, v2) -- inferred equivalent call
		end),
		cornerScrimTransparency = buildTransparencySequence(function(p4: number)
			return fadeOpacity(1 - p4, v3) -- inferred equivalent call
		end),
		themeFadeTransparency = 0
	}
	local themeFadeTransparency

	if FFlagLuaAppSduiFullBleedHeroThemeBackground and v4 then
		themeFadeTransparency = buildTransparencySequence(function(p4: number)
			return fadeOpacity(1 - p4, v4) -- inferred equivalent call
		end)
	end

	sduiFullBleedHeroFades.themeFadeTransparency = themeFadeTransparency
	return sduiFullBleedHeroFades
end

return getSduiFullBleedHeroFades
