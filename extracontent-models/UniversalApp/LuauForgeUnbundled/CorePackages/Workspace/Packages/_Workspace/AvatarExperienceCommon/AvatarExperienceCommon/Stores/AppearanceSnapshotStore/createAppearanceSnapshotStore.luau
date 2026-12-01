require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/Signals")
local createSessionScopedSignal = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/SignalsUtils").createSessionScopedSignal
local tutils = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/tutils")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/AvatarExperienceCommon/State/CharacterHistoryStateChangeButtonActivated")

local function createAppearanceSnapshotStore()
	local sessionScopedSignal, v5 = createSessionScopedSignal(nil)
	return {
		getSnapshot = sessionScopedSignal,
		captureSnapshot = function(p2)
			v5(tutils.deepCopy(p2))
		end,
		reset = function()
			v5(nil)
		end
	}
end

return createAppearanceSnapshotStore
