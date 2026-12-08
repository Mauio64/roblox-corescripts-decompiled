local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/Foundation")
local useTokens = Foundation.Hooks.useTokens
local images = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/FoundationImages").Images

local fFlagThemeAssetsFromTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedFlags").FFlagThemeAssetsFromTokens

local themeName = if not fFlagThemeAssetsFromTokens then Foundation.Enums.ThemeName else nil
local v5 = if not fFlagThemeAssetsFromTokens then require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Constants") else nil
local v6 = not fFlagThemeAssetsFromTokens and "icons/logo/letterform" or nil
local v7 = not fFlagThemeAssetsFromTokens and "icons/logo/letterform_classic" or nil
local v8 = not fFlagThemeAssetsFromTokens and 30 or nil
local v9

if fFlagThemeAssetsFromTokens then
	v9 = nil
else
	v9 = images[v7].ImageRectSize.X / images[v7].ImageRectSize.Y
end

local function HeaderLogo()
	local v10 = useTokens()

	if fFlagThemeAssetsFromTokens then
		local wordmark = v10.Assets.Wordmark
		local image = images[wordmark.Image]

		if not (image and image.ImageRectSize) then
			return nil
		end

		local imageRectSize = image.ImageRectSize

		local createElement = React.createElement
		local image2 = Foundation.Image
		local v11 = {
			AnchorPoint = Vector2.zero,
			LayoutOrder = 2,
			tag = "size-full-full",
			Image = wordmark.Image,
			imageStyle = 0,
			ScaleType = 0,
			Size = 0,
			testId = "--core-ui-flyout-header-logo"
		}
		local v12 = if wordmark.Tinted then v10.Color.Content.Emphasis else nil
		v11.imageStyle = v12
		v11.ScaleType = Enum.ScaleType.Fit
		v11.Size = UDim2.fromOffset(wordmark.Height * imageRectSize.X / imageRectSize.Y, wordmark.Height)
		return createElement(image2, v11)
	else
		local v11 = v10.Config.Theme.Name == themeName.Classic
		local v12 = if v11 then v7 else v6
		local v13 = if v11 then images[v12] else nil
		local size_500 = v10.Size.Size_500
		local vector2

		if v11 then
			vector2 = Vector2.new(v8 * v10.Config.UI.Scale * v9, v8 * v10.Config.UI.Scale)
		else
			vector2 = Vector2.new(size_500 * v5.ROBLOX_LOGO_ASPECT_RATIO, size_500)
		end

		local createElement = React.createElement
		local fragment = React.Fragment
		local createElement2 = React.createElement
		local image = Foundation.Image
		local v16 = {
			AnchorPoint = Vector2.zero,
			LayoutOrder = 2,
			tag = "size-full-full",
			Image = 0,
			imageRect = 0,
			imageStyle = 0,
			ScaleType = 0,
			Size = 0,
			testId = "--core-ui-flyout-header-logo"
		}

		if v13 then
			v12 = v13.Image
		end

		v16.Image = v12
		v16.imageRect = v13 and {
			offset = v13.ImageRectOffset,
			size = v13.ImageRectSize
		} or nil

		local v17 = if not v11 then v10.Color.Content.Emphasis else nil
		v16.imageStyle = v17
		v16.ScaleType = Enum.ScaleType.Fit
		v16.Size = UDim2.fromOffset(vector2.X, vector2.Y)
		return createElement(fragment, nil, {
			TitleOrRobloxLogoFrame = createElement2(image, v16)
		})
	end
end

return HeaderLogo
