local parent = script:FindFirstAncestor("SocialCards").Parent

local SharedFlags = require(parent.SharedFlags)
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies

local function leaveCurrentExperience()
	if game.GameId > 0 and not isSubjectToDesktopPolicies() then
		game:Shutdown()
	end
end

return leaveCurrentExperience
