local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/React")
local Style = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/Style")

local uiModeBrandThemeContext = Style.UiModeBrandThemeContext

require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/AppHeaderBar/Components/AppHeaderBarClassicThemeBackground")

local fFlagAppNavBarPerItemThemeOverride = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/SharedFlags").FFlagAppNavBarPerItemThemeOverride
local FFlagClassicThemeHeaderGradientFromTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/AppHeaderBar/Flags/FFlagClassicThemeHeaderGradientFromTokens")

local v5 = { Classic_light = 0, Classic_dark = 0 }

local v7 = if not FFlagClassicThemeHeaderGradientFromTokens then Color3.fromHex("#CDECFF") else nil
v5.Classic_light = {
	centerImage = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_light.png",
	gradientColor = v7
}

local v9 = if not FFlagClassicThemeHeaderGradientFromTokens then Color3.fromHex("#042349") else nil
v5.Classic_dark = {
	centerImage = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_dark.png",
	gradientColor = v9
}

local function useClassicThemeHeaderBackgroundConfig()
	if not fFlagAppNavBarPerItemThemeOverride then
		return nil
	end

	local theme = React.useContext(Style.AppearanceContext).theme:lower()

	return v5[`{module.useContext(uiModeBrandThemeContext).foundationThemeName}_{theme}`]
end

return useClassicThemeHeaderBackgroundConfig
