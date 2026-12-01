local parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Rodux = require(parent.Rodux)
local makeActionCreator = Rodux.makeActionCreator
require(parent.AvatarExperienceModel)

return makeActionCreator(script.Name, function(metadata)
	return { metadata = metadata }
end)
