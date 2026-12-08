local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module2 = require("@luauforge/bundled/ehk")

local lookTryOnRigPolicy = AvatarExperienceCommon.Enums.LookTryOnRigPolicy

local function getLookTryOnAvatarType(p2)
	if p2 == lookTryOnRigPolicy.UpgradeR6ToR15 then
		return module2.AvatarType.R15
	end

	return nil
end

return getLookTryOnAvatarType
