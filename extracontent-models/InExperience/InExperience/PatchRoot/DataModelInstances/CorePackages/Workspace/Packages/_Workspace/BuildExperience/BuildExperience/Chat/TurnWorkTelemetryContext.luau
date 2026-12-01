local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

require(BuildExperience.Telemetry.createTurnWorkTelemetry)

return React.createContext(nil)
