local fFlagLuaAppSduiFullBleedHeroThemeBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppSduiFullBleedHeroThemeBackground
local v5 = fFlagLuaAppSduiFullBleedHeroThemeBackground and 1 or nil

local function fadeOpacity(value, p2)
	return math.clamp(value, 0, 1) ^ p2
end

local function buildTransparencySequence(fn)
	local numberSequenceKeypoints = {}

	for i = 0, 19 do
		local v6 = i / 19
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(v6, 1 - fn(v6)))
	end

	return NumberSequence.new(numberSequenceKeypoints)
end

local function resolveExponent(p2, p3)
	if p2 == nil or p2 ~= p2 or p2 <= 0 or p2 == 1e999 then
		return p3
	end

	return p2
end

local function getSduiFullBleedHeroFades(p2, p3, p4)
	local v6 = (p2 == nil or p2 ~= p2 or p2 <= 0 or p2 == 1e999) and 2.5 or p2
	local v7 = (p3 == nil or p3 ~= p3 or p3 <= 0 or p3 == 1e999) and 1.5 or p3
	local v8

	if fFlagLuaAppSduiFullBleedHeroThemeBackground then
		v8 = v5

		if p4 ~= nil and p4 == p4 and not (p4 <= 0) and p4 ~= 1e999 then
			v8 = p4
		end
	else
		v8 = nil
	end

	local sduiFullBleedHeroFades = {
		bottomFadeTransparency = buildTransparencySequence(function(value)
			return math.clamp(value, 0, 1) ^ v6
		end),
		cornerScrimTransparency = buildTransparencySequence(function(p5)
			local v9 = 1 - p5
			return math.clamp(v9, 0, 1) ^ v7
		end),
		themeFadeTransparency = 0
	}
	local v9

	if fFlagLuaAppSduiFullBleedHeroThemeBackground and v8 then
		v9 = buildTransparencySequence(function(p5)
			local v10 = 1 - p5
			return math.clamp(v10, 0, 1) ^ v8
		end)
	end

	sduiFullBleedHeroFades.themeFadeTransparency = v9
	return sduiFullBleedHeroFades
end

return getSduiFullBleedHeroFades
