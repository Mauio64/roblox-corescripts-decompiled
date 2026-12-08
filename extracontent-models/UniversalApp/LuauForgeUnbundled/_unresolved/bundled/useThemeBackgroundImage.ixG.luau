local CorePackages = game:GetService("CorePackages")

local Foundation = require(CorePackages.Packages.Foundation)
local FoundationCloudAssets = require(CorePackages.Packages.FoundationCloudAssets)

local fFlagThemeAssetsFromTokens = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagThemeAssetsFromTokens

local v5 = if not fFlagThemeAssetsFromTokens then require("@luauforge/bundled/fQG") else nil

local v6 = if not fFlagThemeAssetsFromTokens then require("@luauforge/bundled/fXd") else nil

local useTokens = Foundation.Hooks.useTokens
local v7

if fFlagThemeAssetsFromTokens then
	v7 = nil
else
	v7 = {}
	v7[v5.Halloween2026] = "rbxasset://textures/ui/LuaApp/graphic/home_background_halloween2026.jpg"
end

local function useThemeBackgroundImage()
	if fFlagThemeAssetsFromTokens then
		local backgroundImage = useTokens().Assets.App.BackgroundImage
		local v8 = if backgroundImage then FoundationCloudAssets.Assets[backgroundImage] else nil

		if v8 then
			return v8.assetId
		end

		return nil
	else
		local v8 = v6()

		if v8 then
			return v7[v8]
		end

		return nil
	end
end

return useThemeBackgroundImage
