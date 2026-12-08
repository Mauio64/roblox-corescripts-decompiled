local module = require("@luauforge/bundled/ekH")
local module2 = require("@luauforge/bundled/emh")
local module3 = require("@luauforge/bundled/emq")
local getTextSize = require("@luauforge/bundled/emx").GetTextSize

local useStyle = module3.Core.Style.useStyle
local normalizeFontFace = module2.Utility.normalizeFontFace

local vector2 = Vector2.new(10000, 10000)

local udim = UDim.new(0.5, 0)

local function LegacyNumericalBadge(props)
	local v5 = useStyle()
	local badgeCount = props.badgeCount

	if typeof(badgeCount) ~= "number" or badgeCount <= 0 then
		return nil
	end

	local theme = v5.Theme
	local font = v5.Tokens.Typography.CaptionLarge.Font
	local v6 = v5.Font.CaptionHeader.RelativeSize * v5.Font.BaseSize

	local v7 = badgeCount > 99 and "99+" or tostring(badgeCount)
	local x = getTextSize(v7, v6, font, vector2).X
	local v8 = math.max(24, x + 6 + 4)

	return module.createElement("Frame", {
		AnchorPoint = props.AnchorPoint or Vector2.new(0.5, 0.5),
		Position = props.Position or UDim2.new(1, 0, 0, 0),
		Size = UDim2.fromOffset(v8, 24),
		BackgroundColor3 = theme.BackgroundDefault.Color,
		BackgroundTransparency = theme.BackgroundDefault.Transparency,
		BorderSizePixel = 0
	}, {
		Corner = module.createElement("UICorner", { CornerRadius = udim }),
		InnerBadge = module.createElement("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.new(1, -4, 1, -4),
			BackgroundColor3 = theme.Badge.Color,
			BackgroundTransparency = theme.Badge.Transparency,
			BorderSizePixel = 0
		}, {
			Corner = module.createElement("UICorner", { CornerRadius = udim }),
			Count = module.createElement("TextLabel", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.new(0, x, 1, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = normalizeFontFace(font),
				Text = v7,
				TextSize = v6,
				TextColor3 = theme.BadgeContent.Color,
				TextTransparency = theme.BadgeContent.Transparency
			})
		})
	})
end

return LegacyNumericalBadge
