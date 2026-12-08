local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Signals = require(parent.Signals)

local createExperienceAvatarSupportStore = require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)

return Signals.createComputed(function()
	return createExperienceAvatarSupportStore()
end)
