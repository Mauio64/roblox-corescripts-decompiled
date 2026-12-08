local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Signals = require(parent.Signals)

local createToastStore = require(AvatarWorkshop.Stores.Creators.createToastStore)

return Signals.createComputed(createToastStore)
