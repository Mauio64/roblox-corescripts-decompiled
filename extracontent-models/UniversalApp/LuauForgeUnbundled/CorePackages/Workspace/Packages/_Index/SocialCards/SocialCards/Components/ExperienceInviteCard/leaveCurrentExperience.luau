local isSubjectToDesktopPolicies = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/SharedFlags").isSubjectToDesktopPolicies

local function leaveCurrentExperience()
	if game.GameId > 0 and not isSubjectToDesktopPolicies() then
		game:Shutdown()
	end
end

return leaveCurrentExperience
