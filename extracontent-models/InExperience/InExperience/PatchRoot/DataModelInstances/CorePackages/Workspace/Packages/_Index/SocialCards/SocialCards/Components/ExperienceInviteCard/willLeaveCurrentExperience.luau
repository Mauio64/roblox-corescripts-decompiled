local parent = script:FindFirstAncestor("SocialCards").Parent

local SharedFlags = require(parent.SharedFlags)
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies

local function willLeaveCurrentExperience(): boolean
	return game.GameId > 0 and not isSubjectToDesktopPolicies()
end

return willLeaveCurrentExperience
