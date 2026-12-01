local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
require(parent.Foundation)

local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXCategoryTabFullRowTapArea = AvatarExperienceFlags.FFlagAXCategoryTabFullRowTapArea

local function getFixedTabHeight(p)
	if FFlagAXCategoryTabFullRowTapArea then
		return p.Size.Size_1000
	end

	return p.Size.Size_800
end

return getFixedTabHeight
