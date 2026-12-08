local parent = script:FindFirstAncestor("AppChat").Parent
local Signals = require(parent.Signals)

local createMessageReactionPickerStore = require(script.createMessageReactionPickerStore)

return Signals.createComputed(createMessageReactionPickerStore)
