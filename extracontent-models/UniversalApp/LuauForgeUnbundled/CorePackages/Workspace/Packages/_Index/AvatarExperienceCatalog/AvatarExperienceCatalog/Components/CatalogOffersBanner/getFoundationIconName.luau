local iconName = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCatalog/Foundation").Enums.IconName

local function getFoundationIconName(p2)
	local v5 = p2 and iconName[p2]

	if v5 then
		return v5
	end

	return nil
end

return getFoundationIconName
