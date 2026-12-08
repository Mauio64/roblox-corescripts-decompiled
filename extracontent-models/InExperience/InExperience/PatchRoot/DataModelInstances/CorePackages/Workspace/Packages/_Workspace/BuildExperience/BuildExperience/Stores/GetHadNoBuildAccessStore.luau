local parent = script:FindFirstAncestor("BuildExperience").Parent

local Signals = require(parent.Signals)

local createHadNoBuildAccessStore = require(script.createHadNoBuildAccessStore)

return Signals.createComputed(createHadNoBuildAccessStore)
