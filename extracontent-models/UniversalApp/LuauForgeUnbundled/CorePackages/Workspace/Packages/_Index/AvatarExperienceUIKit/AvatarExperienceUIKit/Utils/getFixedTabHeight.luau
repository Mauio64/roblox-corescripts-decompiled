require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/Foundation")

local fFlagAXCategoryTabFullRowTapArea = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/AvatarExperienceFlags").FFlagAXCategoryTabFullRowTapArea

local function getFixedTabHeight(p2)
	if fFlagAXCategoryTabFullRowTapArea then
		return p2.Size.Size_1000
	end

	return p2.Size.Size_800
end

return getFixedTabHeight
