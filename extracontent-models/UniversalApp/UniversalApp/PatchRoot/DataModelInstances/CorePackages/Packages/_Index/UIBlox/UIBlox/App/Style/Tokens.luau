local dependencies = require(script.dependencies)
local parent = script.Parent.Parent.Parent

local getTokenGenerators = dependencies.GetTokenGenerators
local getFoundationTokens = dependencies.GetFoundationTokens

local UIBloxConfig = require(parent.UIBloxConfig)
local Types = require(script.Types)
local Constants = require(script.Parent.Constants)

local v = {}

local function getPlatformScale(p, p2: number?) -- 2 equivalent calls inferred from this helper
	if UIBloxConfig.disableTokenScaling then
		return 1
	end

	local v2 = math.clamp(p2 == nil and 1 or p2, 0, 1e999)

	return (p == Constants.DeviceType.Console and 1.5 or 1) * v2
end

local Tokens = {}

function Tokens.getTokens(p, p2, p3: number?)
	local v2 = getTokenGenerators(p2) or getTokenGenerators(Constants.DefaultThemeName)
	local platformScale = getPlatformScale(p, p3) -- inferred equivalent call
	return {
		Global = v2.Global(platformScale),
		Semantic = v2.Semantic(platformScale),
		Component = v2.Component(platformScale)
	}
end

Tokens.Types = Types

function Tokens.getFoundationTokens(p, p2, p3: number?)
	local platformScale = getPlatformScale(p, p3) -- inferred equivalent call

	if not UIBloxConfig.shareDerivedStyleTokens then
		return (getFoundationTokens(p2) or getFoundationTokens(Constants.DefaultThemeName))(platformScale)
	end

	local formatted = `{p2}|{platformScale}`
	local v2 = v[formatted]

	if v2 == nil then
		v2 = (getFoundationTokens(p2) or getFoundationTokens(Constants.DefaultThemeName))(platformScale)
		v[formatted] = v2
	end

	return v2
end

function Tokens.getFoundationTokensDefaultScale(p)
	return (getFoundationTokens(p) or getFoundationTokens(Constants.DefaultThemeName))(1)
end

Tokens.Mappers = require(script.mappers)
return Tokens
