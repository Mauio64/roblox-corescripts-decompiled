local FFlagAXRefetchInventoryOnUpdate = require(script.Parent.FFlagAXRefetchInventoryOnUpdate)
local FFlagAXSkipTapDetection = require(script.Parent.FFlagAXSkipTapDetection)
local FFlagAXSpawnEffects = require(script.Parent.FFlagAXSpawnEffects)

return game:DefineFastFlag("AXSpawnEffectTilesForSubscribers", false)
	and FFlagAXSpawnEffects
	and FFlagAXRefetchInventoryOnUpdate
	and FFlagAXSkipTapDetection
