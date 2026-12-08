local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCreation/SharedFlags")
local FFlagMomentsCreationAudioSearchV2SortType = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCreation/MomentsCreation/Flags/FFlagMomentsCreationAudioSearchV2SortType")

return game:DefineFastFlag("MomentsAvatarMomentAutoAddMusic", false)
	and SharedFlags.FFlagMomentsCreateAvatarPosts
	and FFlagMomentsCreationAudioSearchV2SortType
