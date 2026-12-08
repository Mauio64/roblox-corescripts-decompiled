local isSubjectToDesktopPolicies = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/SharedFlags").isSubjectToDesktopPolicies

local function willLeaveCurrentExperience(): boolean
	return game.GameId > 0 and not isSubjectToDesktopPolicies()
end

return willLeaveCurrentExperience
