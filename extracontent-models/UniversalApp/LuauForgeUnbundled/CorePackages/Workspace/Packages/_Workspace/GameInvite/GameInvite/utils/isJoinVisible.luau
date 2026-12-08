require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/DataHydration")

local isInCurrentExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/isInCurrentExperience")
local isInThisServer = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/isInThisServer")

local function isJoinVisible(p2, p3)
	return p2 ~= nil and p2.gameId ~= "" and isInCurrentExperience(p2) and not isInThisServer(p2, p3)
end

return isJoinVisible
