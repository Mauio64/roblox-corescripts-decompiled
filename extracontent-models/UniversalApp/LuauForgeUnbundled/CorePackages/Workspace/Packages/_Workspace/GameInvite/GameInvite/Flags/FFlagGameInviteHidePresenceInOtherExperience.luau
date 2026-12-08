local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SharedFlags")

return game:DefineFastFlag("GameInviteHidePresenceInOtherExperience", false)
	and SharedFlags.FFlagGameInviteEnableJoinForPioneer
