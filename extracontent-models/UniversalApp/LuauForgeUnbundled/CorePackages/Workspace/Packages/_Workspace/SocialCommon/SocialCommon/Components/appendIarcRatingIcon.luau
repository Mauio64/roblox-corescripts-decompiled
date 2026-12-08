local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/React")
local image = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/Foundation").Image

local v5 = { LayoutOrder = 3, tag = "shrink-0" }

local function appendIarcRatingIcon(p2, p3, p4, p5, p6)
	if p3 == nil or p4 == nil then
		return p2
	end

	local v6 = p6 or v5
	local clone = table.clone(p2)
	clone.IarcRatingIcon = React.createElement(image, {
		Name = "IarcRatingIcon",
		Image = p3,
		Size = UDim2.fromOffset(p5 * p4, p5),
		ScaleType = Enum.ScaleType.Fit,
		BackgroundTransparency = 1,
		AnchorPoint = v6.AnchorPoint,
		Position = v6.Position,
		ZIndex = v6.ZIndex,
		LayoutOrder = v6.LayoutOrder,
		tag = v6.tag
	})

	return clone
end

return appendIarcRatingIcon
