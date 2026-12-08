local parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent

local enumerate = require(parent.enumerate)

return (enumerate(script.Name, { "KeepUserRig", "UpgradeR6ToR15" }))
