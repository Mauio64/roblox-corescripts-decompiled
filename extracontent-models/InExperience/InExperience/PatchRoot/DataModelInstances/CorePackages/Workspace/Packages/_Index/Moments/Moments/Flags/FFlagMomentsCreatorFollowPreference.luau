local parent = script:FindFirstAncestor("Moments").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagMomentsCreatorFollow = SharedFlags.FFlagMomentsCreatorFollow

return game:DefineFastFlag("MomentsCreatorFollowPreference", false) and FFlagMomentsCreatorFollow
