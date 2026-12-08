local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

local fStringAXPlusSpawnEffectIds = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FStringAXPlusSpawnEffectIds

return AvatarExperienceCommon.Utils.createAssetIdListGetter(fStringAXPlusSpawnEffectIds)
