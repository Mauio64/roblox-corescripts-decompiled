local parent = script.Parent
local parent2 = parent.Parent.Parent
local getTextSizeOffset = require(parent2.Utility.getTextSizeOffset)

local parent3 = parent2.Parent
local React = require(parent3.React)
local Roact = require(parent3.Roact)
local Cryo = require(parent3.Cryo)

local Foundation = require(parent3.Foundation)
local FoundationProvider = Foundation.FoundationProvider

local useTokens = Foundation.Hooks.useTokens
local LuauPolyfill = require(parent3.LuauPolyfill)
local Object = LuauPolyfill.Object

local getThemeFromName = require(parent.Themes.getThemeFromName)
local getFontFromName = require(parent.Fonts.getFontFromName)
local Constants = require(parent.Constants)
require(script.Parent.StyleTypes)
local Tokens = require(script.Parent.Tokens)
local StyleContext = require(parent2.Core.Style.StyleContext)
local Logger = require(parent2.Logger)
local UIBloxConfig = require(parent2.UIBloxConfig)

local getTokens = Tokens.getTokens
local getFoundationTokens = Tokens.getFoundationTokens
local Mappers = Tokens.Mappers
local foundationSurfaceTokensDiffer = require(script.Parent.foundationSurfaceTokensDiffer)

local v = { ["dark"] = Foundation.Enums.Theme.Dark, light = Foundation.Enums.Theme.Light }

local v2 = {
	themeName = Constants.DefaultThemeName,
	fontName = Constants.DefaultFontName,
	deviceType = Constants.DefaultDeviceType,
	settings = Constants.DefaultSettings
}

local function deriveStyle(p, p2, p3: number?, p4)
	local v3 = p4.Config ~= nil
	local tokens = getTokens(p, p2, p3)
	local foundationTokens = getFoundationTokens(p, p2)
	local v4

	if v3 then
		v4 = Cryo.Dictionary.join(foundationTokens, p4)
	else
		v4 = foundationTokens
	end

	local mapColorTokensToFoundation = Mappers.mapColorTokensToFoundation(tokens, v4)

	local mapThemeToFoundation = Mappers.mapThemeToFoundation
	local themeFromName = getThemeFromName(p2)
	local v5 = if v3 then p4 else foundationTokens
	local theme = mapThemeToFoundation(themeFromName, v5)

	local addFoundationFlatKeys = Mappers.addFoundationFlatKeys

	if not v3 then
		p4 = foundationTokens
	end

	return {
		tokens = addFoundationFlatKeys(mapColorTokensToFoundation, p4),
		theme = theme,
		foundationTokens = foundationTokens
	}
end

local object = setmetatable({}, { __mode = "k" })
local v3 = {}

local function getSharedDerivedStyle(deviceType, state, scale: number?, p)
	local v4 = if p.Config == nil then v3 else p
	local sharedDerivedStyles = object[v4]

	if sharedDerivedStyles == nil then
		sharedDerivedStyles = {}
		object[v4] = sharedDerivedStyles
	end

	local formatted = `{state}|{deviceType}|{scale}`
	local sharedDerivedStyle = sharedDerivedStyles[formatted]

	if sharedDerivedStyle == nil then
		sharedDerivedStyle = deriveStyle(deviceType, state, scale, p)
		sharedDerivedStyles[formatted] = sharedDerivedStyle
	end

	return sharedDerivedStyle
end

local function AppStyleProvider(p)
	local v4 = Object.assign({}, v2, p.style)
	local state, setState = React.useState(v4.themeName)
	local scale = v4.settings and v4.settings.scale
	local state2, setState2 = React.useState(0)
	local v5 = useTokens()
	local v6 = v5.Config ~= nil
	local v7

	if UIBloxConfig.shareDerivedStyleTokens then
		v7 = getSharedDerivedStyle(v4.deviceType, state, scale, v5)
	else
		v7 = deriveStyle(v4.deviceType, state, scale, v5)
	end

	local foundationTokens = v7.foundationTokens
	local theme = v7.theme
	local tokens = v7.tokens

	local style = {
		Font = getFontFromName(v4.fontName, tokens),
		Theme = theme,
		Tokens = tokens,
		Settings = 0
	}
	local settings

	if v4.settings then
		settings = {
			PreferredTransparency = v4.settings.preferredTransparency,
			ReducedMotion = v4.settings.reducedMotion,
			PreferredTextSize = v4.settings.preferredTextSize,
			Scale = v4.settings.scale
		}
	else
		settings = Constants.DefaultSettings
	end

	style.Settings = settings

	local ref = React.useRef(false)
	React.useEffect(function()
		ref.current = true
		setState(v4.themeName)
		return function()
			ref.current = false
		end
	end, { ref, v4.themeName, setState })

	React.useEffect(function()
		local textSizeOffset, v8 = getTextSizeOffset(tokens.Typography.BodyLarge.Font)

		if textSizeOffset then
			setState2(v8)
		end
	end, { v4.settings.preferredTextSize })

	local updateTheme = React.useCallback(function(_, p2)
		if ref.current then
			setState(p2)
		end
	end, { ref, setState })

	local themeName = React.useMemo(function()
		if state:lower() == Constants.ThemeName.Dark:lower() then
			return Constants.ThemeName.Dark
		end

		if state:lower() == Constants.ThemeName.Light:lower() then
			return Constants.ThemeName.Light
		end

		return Constants.DefaultThemeName
	end, { state })

	local createElement = React.createElement
	local provider = StyleContext.Provider
	local hasSurfaceOverrides

	if v6 then
		hasSurfaceOverrides = foundationSurfaceTokensDiffer(foundationTokens, v5)
	else
		hasSurfaceOverrides = false
	end

	local element = createElement(provider, {
		value = {
			style = style,
			updateTheme = updateTheme,
			derivedValues = { textSizeOffset = state2 },
			styleMetadata = { ThemeName = themeName, HasSurfaceOverrides = hasSurfaceOverrides }
		}
	}, Roact.oneChild(p.children))

	if v6 then
		return element
	end

	if _G.ENVIRONMENT ~= "PRODUCTION" and (_G.ENVIRONMENT == "DEVELOPMENT" or _G.__DEV__) then
		local parent4 = script.Parent.Parent.Parent
		local packages = parent4:FindFirstAncestor("Packages") or parent4:FindFirstAncestor("CorePackages")
		local v8

		if packages and packages:FindFirstChild("Dev") and packages.Dev:FindFirstChild("JestGlobals") then
			v8 = pcall(require, packages.Dev.JestGlobals)
		else
			v8 = false
		end

		if not v8 then
			Logger:warning(debug.traceback("FoundationProvider not found. Please ensure that the FoundationProvider is present in the component tree."))
		end
	end

	return React.createElement(
		FoundationProvider,
		{ theme = v[state:lower()], device = v4.deviceType, preferences = v4.settings },
		element
	)
end

return AppStyleProvider
