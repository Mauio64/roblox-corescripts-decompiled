local parent = script:FindFirstAncestor("GameInvite").Parent

local SharedFlags = require(parent.SharedFlags)

return game:DefineFastFlag("GameInviteHidePresenceInOtherExperience", false)
	and SharedFlags.FFlagGameInviteEnableJoinForPioneer
