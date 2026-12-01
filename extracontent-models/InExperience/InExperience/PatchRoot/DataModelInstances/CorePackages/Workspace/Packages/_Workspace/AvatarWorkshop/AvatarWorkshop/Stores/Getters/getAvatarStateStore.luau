local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Signals = require(parent.Signals)

local createAvatarStateStore = require(AvatarWorkshop.Stores.Creators.createAvatarStateStore)

return Signals.createComputed(createAvatarStateStore)
