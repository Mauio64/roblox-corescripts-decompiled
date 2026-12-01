local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")

local createMessageReactionsSheetStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsSheetStore/createMessageReactionsSheetStore")

return Signals.createComputed(createMessageReactionsSheetStore)
