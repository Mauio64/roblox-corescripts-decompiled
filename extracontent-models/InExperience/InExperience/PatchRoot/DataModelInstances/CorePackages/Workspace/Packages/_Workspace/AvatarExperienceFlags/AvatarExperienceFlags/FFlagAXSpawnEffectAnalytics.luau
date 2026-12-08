local FFlagAXBackgroundGenerationAnalytics = require(script.Parent.FFlagAXBackgroundGenerationAnalytics)
local FFlagAXSpawnEffects = require(script.Parent.FFlagAXSpawnEffects)
local FFlagAXUnifiedImpressionsOnThumbnail = require(script.Parent.FFlagAXUnifiedImpressionsOnThumbnail)

return game:DefineFastFlag("AXSpawnEffectAnalytics", false)
	and FFlagAXSpawnEffects
	and FFlagAXBackgroundGenerationAnalytics
	and FFlagAXUnifiedImpressionsOnThumbnail
