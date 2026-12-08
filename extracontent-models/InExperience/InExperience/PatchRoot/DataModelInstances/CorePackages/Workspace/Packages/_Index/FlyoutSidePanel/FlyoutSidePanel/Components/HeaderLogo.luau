local parent = script:FindFirstAncestor("FlyoutSidePanel").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local FoundationImages = require(parent.FoundationImages)
local Images = FoundationImages.Images

local SharedFlags = require(parent.SharedFlags)
local FFlagThemeAssetsFromTokens = SharedFlags.FFlagThemeAssetsFromTokens
local themeName

if FFlagThemeAssetsFromTokens then
	themeName = nil
else
	themeName = Foundation.Enums.ThemeName
end

local Constants

if FFlagThemeAssetsFromTokens then
	Constants = nil
else
	Constants = require(script.Parent.Parent.Constants)
end

local v = not FFlagThemeAssetsFromTokens and "icons/logo/letterform" or nil
local v2 = not FFlagThemeAssetsFromTokens and "icons/logo/letterform_classic" or nil
local v3 = not FFlagThemeAssetsFromTokens and 30 or nil
local v4

if FFlagThemeAssetsFromTokens then
	v4 = nil
else
	v4 = Images[v2].ImageRectSize.X / Images[v2].ImageRectSize.Y
end

local function HeaderLogo()
	local v5 = useTokens()

	if FFlagThemeAssetsFromTokens then
		local wordmark = v5.Assets.Wordmark
		local image = Images[wordmark.Image]

		if not (image and image.ImageRectSize) then
			return nil
		end

		local imageRectSize = image.ImageRectSize

		local createElement = React.createElement
		local image2 = Foundation.Image
		local v6 = {
			AnchorPoint = Vector2.zero,
			LayoutOrder = 2,
			tag = "size-full-full",
			Image = wordmark.Image,
			imageStyle = 0,
			ScaleType = 0,
			Size = 0,
			testId = "--core-ui-flyout-header-logo"
		}
		local imageStyle

		if wordmark.Tinted then
			imageStyle = v5.Color.Content.Emphasis
		end

		v6.imageStyle = imageStyle
		v6.ScaleType = Enum.ScaleType.Fit
		v6.Size = UDim2.fromOffset(wordmark.Height * imageRectSize.X / imageRectSize.Y, wordmark.Height)
		return createElement(image2, v6)
	else
		local v6 = v5.Config.Theme.Name == themeName.Classic
		local image2 = if v6 then v2 else v
		local v7

		if v6 then
			v7 = Images[image2]
		end

		local size_500 = v5.Size.Size_500
		local vector2

		if v6 then
			vector2 = Vector2.new(v3 * v5.Config.UI.Scale * v4, v3 * v5.Config.UI.Scale)
		else
			vector2 = Vector2.new(size_500 * Constants.ROBLOX_LOGO_ASPECT_RATIO, size_500)
		end

		local createElement = React.createElement
		local fragment = React.Fragment
		local createElement2 = React.createElement
		local image = Foundation.Image
		local v8 = {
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

		if v7 then
			image2 = v7.Image
		end

		v8.Image = image2
		v8.imageRect = v7 and { offset = v7.ImageRectOffset, size = v7.ImageRectSize } or nil
		local imageStyle

		if not v6 then
			imageStyle = v5.Color.Content.Emphasis
		end

		v8.imageStyle = imageStyle
		v8.ScaleType = Enum.ScaleType.Fit
		v8.Size = UDim2.fromOffset(vector2.X, vector2.Y)
		return createElement(fragment, nil, { TitleOrRobloxLogoFrame = createElement2(image, v8) })
	end
end

return HeaderLogo
