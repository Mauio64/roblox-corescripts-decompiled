local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")

local createMessageReactionPickerStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionPickerStore/createMessageReactionPickerStore")

return Signals.createComputed(createMessageReactionPickerStore)
