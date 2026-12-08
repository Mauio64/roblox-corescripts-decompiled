local parent = script:FindFirstAncestor("EphemeralSessionCoordinator").Parent

local Loggers = require(parent.Loggers)
return Loggers.Logger:new("EphemeralSessionCoordinator")
