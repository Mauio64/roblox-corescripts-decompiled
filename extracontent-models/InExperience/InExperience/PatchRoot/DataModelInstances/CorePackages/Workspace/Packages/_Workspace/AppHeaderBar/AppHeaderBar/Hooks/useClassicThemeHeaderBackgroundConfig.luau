local parent = script.Parent.Parent
local parent2 = parent.Parent

local Foundation = require(parent2.Foundation)
local FoundationCloudAssets = require(parent2.FoundationCloudAssets)
local React = require(parent2.React)
local Style = require(parent2.Style)

require(script.Parent.Parent.Components.AppHeaderBarClassicThemeBackground)

local SharedFlags = require(parent2.SharedFlags)
local FFlagAppNavBarPerItemThemeOverride = SharedFlags.FFlagAppNavBarPerItemThemeOverride
local FFlagThemeAssetsFromTokens = SharedFlags.FFlagThemeAssetsFromTokens
local FFlagClassicThemeHeaderGradientFromTokens = require(parent.Flags.FFlagClassicThemeHeaderGradientFromTokens)
local uiModeBrandThemeContext

if FFlagThemeAssetsFromTokens then
	uiModeBrandThemeContext = nil
else
	uiModeBrandThemeContext = Style.UiModeBrandThemeContext
end

local useTokens = Foundation.Hooks.useTokens
local v

if FFlagThemeAssetsFromTokens then
	v = nil
else
	v = { Classic_light = 0, Classic_dark = 0 }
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
end

local function useClassicThemeHeaderBackgroundConfig()
	if not FFlagAppNavBarPerItemThemeOverride then
		return nil
	end

	if FFlagThemeAssetsFromTokens then
		local v2 = useTokens()
		local centerImage = v2.Assets.TopBar.CenterImage
		local color3

		if FFlagClassicThemeHeaderGradientFromTokens then
			color3 = nil
		else
			color3 = v2.Color.Common.NavigationBar.Color3
		end

		return React.useMemo(function()
			local v3

			if centerImage then
				v3 = FoundationCloudAssets.Assets[centerImage]
			end

			if v3 then
				return { centerImage = v3.assetId, gradientColor = color3 }
			end

			return nil
		end, { centerImage, color3 })
	else
		local theme = React.useContext(Style.AppearanceContext).theme:lower()

		return v[`{React.useContext(uiModeBrandThemeContext).foundationThemeName}_{theme}`]
	end
end

return useClassicThemeHeaderBackgroundConfig
