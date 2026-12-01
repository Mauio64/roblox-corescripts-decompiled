local parent = script.Parent.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local Style = require(parent2.Style)

local UiModeBrandThemeContext = Style.UiModeBrandThemeContext

require(script.Parent.Parent.Components.AppHeaderBarClassicThemeBackground)

local SharedFlags = require(parent2.SharedFlags)
local FFlagAppNavBarPerItemThemeOverride = SharedFlags.FFlagAppNavBarPerItemThemeOverride
local FFlagClassicThemeHeaderGradientFromTokens = require(parent.Flags.FFlagClassicThemeHeaderGradientFromTokens)

local v = { Classic_light = 0, Classic_dark = 0 }
local gradientColor

if not FFlagClassicThemeHeaderGradientFromTokens then
	gradientColor = Color3.fromHex("#CDECFF")
end

v.Classic_light = {
	centerImage = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_light.png",
	gradientColor = gradientColor
}
local gradientColor2

if not FFlagClassicThemeHeaderGradientFromTokens then
	gradientColor2 = Color3.fromHex("#042349")
end

v.Classic_dark = {
	centerImage = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_dark.png",
	gradientColor = gradientColor2
}

local function useClassicThemeHeaderBackgroundConfig()
	if not FFlagAppNavBarPerItemThemeOverride then
		return nil
	end

	local theme = React.useContext(Style.AppearanceContext).theme:lower()

	return v[`{React.useContext(UiModeBrandThemeContext).foundationThemeName}_{theme}`]
end

return useClassicThemeHeaderBackgroundConfig
