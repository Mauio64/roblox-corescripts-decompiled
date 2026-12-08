local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/Foundation")
local FoundationCloudAssets = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/FoundationCloudAssets")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/React")
local Style = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/Style")

require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/AppHeaderBar/Components/AppHeaderBarClassicThemeBackground")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/SharedFlags")
local fFlagAppNavBarPerItemThemeOverride = SharedFlags.FFlagAppNavBarPerItemThemeOverride
local fFlagThemeAssetsFromTokens = SharedFlags.FFlagThemeAssetsFromTokens
local FFlagClassicThemeHeaderGradientFromTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/AppHeaderBar/AppHeaderBar/Flags/FFlagClassicThemeHeaderGradientFromTokens")

local uiModeBrandThemeContext = if not fFlagThemeAssetsFromTokens then Style.UiModeBrandThemeContext else nil
local useTokens = Foundation.Hooks.useTokens
local v5

if fFlagThemeAssetsFromTokens then
	v5 = nil
else
	v5 = { Classic_light = 0, Classic_dark = 0 }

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
end

local function useClassicThemeHeaderBackgroundConfig()
	if not fFlagAppNavBarPerItemThemeOverride then
		return nil
	end

	if fFlagThemeAssetsFromTokens then
		local v6 = useTokens()
		local centerImage = v6.Assets.TopBar.CenterImage

		local color3 = if not FFlagClassicThemeHeaderGradientFromTokens then v6.Color.Common.NavigationBar.Color3 else nil

		return React.useMemo(function()
			local v7 = if centerImage then FoundationCloudAssets.Assets[centerImage] else nil

			if v7 then
				return { centerImage = v7.assetId, gradientColor = color3 }
			end

			return nil
		end, { centerImage, color3 })
	else
		local theme = React.useContext(Style.AppearanceContext).theme:lower()

		return v5[`{module3.useContext(uiModeBrandThemeContext).foundationThemeName}_{theme}`]
	end
end

return useClassicThemeHeaderBackgroundConfig
