local FFlagJoinabilityCTARefactor = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagJoinabilityCTARefactor")
local FFlagProfileInsightsKeyByRankingStrategy = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagProfileInsightsKeyByRankingStrategy")

return game:DefineFastFlag("CoplayHistoryGameJoinCard_DEV", false) and FFlagJoinabilityCTARefactor and FFlagProfileInsightsKeyByRankingStrategy
