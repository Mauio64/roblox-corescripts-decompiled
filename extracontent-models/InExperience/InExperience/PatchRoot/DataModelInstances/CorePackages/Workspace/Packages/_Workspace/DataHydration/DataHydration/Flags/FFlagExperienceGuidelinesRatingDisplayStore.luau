local parent = script:FindFirstAncestor("DataHydration").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagDataHydrationAccountReset = SharedFlags.FFlagDataHydrationAccountReset

return game:DefineFastFlag("ExperienceGuidelinesRatingDisplayStore", false) and FFlagDataHydrationAccountReset
