local parent = script:FindFirstAncestor("DataHydration").Parent

local Signals = require(parent.Signals)

local createGroupInfoStore = require(script.Parent.createGroupInfoStore)

return Signals.createComputed(createGroupInfoStore)
