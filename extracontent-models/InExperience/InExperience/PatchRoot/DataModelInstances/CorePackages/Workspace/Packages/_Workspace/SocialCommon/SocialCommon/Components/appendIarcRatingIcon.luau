local parent = script:FindFirstAncestor("SocialCommon").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Image = Foundation.Image

local v = { LayoutOrder = 3, tag = "shrink-0" }

local function appendIarcRatingIcon(p, image: string?, p2: number?, p3: number, p4)
	if image == nil or p2 == nil then
		return p
	end

	local v2 = p4 or v
	local clone = table.clone(p)
	clone.IarcRatingIcon = React.createElement(Image, {
		Name = "IarcRatingIcon",
		Image = image,
		Size = UDim2.fromOffset(p3 * p2, p3),
		ScaleType = Enum.ScaleType.Fit,
		BackgroundTransparency = 1,
		AnchorPoint = v2.AnchorPoint,
		Position = v2.Position,
		ZIndex = v2.ZIndex,
		LayoutOrder = v2.LayoutOrder,
		tag = v2.tag
	})

	return clone
end

return appendIarcRatingIcon
