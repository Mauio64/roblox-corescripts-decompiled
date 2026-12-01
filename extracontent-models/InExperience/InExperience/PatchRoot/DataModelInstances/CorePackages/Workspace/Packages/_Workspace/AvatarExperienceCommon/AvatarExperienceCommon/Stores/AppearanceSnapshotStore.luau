local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Signals = require(AvatarExperienceCommon.Parent.Signals)
local createAppearanceSnapshotStore = require(script.createAppearanceSnapshotStore)

return Signals.createComputed(createAppearanceSnapshotStore)
