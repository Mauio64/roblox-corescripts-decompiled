local parent = script:FindFirstAncestor("Moments").Parent

local v = game:DefineFastFlag("MomentsFixTappedMomentIndex", false)

if v then
	local SharedFlags = require(parent.SharedFlags)
	return SharedFlags.FFlagMomentsOptimisticProfilePending and require(script.Parent.FFlagMomentsModeratedMomentPage)
end

return v
