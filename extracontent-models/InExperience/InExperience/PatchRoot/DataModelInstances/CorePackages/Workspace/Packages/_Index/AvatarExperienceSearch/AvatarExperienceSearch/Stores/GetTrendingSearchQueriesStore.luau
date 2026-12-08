local parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent

local Signals = require(parent.Signals)

local createTrendingSearchQueriesStore = require(script.createTrendingSearchQueriesStore)

return Signals.createComputed(createTrendingSearchQueriesStore)
