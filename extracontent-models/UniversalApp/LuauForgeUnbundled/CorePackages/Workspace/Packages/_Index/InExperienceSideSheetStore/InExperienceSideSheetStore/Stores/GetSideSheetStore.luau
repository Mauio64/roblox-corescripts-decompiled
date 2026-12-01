local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceSideSheetStore/Signals")
local createSideSheetStore = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/InExperienceSideSheetStore/Stores/GetSideSheetStore/createSideSheetStore")

return Signals.createComputed(createSideSheetStore)
