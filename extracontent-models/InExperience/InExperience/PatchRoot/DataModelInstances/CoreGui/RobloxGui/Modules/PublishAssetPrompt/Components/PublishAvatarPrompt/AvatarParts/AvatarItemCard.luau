local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle

local AvatarPartViewport = require(script.Parent.AvatarPartViewport)

local function AvatarItemCard(props)
	local v = useStyle()
	local font = v.Font
	local theme = v.Theme
	local asset = props.asset

	local captionHeader = font.CaptionHeader
	local color = theme.TextEmphasis.Color
	assert(
		typeof(asset) == "table" or (asset:IsA("MeshPart") or asset:IsA("Accessory") or asset:IsA("Decal")),
		"Assert that asset is a table, MeshPart, Accessory, or Decal"
	)

	local bodyName = props.bodyName
	local partName = props.partName
	local text

	if bodyName and partName then
		text = bodyName .. "'s " .. partName
	else
		text = partName or nil
	end

	local v2 = text ~= nil
	return React.createElement(
		"Frame",
		{
			Size = UDim2.fromScale(1, 1),
			LayoutOrder = props.LayoutOrder,
			BackgroundTransparency = 1
		},
		{
			UIListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 5)
			}),
			AvatarPartViewport = React.createElement(AvatarPartViewport, {
				asset = asset,
				assetType = props.assetType,
				LayoutOrder = 1,
				viewportSize = props.viewportSize
			}),
			TitleText = v2 and React.createElement("TextLabel", {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				Text = text,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				Size = UDim2.new(1, 0, 0, 50),
				TextColor3 = color,
				TextWrapped = true,
				FontFace = normalizeFontFace(v.Tokens.Typography.CaptionLarge.Font),
				TextSize = captionHeader.RelativeSize * font.BaseSize,
				TextTruncate = Enum.TextTruncate.AtEnd
			})
		}
	)
end

return AvatarItemCard
