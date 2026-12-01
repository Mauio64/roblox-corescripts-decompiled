local parent = script.Parent
local parent2 = parent.Parent

local Signals = require(parent2.Signals)

local createInviteCandidatesStore = require(parent.createInviteCandidatesStore)

return Signals.createComputed(createInviteCandidatesStore)
