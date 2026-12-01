local parent = script.Parent.Parent
local parent2 = parent.Parent.Parent.Parent
local Foundation = require(parent2.Foundation)
local RbxDesignFoundationsV1 = require(parent2.RbxDesignFoundationsV1)
local Constants = require(parent.Constants)

local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device

local function createFoundationTokens(p) -- 2 equivalent calls inferred from this helper
	return function(p2: number)
		return Foundation.Utility.getTokens(p, Device.Desktop, p2)
	end
end

local Dependencies = {}

function Dependencies.GetTokenGenerators(value)
	local lower = value:lower()

	if lower == Constants.ThemeName.Dark:lower() then
		return RbxDesignFoundationsV1.tokens.Common.Builder.Dark
	end

	if lower == Constants.ThemeName.Light:lower() then
		return RbxDesignFoundationsV1.tokens.Common.Builder.Light
	end

	return nil
end

function Dependencies.GetFoundationTokens(value)
	local lower = value:lower()

	if lower == Constants.ThemeName.Dark:lower() then
		return createFoundationTokens(ColorMode.Dark) -- inferred equivalent call
	end

	if lower ~= Constants.ThemeName.Light:lower() then
		return nil
	end

	return createFoundationTokens(ColorMode.Light) -- inferred equivalent call
end

return Dependencies
