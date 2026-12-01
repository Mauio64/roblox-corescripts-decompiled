local parent = script:FindFirstAncestor("InExperienceSideSheetStore").Parent

local Signals = require(parent.Signals)
local createSideSheetStore = require(script.createSideSheetStore)

return Signals.createComputed(createSideSheetStore)
