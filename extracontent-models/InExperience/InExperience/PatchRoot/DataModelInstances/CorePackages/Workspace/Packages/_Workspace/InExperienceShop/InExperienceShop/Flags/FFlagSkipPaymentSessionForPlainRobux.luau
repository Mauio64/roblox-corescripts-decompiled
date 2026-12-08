local parent = script:FindFirstAncestor("InExperienceShop").Parent
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop

return game:DefineFastFlag("SkipPaymentSessionForPlainRobux", false) and FFlagEnableInExperienceShop
