local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local parent = AvatarExperienceCommon.Parent
require(parent.Signals)
local SignalsUtils = require(parent.SignalsUtils)
local createSessionScopedSignal = SignalsUtils.createSessionScopedSignal
local tutils = require(parent.tutils)
require(AvatarExperienceCommon.State.CharacterHistoryStateChangeButtonActivated)

local function createAppearanceSnapshotStore()
	local sessionScopedSignal, v = createSessionScopedSignal(nil)
	return {
		getSnapshot = sessionScopedSignal,
		captureSnapshot = function(p)
			v(tutils.deepCopy(p))
		end,
		reset = function()
			v(nil)
		end
	}
end

return createAppearanceSnapshotStore
