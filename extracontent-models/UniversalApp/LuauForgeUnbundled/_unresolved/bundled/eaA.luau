local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Signals")

local createHadNoBuildAccessStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetHadNoBuildAccessStore/createHadNoBuildAccessStore")

return Signals.createComputed(createHadNoBuildAccessStore)
