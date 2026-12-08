local getInventorySearchKey = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Utils/getInventorySearchKey")

local function getInventorySearchFetchKey(p2, p3)
	return `{module(p2)}-{p3}`
end

return getInventorySearchFetchKey
