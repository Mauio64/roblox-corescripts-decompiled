local FFlagAXRefetchInventoryOnUpdate = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceFlags/AvatarExperienceFlags/FFlagAXRefetchInventoryOnUpdate")
local FFlagAXSkipTapDetection = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceFlags/AvatarExperienceFlags/FFlagAXSkipTapDetection")
local FFlagAXSpawnEffects = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceFlags/AvatarExperienceFlags/FFlagAXSpawnEffects")

return game:DefineFastFlag("AXSpawnEffectTilesForSubscribers", false) and FFlagAXSpawnEffects and FFlagAXRefetchInventoryOnUpdate and FFlagAXSkipTapDetection
