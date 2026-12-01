local parent = script:FindFirstAncestor("AppChat").Parent
local Signals = require(parent.Signals)

local createMessageReactionsSheetStore = require(script.createMessageReactionsSheetStore)

return Signals.createComputed(createMessageReactionsSheetStore)
