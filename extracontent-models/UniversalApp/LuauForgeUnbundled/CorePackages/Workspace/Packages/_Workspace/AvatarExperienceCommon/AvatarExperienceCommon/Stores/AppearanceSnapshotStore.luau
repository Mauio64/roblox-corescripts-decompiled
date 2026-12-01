local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/Signals")
local createAppearanceSnapshotStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/AvatarExperienceCommon/Stores/AppearanceSnapshotStore/createAppearanceSnapshotStore")

return Signals.createComputed(createAppearanceSnapshotStore)
